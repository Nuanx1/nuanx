import * as Sharing from "expo-sharing";
import * as Clipboard from "expo-clipboard";
import { supabase } from "./supabase";

const APP_URL = process.env.EXPO_PUBLIC_APP_URL ?? "https://nuanx.app";

export const buildShareUrl = (token: string) => `${APP_URL}/invite/${token}`;

export async function shareReport(params: { conflictId: string; shareToken: string; headline: string; teaser: string }) {
  await supabase.from("share_events").insert({ conflict_id: params.conflictId, shared_at: new Date().toISOString() });
  await supabase.from("conflicts").update({ status: "shared" }).eq("id", params.conflictId);
  const url = buildShareUrl(params.shareToken);
  const canShare = await Sharing.isAvailableAsync();
  if (canShare) await Sharing.shareAsync(url, { dialogTitle: "Send to the other person" });
  return { url };
}

export async function copyShareLink(shareToken: string) {
  const url = buildShareUrl(shareToken);
  await Clipboard.setStringAsync(url);
  return url;
}

export async function recordLinkOpened(shareToken: string) {
  const { data } = await supabase.from("conflicts").select("id").eq("share_token", shareToken).single();
  if (data) await supabase.from("share_events").update({ opened_at: new Date().toISOString() }).eq("conflict_id", data.id);
}

export async function submitOtherSide(params: { shareToken: string; otherSide: string }) {
  const { data, error } = await supabase.from("conflicts").update({ other_side: params.otherSide, status: "complete", completed_at: new Date().toISOString() }).eq("share_token", params.shareToken).select().single();
  if (error) throw error;
  await supabase.from("share_events").update({ other_joined: true }).eq("conflict_id", data.id);
  return data;
}
