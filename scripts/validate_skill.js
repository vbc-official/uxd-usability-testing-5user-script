#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "284",
  "slug": "uxd-usability-testing-5user-script",
  "title": "Running 5-User Moderated Usability Tests with Non-Leading Tasks",
  "description": "Plans and executes lean 5-participant moderated usability tests with unbiased, scenario-based tasks, observation matrices, and severity-ranked synthesis.",
  "category": "UI/UX & Design Systems",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Prototype / Build",
      "detail": "Interactive Figma prototype, staging URL, or production flow to be tested."
    },
    {
      "field": "Research Questions",
      "detail": "3-5 specific hypotheses or risk areas the team needs answered."
    },
    {
      "field": "Target Participant Profile",
      "detail": "Screening criteria matching real users (role, experience level, device)."
    },
    {
      "field": "Session Logistics",
      "detail": "Session duration (typically 30-45 minutes), recording consent, and remote/in-person setup."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define Goals & Recruit 5 Matching Participants",
      "actions": [
        "Write 3-5 measurable learning objectives tied to critical user journeys.",
        "Screen and schedule 5-6 participants (1 backup for no-shows) who represent the target user group."
      ]
    },
    {
      "stepTitle": "Write Non-Leading Scenario Tasks",
      "actions": [
        "Convert each learning objective into a realistic scenario with a clear end-state, avoiding any UI terminology from the screen.",
        "Order tasks from warm-up/broad exploration to core critical flows."
      ]
    },
    {
      "stepTitle": "Prepare Moderator Script & Pilot Run",
      "actions": [
        "Draft intro script emphasizing 'we are testing the product, not you', think-aloud instructions, and recording consent.",
        "Run a 15-minute dry run with a colleague to catch broken prototype links and unclear task wording."
      ]
    },
    {
      "stepTitle": "Moderate Sessions & Capture Structured Notes",
      "actions": [
        "Use neutral prompts ('What did you expect to happen there?', 'What are you looking at?') instead of leading hints.",
        "Log task completion (Success / Success with difficulty / Fail), time on task, misclicks, and verbatim quotes in a rainbow spreadsheet."
      ]
    },
    {
      "stepTitle": "Synthesize Findings & Prioritize Fixes",
      "actions": [
        "Group observed issues by frequency (how many of 5 users hit it) and severity (blocker, major, minor).",
        "Produce an actionable fix list with timestamped clips or screenshots for the product team."
      ]
    }
  ],
  "rules": [
    "Non-Leading Rule: Never include exact UI labels in the task prompt (e.g., say 'Share this report with your finance lead' instead of 'Click Export -> Invite').",
    "Severity Matrix: Critical (prevents task completion), Major (causes significant delay/confusion), Minor (cosmetic or slight hesitation).",
    "Silence Rule: Wait 5-10 seconds before intervening when a user pauses; let them verbalize their mental model."
  ],
  "pitfalls": [
    "Asking 'Would you use this feature?' or 'Do you like the layout?' instead of observing actual task behavior.",
    "Rescuing the participant at the first sign of confusion, destroying evidence of where the UI failed.",
    "Testing only with internal teammates who already know the product vocabulary."
  ],
  "checklist": [
    "Moderator guide with consent intro, warm-up questions, and 4-6 non-leading scenario tasks.",
    "Participant screener criteria and session schedule.",
    "Observation matrix (rainbow spreadsheet) tracking task success and error patterns across all 5 users.",
    "Prioritized findings report with severity ratings and concrete UI recommendations."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
