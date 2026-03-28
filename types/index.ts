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
