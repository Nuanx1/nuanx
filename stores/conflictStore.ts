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
