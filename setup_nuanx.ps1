# NUANX SETUP SCRIPT
# Double-click this file to create all project files automatically

$root = $PSScriptRoot
Write-Host "Setting up Nuanx in: $root" -ForegroundColor Green

# Create folder structure
$folders = @(
    "app\(auth)",
    "app\(tabs)",
    "app\conflict",
    "app\invite",
    "components\ui",
    "components\conflict",
    "components\layout",
    "lib",
    "hooks",
    "stores",
    "constants",
    "types",
    "assets",
    "supabase"
)

foreach ($folder in $folders) {
    New-Item -ItemType Directory -Path "$root\$folder" -Force | Out-Null
    Write-Host "Created: $folder" -ForegroundColor Cyan
}

Write-Host "`nAll folders created!" -ForegroundColor Green
Write-Host "Now creating files..." -ForegroundColor Yellow

# ============ package.json ============
@'
{
  "name": "nuanx",
  "main": "expo-router/entry",
  "version": "1.0.0",
  "scripts": {
    "start": "expo start",
    "android": "expo start --android",
    "ios": "expo start --ios",
    "web": "expo start --web"
  },
  "dependencies": {
    "expo": "~51.0.28",
    "expo-router": "~3.5.23",
    "expo-status-bar": "~1.12.1",
    "expo-linking": "~6.3.1",
    "expo-sharing": "~12.0.1",
    "expo-clipboard": "~6.0.3",
    "expo-haptics": "~13.0.1",
    "expo-font": "~12.0.9",
    "expo-splash-screen": "~0.27.5",
    "expo-constants": "~16.0.2",
    "@supabase/supabase-js": "^2.43.4",
    "react": "18.2.0",
    "react-native": "0.74.5",
    "react-native-safe-area-context": "4.10.5",
    "react-native-screens": "3.31.1",
    "react-native-gesture-handler": "~2.16.1",
    "react-native-reanimated": "~3.10.1",
    "react-native-purchases": "^8.1.2",
    "zustand": "^4.5.4",
    "@expo-google-fonts/instrument-sans": "^0.2.3",
    "@react-native-async-storage/async-storage": "1.23.1"
  },
  "devDependencies": {
    "@babel/core": "^7.24.0",
    "typescript": "^5.3.0",
    "@types/react": "~18.2.45"
  }
}
'@ | Set-Content "$root\package.json" -Encoding UTF8

# ============ app.json ============
@'
{
  "expo": {
    "name": "Nuanx",
    "slug": "nuanx",
    "version": "1.0.0",
    "orientation": "portrait",
    "scheme": "nuanx",
    "userInterfaceStyle": "light",
    "splash": {
      "backgroundColor": "#080808",
      "resizeMode": "contain"
    },
    "ios": {
      "supportsTablet": false,
      "bundleIdentifier": "com.nuanx.app",
      "associatedDomains": ["applinks:nuanx.app"]
    },
    "android": {
      "adaptiveIcon": { "backgroundColor": "#080808" },
      "package": "com.nuanx.app"
    },
    "web": { "bundler": "metro", "output": "static" },
    "plugins": ["expo-router", "expo-font"],
    "experiments": { "typedRoutes": true }
  }
}
'@ | Set-Content "$root\app.json" -Encoding UTF8

# ============ tsconfig.json ============
@'
{
  "extends": "expo/tsconfig.base",
  "compilerOptions": {
    "strict": true,
    "paths": { "@/*": ["./*"] }
  }
}
'@ | Set-Content "$root\tsconfig.json" -Encoding UTF8

# ============ babel.config.js ============
@'
module.exports = function (api) {
  api.cache(true);
  return {
    presets: ["babel-preset-expo"],
    plugins: ["react-native-reanimated/plugin"],
  };
};
'@ | Set-Content "$root\babel.config.js" -Encoding UTF8

# ============ .env.example ============
@'
EXPO_PUBLIC_SUPABASE_URL=https://zjmglvetccosdiqhtqrm.supabase.co
EXPO_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
EXPO_PUBLIC_CLAUDE_API_KEY=your_anthropic_api_key_here
EXPO_PUBLIC_REVENUECAT_IOS_KEY=your_revenuecat_ios_key
EXPO_PUBLIC_REVENUECAT_ANDROID_KEY=your_revenuecat_android_key
EXPO_PUBLIC_APP_URL=https://nuanx.app
'@ | Set-Content "$root\.env.example" -Encoding UTF8

# ============ .gitignore ============
@'
node_modules/
.expo/
dist/
web-build/
.env
*.orig.*
.DS_Store
'@ | Set-Content "$root\.gitignore" -Encoding UTF8

