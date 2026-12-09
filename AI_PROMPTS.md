# AI Usage Log — All Prompts (One by One)

This file records every prompt given to the AI coding assistant (Google Antigravity) during the development of **Notice 101**, listed sequentially one by one as required by the assessment brief.

---

### Prompt 1
```text
assesment file explaine again
```
**Outcome:** Checked the workspace for an assessment specification and requested the PDF path so all requirements could be reviewed accurately.

---

### Prompt 2
```text
@[/Users/sumon/Downloads/Assessment Brief.pdf] here the assesment file explaine everything am i able to use ai explaine bangla also do okay do it
```
**Outcome:** Read the 4-page *Notice 101* assessment PDF (`Assessment Brief.pdf`), confirmed the AI usage policy, and explained every requirement, UI state, mock API contract, tech stack rule, and deliverable in Bangla.

---

### Prompt 3
```text
you do this with my instrcutiion first give me features step by step i wll define file structure
```
**Outcome:** Outlined the step-by-step feature breakdown before writing any code.

---

### Prompt 4
```text
Now you build this step by step all sceens properly maintained strcuture and properly explainable for me do htis
```
**Outcome:** Built the initial end-to-end **Notice 101** implementation with Clean Architecture, Riverpod codegen, Freezed, GoRouter, Dio mock API, `SharedPreferences` persistence, `easy_localization` (EN/BN), Light/Dark themes, and automated tests.

---

### Prompt 5
```text
i review the code you made it so complicated this understood codebase and everything
```
*(Selected option: simplify and refactor the codebase with plain Theme, simple Dio Interceptor, and fewer files so every file is concise and easy to explain.)*

**Outcome:** Refactored the entire codebase to remove unnecessary boilerplate (`ThemeExtension`, low-level `HttpClientAdapter`, extra sealed event/failure classes) in favor of idiomatic, easy-to-read Flutter patterns (`ColorScheme`, simple `AppSpacing` constants, a standard `Dio` `Interceptor`, and direct `Future<bool>` return values for rollback SnackBars) while keeping 100% compliance with all brief requirements.
