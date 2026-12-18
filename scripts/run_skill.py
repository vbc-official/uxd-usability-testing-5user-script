#!/usr/bin/env python3
"""Python runner and input validator for uxd-usability-testing-5user-script."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
