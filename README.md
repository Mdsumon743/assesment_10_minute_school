# Notice 101 — Student Notice Board

A calm, scannable, single-screen student notice board built with **Flutter (Dart 3)**, **Riverpod Codegen**, **Freezed**, **Dio**, **GoRouter**, and **Easy Localization** (English & বাংলা).

---

## How to Run

### Prerequisites
- Latest stable **Flutter SDK** (Dart 3+)

### Commands
```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Regenerate Freezed / JSON / Riverpod codegen files
dart run build_runner build

# 3. Verify static analysis & run automated tests
flutter analyze
flutter test

# 4. Run on a connected phone, Android emulator, or iOS simulator
flutter run
```

### Reviewer Guide: Verifying All Required States
1. **5-Second Skeleton Loading State:** Kept enabled by default (`loadDelay: Duration(seconds: 5)` in `MockNoticeHttpAdapter`). Launch the app or tap **Trigger reload now** inside the top-right **Debug (`🐞`)** sheet to verify pulsing skeleton cards for 5 seconds.
2. **Empty State:**
   - **Unread Empty View:** Select the **Unread** filter chip and tap **Mark all read** to see *"You're all caught up"*.
   - **Global Empty View:** Open the top-right **Debug (`🐞`)** sheet, toggle **Simulate empty response**, and tap **Trigger reload now** (or comment out `responseNotices = filtered` at line 142 of `lib/features/notices/data/datasources/mock_notice_http_adapter.dart`) to see *"No notices yet"*.
3. **Error State (`Retry`):**
   - Turn off Wi-Fi / Mobile Data on the device **or** enable **Fail next load once** in the **Debug (`🐞`)** sheet and pull to refresh / tap **Trigger reload now**.
   - Tap **Retry** after reconnecting (or immediately after the one-shot failure) to recover.
4. **Optimistic Mark-as-Read & Rollback (`RETRY`):**
   - Tap any unread notice card: it expands **in place**, marks itself read **instantly**, and decrements the **Unread** badge count at once.
   - To verify rollback: open the **Debug (`🐞`)** sheet, enable **Fail next save once**, and tap an unread notice (or **Mark all read**). The item optimistically marks read, then cleanly rolls back to unread and shows a floating snackbar (`"Couldn't mark as read"` + **`RETRY`**) with zero raw error text.
5. **Persistence Across App Restart:** Read any unread notice, fully terminate the app, and relaunch — `SharedPreferences` restores your read flags into the mock API on startup.

---

## Architecture & Folder Structure

```text
lib/
├── main.dart                                # Composition root & ProviderScope overrides
├── app.dart                                 # MaterialApp.router, Light/Dark themes, EasyLocalization
├── core/
│   ├── const/app_constants.dart             # Asset paths, storage keys & mock delay constants
│   ├── global/app_router.dart               # GoRouter (@riverpod codegen)
│   ├── network_call/dio_client.dart         # Dio client factory
│   ├── theme/                               # Palette (#0891B2, #E6F6FA, #0F2530, #E5484D) & Light/Dark ThemeData
│   └── utils/                               # ThemeExtension spacing/semantic tokens & Bangla time formatter
└── features/
    └── notices/
        ├── domain/                          # Pure entities, semantic failures, repository contracts
        ├── data/                            # Dio MockNoticeHttpAdapter, DTOs, SharedPreferences storage
        └── presentation/                    # Riverpod controllers, NoticesScreen, cards, state views
```

> **Strict Layer Rule Enforced:** Zero files inside `lib/features/notices/presentation/` import anything from `lib/features/notices/data/`. Dependency wiring happens exclusively at the composition root (`lib/main.dart`) via `ProviderScope` overrides of domain providers.

---

## Key Decisions

