# Running 5-User Moderated Usability Tests with Non-Leading Tasks (Tổ chức kiểm thử khả dụng 5 người dùng với kịch bản không dẫn dắt)

> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-usability-testing-5user-script` | **License:** MIT

- **EN:** Plans and executes lean 5-participant moderated usability tests with unbiased, scenario-based tasks, observation matrices, and severity-ranked synthesis.
- **VI:** **Tổ chức kiểm thử khả dụng 5 người dùng với kịch bản không dẫn dắt** - Lập kế hoạch và thực hiện kiểm thử khả dụng có điều phối với 5 người tham gia bằng các tác vụ tình huống không gợi ý sẵn, ma trận quan sát và tổng hợp vấn đề theo mức độ nghiêm trọng.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Running 5-User Moderated Usability Tests with Non-Leading Tasks** (**Tổ chức kiểm thử khả dụng 5 người dùng với kịch bản không dẫn dắt**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Validating a clickable prototype or live feature before committing heavy engineering effort.
- Diagnosing why users misunderstand a workflow, label, or navigation path.
- Running iterative test-fix-retest cycles in agile sprints.

**Sample Prompts (EN / VI):**
- *"Use `uxd-usability-testing-5user-script` to execute Running 5-User Moderated Usability Tests with Non-Leading Tasks for my current project."*
- *"Áp dụng skill `uxd-usability-testing-5user-script` (Tổ chức kiểm thử khả dụng 5 người dùng với kịch bản không dẫn dắt) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Running 5-User Moderated Usability Tests with Non-Leading Tasks."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Testing 5 representative users per distinct persona uncovers ~85% of major usability bottlenecks efficiently.
- Tasks must describe realistic user goals without using UI button names or step-by-step instructions.
- Observe what users do over what they say; never defend the design or rescue a struggling participant too early.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Prototype / Build** | Interactive Figma prototype, staging URL, or production flow to be tested. |
| **Research Questions** | 3-5 specific hypotheses or risk areas the team needs answered. |
| **Target Participant Profile** | Screening criteria matching real users (role, experience level, device). |
| **Session Logistics** | Session duration (typically 30-45 minutes), recording consent, and remote/in-person setup. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Prototype / Build": "<Interactive Figma prototype, staging URL, or pro>",
  "Research Questions": "<3-5 specific hypotheses or risk areas the team n>",
  "Target Participant Profile": "<Screening criteria matching real users (role, ex>",
  "Session Logistics": "<Session duration (typically 30-45 minutes), reco>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define Goals & Recruit 5 Matching Participants
  - Write 3-5 measurable learning objectives tied to critical user journeys.
  - Screen and schedule 5-6 participants (1 backup for no-shows) who represent the target user group.

### Step 2: Write Non-Leading Scenario Tasks
  - Convert each learning objective into a realistic scenario with a clear end-state, avoiding any UI terminology from the screen.
  - Order tasks from warm-up/broad exploration to core critical flows.

### Step 3: Prepare Moderator Script & Pilot Run
  - Draft intro script emphasizing 'we are testing the product, not you', think-aloud instructions, and recording consent.
  - Run a 15-minute dry run with a colleague to catch broken prototype links and unclear task wording.

### Step 4: Moderate Sessions & Capture Structured Notes
  - Use neutral prompts ('What did you expect to happen there?', 'What are you looking at?') instead of leading hints.
  - Log task completion (Success / Success with difficulty / Fail), time on task, misclicks, and verbatim quotes in a rainbow spreadsheet.

### Step 5: Synthesize Findings & Prioritize Fixes
  - Group observed issues by frequency (how many of 5 users hit it) and severity (blocker, major, minor).
  - Produce an actionable fix list with timestamped clips or screenshots for the product team.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Non-Leading Rule: Never include exact UI labels in the task prompt (e.g., say 'Share this report with your finance lead' instead of 'Click Export -> Invite').
- Severity Matrix: Critical (prevents task completion), Major (causes significant delay/confusion), Minor (cosmetic or slight hesitation).
- Silence Rule: Wait 5-10 seconds before intervening when a user pauses; let them verbalize their mental model.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Asking 'Would you use this feature?' or 'Do you like the layout?' instead of observing actual task behavior.
- [!] Rescuing the participant at the first sign of confusion, destroying evidence of where the UI failed.
- [!] Testing only with internal teammates who already know the product vocabulary.

### Verification Checklist
- [ ] Moderator guide with consent intro, warm-up questions, and 4-6 non-leading scenario tasks.
- [ ] Participant screener criteria and session schedule.
- [ ] Observation matrix (rainbow spreadsheet) tracking task success and error patterns across all 5 users.
- [ ] Prioritized findings report with severity ratings and concrete UI recommendations.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/uxd-usability-testing-5user-script.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\uxd-usability-testing-5user-script` (Windows) or `~/.gemini/config/plugins/uxd-usability-testing-5user-script` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/uxd-usability-testing-5user-script/` into `.agents/skills/uxd-usability-testing-5user-script` or `.claude/skills/uxd-usability-testing-5user-script`.

### Repository Layout / Cấu trúc tệp
```text
uxd-usability-testing-5user-script/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/uxd-usability-testing-5user-script/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
