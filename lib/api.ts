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
      system: "You are Nuanx â€” a neutral conflict analysis AI. Analyze one side of a conflict without judgment. Respond in valid JSON only. No markdown, no preamble.",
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
      system: "You are Nuanx â€” the world's most emotionally intelligent conflict analysis AI. You have both sides. Be completely neutral. Respond in valid JSON only.",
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
