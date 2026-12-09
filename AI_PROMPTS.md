# AI Usage Log — All Prompts (One by One)

This file records every prompt given to the AI coding assistant (Google Antigravity) during the development of **Notice 101**, listed sequentially one by one as required by the assessment brief.

---

### Prompt 1
```text
assesment file explaine again
```
**Outcome:** Checked the workspace for an assessment brief and requested the PDF path so all requirements could be reviewed accurately.

---

### Prompt 2
```text
@[/Users/sumon/Downloads/Assessment Brief.pdf] here the assesment file explaine everything am i able to use ai explaine bangla also do okay do it
```
**Outcome:** Read the 4-page *Notice 101* assessment PDF (`Assessment Brief.pdf`), confirmed the AI usage policy (allowed without restriction provided every file/design choice is understood and all prompts are logged one by one), and explained every requirement, UI state, mock API contract, tech stack rule, and deliverable in Bangla.

---

### Prompt 3
```text
you do this with my instrcutiion first give me features step by step i wll define file structure
```
**Outcome:** Outlined the 6-step engineering plan (Foundation/Theme/Localization -> Mock Data & Dio Mock API -> Domain Entities & Contracts -> Riverpod Codegen State & Optimistic Rollback -> Single-Screen UI & Mandatory States -> Bonus Features) before writing code.

---

### Prompt 4
```text
Now you build this step by step all sceens properly maintained strcuture and properly explainable for me do htis
```
**Outcome:** Implemented the complete **Notice 101** application step by step following strict Clean Architecture (`lib/features/notices/{data,domain,presentation}` where `presentation` never imports `data`), Riverpod codegen, Freezed models, GoRouter, Dio mock HTTP adapter with 5-second skeleton delay and deterministic one-shot failure switches, `SharedPreferences` read-state persistence, `easy_localization` (English & Bangla with zero hard-coded UI strings), Light & Dark themes, bonus interactions (Category filter chips, Swipe-to-toggle read/unread with Undo, Attachment link chips), automated unit/widget tests, formatting, analyzer verification, and documentation.