# ============ types/index.ts ============
@'
export interface Profile {
  id: string;
  email: string;
  name: string | null;
  is_pro: boolean;
  conflict_count: number;
  created_at: string;
}

export interface Conflict {
  id: string;
  creator_id: string;
  conflict_type: ConflictTypeId;
  title: string | null;
  creator_side: string;
  other_side: string | null;
  status: "pending" | "shared" | "complete";
  share_token: string;
  report_basic: BasicReport | null;
  report_full: FullReport | null;
  created_at: string;
  completed_at: string | null;
}

export interface BasicReport {
  headline: string;
  your_emotion: string;
  your_need: string;
  your_pattern: string;
  what_escalated: string;
  your_score: number;
  teaser: string;
}

export interface FullReport {
  headline: string;
  person_a: PersonAnalysis;
  person_b: PersonAnalysis;
  the_real_issue: string;
  who_escalated: "A" | "B";
  escalation_reason: string;
  common_ground: string;
  repair_script: {
    person_a_should_say: string;
    person_b_should_say: string;
  };
  verdict: string;
}

export interface PersonAnalysis {
  emotion: string;
  need: string;
  pattern: string;
  score: number;
  blindspot: string;
}

export type ConflictTypeId =
  | "relationship" | "breakup" | "political" | "workplace"
  | "family" | "friendship" | "social" | "legal";

export interface ConflictType {
  id: ConflictTypeId;
  label: string;
  emoji: string;
  color: string;
  pale: string;
  prompt: string;
}
'@ | Set-Content "$root\types\index.ts" -Encoding UTF8

# ============ constants/colors.ts ============
@'
export const Colors = {
  void: "#080808",
  white: "#F5F4F0",
  nuanxX: "#E8FF47",
  bg: "#FAFAF8",
  card: "#FFFFFF",
  surface: "#F4F3EF",
  ink: "#0A0A0A",
  ink2: "#525252",
  ink3: "#A3A3A3",
  ink4: "#D4D4D4",
  line: "rgba(0,0,0,0.08)",
  line2: "rgba(0,0,0,0.15)",
  success: "#059669",
  successPale: "#ECFDF5",
  successDark: "#064E3B",
  danger: "#DC2626",
  dangerPale: "#FEF2F2",
  warning: "#D97706",
  warningPale: "#FFFBEB",
};
'@ | Set-Content "$root\constants\colors.ts" -Encoding UTF8

# ============ constants/conflictTypes.ts ============
@'
import { ConflictType } from "../types";

export const CONFLICT_TYPES: ConflictType[] = [
  { id: "relationship", label: "Relationship", emoji: "💔", color: "#BE185D", pale: "#FDF2F8", prompt: "romantic relationship conflict" },
  { id: "breakup", label: "Breakup", emoji: "🌪️", color: "#9F1239", pale: "#FFF1F2", prompt: "breakup situation" },
  { id: "political", label: "Political", emoji: "🗳️", color: "#6D28D9", pale: "#EDE9FE", prompt: "political disagreement" },
  { id: "workplace", label: "Workplace", emoji: "💼", color: "#B45309", pale: "#FFFBEB", prompt: "workplace conflict" },
  { id: "family", label: "Family", emoji: "🏠", color: "#059669", pale: "#ECFDF5", prompt: "family conflict" },
  { id: "friendship", label: "Friendship", emoji: "🤝", color: "#0284C7", pale: "#EFF6FF", prompt: "friendship conflict" },
  { id: "social", label: "Social / Online", emoji: "📱", color: "#374151", pale: "#F9FAFB", prompt: "social media conflict" },
  { id: "legal", label: "Legal / Civil", emoji: "⚖️", color: "#4B5563", pale: "#F3F4F6", prompt: "legal dispute" },
];
'@ | Set-Content "$root\constants\conflictTypes.ts" -Encoding UTF8

# ============ lib/supabase.ts ============
@'
import { createClient } from "@supabase/supabase-js";
import AsyncStorage from "@react-native-async-storage/async-storage";
import { AppState } from "react-native";

const supabaseUrl = process.env.EXPO_PUBLIC_SUPABASE_URL!;
const supabaseAnonKey = process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY!;

export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    storage: AsyncStorage,
    autoRefreshToken: true,
    persistSession: true,
    detectSessionInUrl: false,
  },
});

AppState.addEventListener("change", (state) => {
  if (state === "active") {
    supabase.auth.startAutoRefresh();
  } else {
    supabase.auth.stopAutoRefresh();
  }
});
'@ | Set-Content "$root\lib\supabase.ts" -Encoding UTF8

