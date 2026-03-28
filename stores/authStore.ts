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
