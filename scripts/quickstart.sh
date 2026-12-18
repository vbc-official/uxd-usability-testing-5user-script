#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="284"
SKILL_SLUG="uxd-usability-testing-5user-script"
REPO_URL="https://github.com/vbc-official/uxd-usability-testing-5user-script.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Prototype / Build" "Interactive Figma prototype, staging URL, or production flow to be tested."
  printf '  - %s: %s\n' "Research Questions" "3-5 specific hypotheses or risk areas the team needs answered."
  printf '  - %s: %s\n' "Target Participant Profile" "Screening criteria matching real users (role, experience level, device)."
  printf '  - %s: %s\n' "Session Logistics" "Session duration (typically 30-45 minutes), recording consent, and remote/in-person setup."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Moderator guide with consent intro, warm-up questions, and 4-6 non-leading scenario tasks."
  printf '%s\n' "2. [ ] Participant screener criteria and session schedule."
  printf '%s\n' "3. [ ] Observation matrix (rainbow spreadsheet) tracking task success and error patterns across all 5 users."
  printf '%s\n' "4. [ ] Prioritized findings report with severity ratings and concrete UI recommendations."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Define Goals & Recruit 5 Matching Participants"
  printf '   - %s\n' "Write 3-5 measurable learning objectives tied to critical user journeys."
  printf '   - %s\n' "Screen and schedule 5-6 participants (1 backup for no-shows) who represent the target user group."
  printf '%s\n' "2. Write Non-Leading Scenario Tasks"
  printf '   - %s\n' "Convert each learning objective into a realistic scenario with a clear end-state, avoiding any UI terminology from the screen."
  printf '   - %s\n' "Order tasks from warm-up/broad exploration to core critical flows."
  printf '%s\n' "3. Prepare Moderator Script & Pilot Run"
  printf '   - %s\n' "Draft intro script emphasizing 'we are testing the product, not you', think-aloud instructions, and recording consent."
  printf '   - %s\n' "Run a 15-minute dry run with a colleague to catch broken prototype links and unclear task wording."
  printf '%s\n' "4. Moderate Sessions & Capture Structured Notes"
  printf '   - %s\n' "Use neutral prompts ('What did you expect to happen there?', 'What are you looking at?') instead of leading hints."
  printf '   - %s\n' "Log task completion (Success / Success with difficulty / Fail), time on task, misclicks, and verbatim quotes in a rainbow spreadsheet."
  printf '%s\n' "5. Synthesize Findings & Prioritize Fixes"
  printf '   - %s\n' "Group observed issues by frequency (how many of 5 users hit it) and severity (blocker, major, minor)."
  printf '   - %s\n' "Produce an actionable fix list with timestamped clips or screenshots for the product team."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Non-Leading Rule: Never include exact UI labels in the task prompt (e.g., say 'Share this report with your finance lead' instead of 'Click Export -> Invite')."
  printf '  * %s\n' "Severity Matrix: Critical (prevents task completion), Major (causes significant delay/confusion), Minor (cosmetic or slight hesitation)."
  printf '  * %s\n' "Silence Rule: Wait 5-10 seconds before intervening when a user pauses; let them verbalize their mental model."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