# ============ lib/api.ts ============
@'
import { BasicReport, FullReport } from "../types";

const CLAUDE_API_URL = "https://api.anthropic.com/v1/messages";
const API_KEY = process.env.EXPO_PUBLIC_CLAUDE_API_KEY!;

const headers = {
  "Content-Type": "application/json",
  "x-api-key": API_KEY,
  "anthropic-version": "2023-06-01",
};

function parseJSON<T>(text: string): T {
  return JSON.parse(text.replace(/```json|```/g, "").trim());
}

export async function generateBasicReport(conflictType: string, yourSide: string): Promise<BasicReport> {
  const response = await fetch(CLAUDE_API_URL, {
    method: "POST",
    headers,
    body: JSON.stringify({
      model: "claude-sonnet-4-5",
      max_tokens: 1000,
      system: "You are Nuanx — a neutral conflict analysis AI. Analyze one side of a conflict without judgment. Respond in valid JSON only. No markdown, no preamble.",
      messages: [{
        role: "user",
        content: `Analyze this ${conflictType} conflict.\n\nTheir side: "${yourSide}"\n\nReturn ONLY this JSON:\n{"headline":"One sentence summary (max 12 words)","your_emotion":"Primary emotion (1-3 words)","your_need":"Underlying need (1 sentence starting with You need...)","your_pattern":"Communication pattern revealed (1 honest sentence)","what_escalated":"What made it worse (1 sentence)","your_score":<1-10>,"teaser":"One compelling sentence about what the other side might reveal"}`
      }],
    }),
  });
  if (!response.ok) throw new Error(`API error: ${response.status}`);
  const data = await response.json();
  return parseJSON<BasicReport>(data.content[0].text);
}

export async function generateFullReport(conflictType: string, creatorSide: string, otherSide: string): Promise<FullReport> {
  const response = await fetch(CLAUDE_API_URL, {
    method: "POST",
    headers,
    body: JSON.stringify({
      model: "claude-sonnet-4-5",
      max_tokens: 2000,
      system: "You are Nuanx — the world's most emotionally intelligent conflict analysis AI. You have both sides. Be completely neutral. Respond in valid JSON only.",
      messages: [{
        role: "user",
        content: `Analyze this ${conflictType} conflict with BOTH sides.\n\nPerson A: "${creatorSide}"\nPerson B: "${otherSide}"\n\nReturn ONLY this JSON:\n{"headline":"The real conflict beneath the surface (max 12 words)","person_a":{"emotion":"1-3 words","need":"1 sentence","pattern":"1 sentence","score":<1-10>,"blindspot":"1 sentence"},"person_b":{"emotion":"1-3 words","need":"1 sentence","pattern":"1 sentence","score":<1-10>,"blindspot":"1 sentence"},"the_real_issue":"2 sentences","who_escalated":"A or B","escalation_reason":"1 sentence","common_ground":"1 sentence","repair_script":{"person_a_should_say":"2-3 sentences","person_b_should_say":"2-3 sentences"},"verdict":"1 powerful sentence"}`
      }],
    }),
  });
  if (!response.ok) throw new Error(`API error: ${response.status}`);
  const data = await response.json();
  return parseJSON<FullReport>(data.content[0].text);
}
'@ | Set-Content "$root\lib\api.ts" -Encoding UTF8

# ============ lib/share.ts ============
@'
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
'@ | Set-Content "$root\lib\share.ts" -Encoding UTF8

# ============ stores/authStore.ts ============
@'
import { create } from "zustand";
import { supabase } from "../lib/supabase";
import { Profile } from "../types";

interface AuthStore {
  user: any | null;
  profile: Profile | null;
  isPro: boolean;
  loading: boolean;
  signUp: (email: string, password: string, name: string) => Promise<void>;
  signIn: (email: string, password: string) => Promise<void>;
  signOut: () => Promise<void>;
  loadProfile: () => Promise<void>;
  setIsPro: (val: boolean) => void;
}

export const useAuthStore = create<AuthStore>((set, get) => ({
  user: null, profile: null, isPro: false, loading: true,

  signUp: async (email, password, name) => {
    const { data, error } = await supabase.auth.signUp({ email, password });
    if (error) throw error;
    if (data.user) await supabase.from("profiles").update({ name }).eq("id", data.user.id);
  },

  signIn: async (email, password) => {
    const { error } = await supabase.auth.signInWithPassword({ email, password });
    if (error) throw error;
    await get().loadProfile();
  },

  signOut: async () => {
    await supabase.auth.signOut();
    set({ user: null, profile: null, isPro: false });
  },

  loadProfile: async () => {
    set({ loading: true });
    const { data: { user } } = await supabase.auth.getUser();
    if (!user) { set({ loading: false }); return; }
    const { data: profile } = await supabase.from("profiles").select("*").eq("id", user.id).single();
    set({ user, profile: profile ?? null, isPro: profile?.is_pro ?? false, loading: false });
  },

  setIsPro: (val) => set({ isPro: val }),
}));
'@ | Set-Content "$root\stores\authStore.ts" -Encoding UTF8