1. **Custom `Dio` `HttpClientAdapter` for the Mock API:** Implementing `HttpClientAdapter` (`MockNoticeHttpAdapter`) lets `NoticeRepositoryImpl` execute real `Dio` HTTP calls (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`) against an in-memory stateful server without needing an external server or API keys.
2. **Dual Read-State Persistence (In-Memory + `SharedPreferences`):** Every successful write mutates the mock adapter's in-memory list (so subsequent `GET` requests return updated flags) **and** writes a `{noticeId: isRead}` JSON map to `SharedPreferences` (surviving app restarts and supporting both read and swipe-unread overrides).
3. **Unread Accessibility Beyond Colour Alone:** Unread cards combine four non-colour cues — a 4px leading structural bar, bold title weight (`w700` vs `w500`), a `"New"` / `"নতুন"` pill badge, and higher-contrast iconography — while read cards gently fade back.
4. **Non-Jarring In-Place Reading in the Unread Tab:** When a student is on the **Unread** filter and taps an unread notice to expand it, the unread count badge decrements immediately, while the expanded card remains visible until collapsed so the text does not vanish mid-sentence.
5. **Double-Tap & Concurrent Save Guard:** `pendingNoticeIds` and `isMarkingAllRead` inside `NoticesBoardState` prevent duplicate network requests on rapid taps while keeping optimistic UI instantaneous.
6. **Deterministic Debug Panel + Real Offline Detection:** Avoids flaky random errors by providing one-shot switches (**Fail next load once**, **Fail next save once**, **Simulate empty response**) alongside host connectivity detection so both Airplane Mode testing and deterministic UI testing work reliably.

---

## What Was Cut

- **Separate Detail Route & Deep-Link History:** Kept strictly to a single screen with in-place card expansion as specified in the brief (`GoRouter` serves `/` directly).
- **Pagination / Infinite Scroll & Search Bar:** Cut intentionally to keep the 12-item board calm, fast to scan, and focused on rock-solid optimistic updates and rollback UX.
- **Push Notification / Background Sync:** Out of scope for a mock-only single-screen assessment.

---

## What I Would Do With More Time

1. **Offline Mutation Queue:** Queue failed `markAsRead` actions locally when offline and replay them automatically once connectivity returns.
2. **Golden Screenshot Tests:** Add `matchesGoldenFile` tests across Light/Dark themes and English/Bangla locales for every screen state (Loading, Empty, Caught Up, Error, Expanded, Rollback Snackbar).
3. **Rich Notice Attachments & Inline Preview:** Support inline PDF/image preview sheets for attachment chips instead of external browser launch alone.
4. **Accessibility Semantics Audit:** Add custom `Semantics` announcements (`SemanticsService.announce`) when optimistic rollbacks happen so VoiceOver/TalkBack users hear immediate confirmation.

---

## Deliverables Checklist (Screenshots & Recording)

Capture on one phone (Light/Dark + EN/BN as needed):
- [ ] `1. Notices` list (showing unread vs. read hierarchy & filter chips)
- [ ] `2. Notice opened (in place)` (showing expanded body & attachment chip)
- [ ] `3. Save failed (rollback)` (card reverted to `New` + `"Couldn't mark as read"` `RETRY` snackbar)
- [ ] `Loading` (5-second skeleton placeholders)
- [ ] `Empty` (`"No notices yet"` & Unread filter's `"You're all caught up"`)
- [ ] `Error` (`"Couldn't load notices"` with `Retry` button)
- [ ] **30-second screen recording** demonstrating skeleton load -> tap to expand & mark read -> filter chips -> armed save failure rollback & `RETRY`.

---

## AI Usage Log

All prompts used during development are logged one by one in **[AI_PROMPTS.md](AI_PROMPTS.md)**:

1. `assesment file explaine again`
2. `@[/Users/sumon/Downloads/Assessment Brief.pdf] here the assesment file explaine everything am i able to use ai explaine bangla also do okay do it`
3. `you do this with my instrcutiion first give me features step by step i wll define file structure`
4. `Now you build this step by step all sceens properly maintained strcuture and properly explainable for me do htis`
