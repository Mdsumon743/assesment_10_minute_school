# Notice 101 — Student Notice Board

A calm, scannable, single-screen student notice board built with **Flutter (Dart 3)**, **Riverpod Codegen**, **Freezed**, **Dio**, **GoRouter**, and **Easy Localization** (English & বাংলা).

---

## Demo Video & Screenshots

### Screen Recording
- **[▶️ Watch / Download Screen Recording (`demo/videos/notice_101_demo.mp4`)](demo/videos/notice_101_demo.mp4)**

<video src="demo/videos/notice_101_demo.mp4" controls width="260"></video>

### Screenshots

| All Notices (Unread vs Read) | Unread Filter (`Unread 6`) | Category Filter (`Exams`) | Expanded In-Place (English) |
| :---: | :---: | :---: | :---: |
| <img src="demo/screenshots/01_all_notices.jpg" width="200" alt="All Notices" /> | <img src="demo/screenshots/02_unread_filter.jpg" width="200" alt="Unread Filter" /> | <img src="demo/screenshots/03_exams_category.jpg" width="200" alt="Exams Filter" /> | <img src="demo/screenshots/04_expanded_in_place_en.jpg" width="200" alt="Expanded Notice EN" /> |

| Expanded In-Place (বাংলা Light) | Dark Mode (বাংলা Expanded) | Unread Caught-Up Empty State | Error State (`Retry`) |
| :---: | :---: | :---: | :---: |
| <img src="demo/screenshots/05_expanded_in_place_bn.jpg" width="200" alt="Expanded Notice BN" /> | <img src="demo/screenshots/06_dark_mode_bn.jpg" width="200" alt="Dark Mode BN" /> | <img src="demo/screenshots/07_empty_caught_up.jpg" width="200" alt="Caught Up Empty State" /> | <img src="demo/screenshots/08_error_state.jpg" width="200" alt="Error State" /> |

---

## How to Run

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
1. **5-Second Skeleton Loading State:** Enabled by default (`loadDelay: Duration(seconds: 5)` in `MockNoticeInterceptor`). Launch the app or tap **Trigger reload now** inside the top-right **Debug (`🐞`)** sheet to verify skeleton loading for 5 seconds.
2. **Empty State:**
   - **Unread Caught-Up View:** Select the **Unread** chip and tap **Mark all read** to see *"You're all caught up"*.
   - **Global Empty View:** Open the **Debug (`🐞`)** sheet, enable **Simulate empty response**, and tap **Trigger reload now** (or comment out the list in `lib/features/notices/data/datasources/mock_notice_interceptor.dart`) to see *"No notices yet"*.
3. **Error State (`Retry`):**
   - Turn off Wi-Fi / Mobile Data on the device **or** enable **Fail next load once** in the **Debug (`🐞`)** sheet and pull to refresh / reload. Tap **Retry** to recover.
4. **Optimistic Mark-as-Read & Rollback (`RETRY`):**
   - Tap any unread card: it expands **in place**, marks itself read **instantly**, and decrements the **Unread** count badge at once.
   - To test rollback: enable **Fail next save once** in the **Debug (`🐞`)** sheet and tap an unread card (or **Mark all read**). It rolls back to unread and shows `"Couldn't mark as read"` with a **`RETRY`** button (no raw error text).
5. **Persistence Across App Restart:** Read any notice, close the app completely, and relaunch — `SharedPreferences` restores read flags into the mock API.

---

## Clean Folder Structure

```text
lib/
├── main.dart                                # App startup & ProviderScope wiring
├── app.dart                                 # MaterialApp.router, Light/Dark themes, EasyLocalization
├── core/
│   ├── const/app_constants.dart             # Asset paths, storage keys & mock delay constants
│   ├── network_call/dio_client.dart         # Dio client factory
│   ├── routes/app_router.dart               # GoRouter (@riverpod codegen)
│   ├── theme/                               # AppColors (#0891B2, #E6F6FA, #0F2530, #E5484D) & AppTheme
│   └── utils/                               # AppSpacing constants & localized Bangla time formatter
└── features/
    └── notices/
        ├── domain/                          # Notice entity (Freezed) & NoticeRepository contract
        ├── data/                            # NoticeDto, Dio MockNoticeInterceptor & SharedPreferences storage
        └── presentation/                    # NoticesController, NoticesScreen, NoticeCard & NoticeStateViews
```

> **Layer Rule Enforced:** Zero files inside `lib/features/notices/presentation/` import anything from `lib/features/notices/data/`.

---

## Key Decisions

1. **Simple `Dio` `Interceptor` for the Mock API:** `MockNoticeInterceptor` intercepts `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, and `POST /notices/read-all`, keeping read flags in memory and syncing them to `SharedPreferences` without low-level HTTP adapter boilerplate.
2. **Direct `Future<bool>` Optimistic Actions:** `NoticesController.onCardTapped`, `setReadStatus`, and `markAllAsRead` update state optimistically, guard against double taps (`savingIds` / `isMarkingAll`), roll back cleanly on error, and return `bool` so the screen shows a `RETRY` SnackBar without extra event classes.
3. **Unread Hierarchy Without Colour Alone:** Unread cards combine a 4px left bar, bold title typography (`w700`), a `"New"` / `"নতুন"` badge, and full opacity, while read cards fade back (`0.68` opacity).
4. **Standard `ColorScheme` Theming:** Uses Flutter's built-in `ColorScheme` for Light and Dark modes together with `AppSpacing` constants so styling stays concise and easy to maintain.

---

## What Was Cut

- **Separate Detail Screen:** Kept strictly to a single screen with in-place card expansion.
- **Search & Pagination:** Omitted intentionally to keep the 12-item board calm and focused on optimistic state and rollback UX.

---

## What I Would Do With More Time

1. **Offline Save Queue:** Queue failed mark-as-read actions when offline and replay automatically once reconnected.
2. **Golden UI Tests:** Add golden snapshot tests for Light/Dark modes and English/Bangla across Loading, Empty, Error, Expanded, and Rollback states.
3. **Inline Attachment Preview:** Open PDF/image attachments in an in-app preview sheet.

---

## AI Usage Log

All step-by-step prompts used to build the project are documented sequentially one by one in **[AI_PROMPTS.md](AI_PROMPTS.md)**:

1. **Prompt 1:** Folder Structure & Clean Architecture Setup (`core/` & `features/notices/{data,domain,presentation}`)
2. **Prompt 2:** Packages, Codegen & Asset Configuration (`pubspec.yaml`)
3. **Prompt 3:** Light/Dark Theme, Spacing Constants, Time Formatter & EN/BN Localization JSONs
4. **Prompt 4:** App Bootstrap (`main.dart`), Root `NoticeBoardApp` (`app.dart`) & `GoRouter`
5. **Prompt 5:** 12-Item Bilingual Mock JSON, `Dio` `MockNoticeInterceptor` (5s delay + debug switches) & `SharedPreferences` Persistence
6. **Prompt 6:** Domain `Notice` Entity, Repository Contract & Riverpod Codegen Optimistic/Rollback State Logic
7. **Prompt 7:** Single-Screen Notice Board UI, Skeleton/Empty/Error States & Bonus Interactions
8. **Prompt 8:** Code Simplification, Formatting, `flutter analyze` Verification & Automated Widget Tests