# ============ stores/conflictStore.ts ============
@'
import { create } from "zustand";
import { supabase } from "../lib/supabase";
import { generateBasicReport, generateFullReport } from "../lib/api";
import { BasicReport, ConflictTypeId, Conflict, FullReport } from "../types";

interface ConflictStore {
  conflictType: ConflictTypeId | null;
  yourSide: string;
  currentConflictId: string | null;
  shareToken: string | null;
  basicReport: BasicReport | null;
  fullReport: FullReport | null;
  isAnalyzing: boolean;
  error: string | null;
  conflicts: Conflict[];
  historyLoading: boolean;
  setConflictType: (type: ConflictTypeId) => void;
  setYourSide: (text: string) => void;
  analyzeConflict: (userId: string) => Promise<void>;
  generateFull: (conflictId: string) => Promise<void>;
  loadHistory: (userId: string) => Promise<void>;
  reset: () => void;
}

export const useConflictStore = create<ConflictStore>((set, get) => ({
  conflictType: null, yourSide: "", currentConflictId: null, shareToken: null,
  basicReport: null, fullReport: null, isAnalyzing: false, error: null,
  conflicts: [], historyLoading: false,

  setConflictType: (type) => set({ conflictType: type }),
  setYourSide: (text) => set({ yourSide: text }),

  analyzeConflict: async (userId) => {
    const { conflictType, yourSide } = get();
    if (!conflictType || !yourSide.trim()) return;
    set({ isAnalyzing: true, error: null });
    try {
      const basicReport = await generateBasicReport(conflictType, yourSide);
      const { data: conflict, error } = await supabase.from("conflicts").insert({
        creator_id: userId, conflict_type: conflictType, title: basicReport.headline,
        creator_side: yourSide, report_basic: basicReport, status: "pending",
      }).select().single();
      if (error) throw error;
      await supabase.rpc("increment_conflict_count", { user_id: userId });
      set({ basicReport, currentConflictId: conflict.id, shareToken: conflict.share_token, isAnalyzing: false });
    } catch (err: any) {
      set({ isAnalyzing: false, error: err.message });
      throw err;
    }
  },

  generateFull: async (conflictId) => {
    set({ isAnalyzing: true, error: null });
    try {
      const { data: conflict } = await supabase.from("conflicts").select("*").eq("id", conflictId).single();
      if (!conflict) throw new Error("Conflict not found");
      if (conflict.report_full) { set({ fullReport: conflict.report_full, isAnalyzing: false }); return; }
      if (!conflict.creator_side || !conflict.other_side) throw new Error("Both sides needed");
      const fullReport = await generateFullReport(conflict.conflict_type, conflict.creator_side, conflict.other_side);
      await supabase.from("conflicts").update({ report_full: fullReport }).eq("id", conflictId);
      set({ fullReport, isAnalyzing: false });
    } catch (err: any) {
      set({ isAnalyzing: false, error: err.message });
      throw err;
    }
  },

  loadHistory: async (userId) => {
    set({ historyLoading: true });
    const { data } = await supabase.from("conflicts").select("*").eq("creator_id", userId).order("created_at", { ascending: false });
    set({ conflicts: data ?? [], historyLoading: false });
  },

  reset: () => set({ conflictType: null, yourSide: "", currentConflictId: null, shareToken: null, basicReport: null, fullReport: null, isAnalyzing: false, error: null }),
}));
'@ | Set-Content "$root\stores\conflictStore.ts" -Encoding UTF8

Write-Host "`nAll files created successfully!" -ForegroundColor Green
Write-Host "`nNext steps:" -ForegroundColor Yellow
Write-Host "1. Copy your .env.example to .env and fill in your API keys" -ForegroundColor White
Write-Host "2. Open GitHub Desktop and commit all changes" -ForegroundColor White
Write-Host "3. Push to GitHub" -ForegroundColor White
Write-Host "4. Open terminal in this folder and run: npm install" -ForegroundColor White
Write-Host "5. Then run: npx expo start" -ForegroundColor White
Write-Host "`nPress any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
