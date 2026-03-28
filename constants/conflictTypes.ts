import { ConflictType } from "../types";

export const CONFLICT_TYPES: ConflictType[] = [
  { id: "relationship", label: "Relationship", emoji: "ðŸ’”", color: "#BE185D", pale: "#FDF2F8", prompt: "romantic relationship conflict" },
  { id: "breakup", label: "Breakup", emoji: "ðŸŒªï¸", color: "#9F1239", pale: "#FFF1F2", prompt: "breakup situation" },
  { id: "political", label: "Political", emoji: "ðŸ—³ï¸", color: "#6D28D9", pale: "#EDE9FE", prompt: "political disagreement" },
  { id: "workplace", label: "Workplace", emoji: "ðŸ’¼", color: "#B45309", pale: "#FFFBEB", prompt: "workplace conflict" },
  { id: "family", label: "Family", emoji: "ðŸ ", color: "#059669", pale: "#ECFDF5", prompt: "family conflict" },
  { id: "friendship", label: "Friendship", emoji: "ðŸ¤", color: "#0284C7", pale: "#EFF6FF", prompt: "friendship conflict" },
  { id: "social", label: "Social / Online", emoji: "ðŸ“±", color: "#374151", pale: "#F9FAFB", prompt: "social media conflict" },
  { id: "legal", label: "Legal / Civil", emoji: "âš–ï¸", color: "#4B5563", pale: "#F3F4F6", prompt: "legal dispute" },
];
