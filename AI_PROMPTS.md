# AI Usage Log — Step-by-Step Prompts

This file documents the step-by-step prompts used to build **Notice 101** sequentially from project structure and package setup through mock data, state logic, UI states, and testing.

---

### Prompt 1 — Folder Structure & Clean Architecture Setup
```text
Set up a clean feature-first folder structure for the Notice 101 Flutter project under `lib/core/{const,network_call,routes,theme,utils}` and `lib/features/notices/{data,domain,presentation}`, plus `assets/mock/` and `assets/translations/`. Enforce strict layer separation so screens and presentation controllers never import the data layer.
```

---

### Prompt 2 — Packages & Asset Configuration
```text
Configure `pubspec.yaml` for Dart 3 and latest stable Flutter with `flutter_riverpod`, `riverpod_annotation`, `go_router`, `dio`, `freezed_annotation`, `json_annotation`, `easy_localization`, `shared_preferences`, and `url_launcher`, along with dev dependencies `build_runner`, `riverpod_generator`, `freezed`, and `json_serializable`. Register `assets/translations/` and `assets/mock/notices.json`.
```

---

### Prompt 3 — Theme, Spacing, Time Utility & Localization Files
```text
Create Light and Dark themes in `lib/core/theme/` using the Notice 101 palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) and a Riverpod codegen `ThemeModeController`. Add spacing constants (`AppSpacing`), a localized 12-hour time and Bangla digit formatter (`TimeFormatter`), and complete English (`en.json`) and Bangla (`bn.json`) translation files so there is zero hard-coded user text.
```

---

### Prompt 4 — App Bootstrap, Root App Widget & GoRouter
```text
Implement `lib/core/routes/app_router.dart` using `@riverpod` codegen for the single-screen `/` route, `lib/app.dart` (`NoticeBoardApp`) wiring `MaterialApp.router` with Light/Dark themes and `EasyLocalization`, and `lib/main.dart` initializing `SharedPreferences`, `EasyLocalization`, `Dio`, and injecting `NoticeRepositoryImpl` through `ProviderScope` overrides.
```

---

### Prompt 5 — Mock JSON Data, Dio Mock API & Local Persistence
```text
Create `assets/mock/notices.json` with 12 fictional student notices in English and Bangla (`id`, `category`, `title_en`, `title_bn`, `body_en`, `body_bn`, `published_at`, `is_read`, and optional `attachment_url`). Build the data layer with `NoticeDto` (Freezed + JSON codegen), `NoticeLocalStorage` (`SharedPreferences`), a `Dio` `MockNoticeInterceptor` handling `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, and `POST /notices/read-all` with a 5-second loading delay and deterministic one-shot `failNextLoadOnce` / `failNextSaveOnce` debug switches, and `NoticeRepositoryImpl`.
```

---

### Prompt 6 — Domain Models, Riverpod State & Optimistic Rollback Logic
```text
Create the domain `Notice` Freezed entity, `NoticeFilter` enum (`All`, `Unread`, `Exams`, `Classes`, `General`), and `NoticeRepository` interface with `@riverpod` provider contract. Build `NoticesState` and `NoticesController` using Riverpod codegen to handle initial fetch, pull-to-refresh, filter selection, in-place card expansion, instant optimistic mark-as-read and mark-all-read updates, double-tap protection for in-flight saves, and automatic state rollback when a save fails.
```

---

### Prompt 7 — Single-Screen Notice Board UI, States & Bonus Interactions
```text
Build `NoticesScreen`, `NoticeCard`, and `NoticeStateViews` (`NoticeSkeletonList`, `NoticeEmptyView`, `NoticeErrorView`). Make unread notices obvious without colour alone (left accent bar, bold title, "New" badge, and category icon) while read items gently fade back. Support tap-to-expand in place, rollback SnackBar ("Couldn't mark as read" + RETRY), Unread empty view ("You're all caught up"), swipe-to-toggle read/unread with UNDO, attachment link chips, and a reviewer debug bottom sheet.
```

---

### Prompt 8 — Code Simplification, Static Analysis & Automated Tests
```text
Keep every file concise, readable, and free of unnecessary boilerplate using standard `ColorScheme`, `Dio` `Interceptor`, and direct `Future<bool>` action results. Add unit and widget tests in `test/widget_test.dart` covering local storage persistence across restarts, 5-second skeleton loading, in-place expansion with optimistic mark-read and failure rollback, Error/Empty states, and Bangla language switching, then verify `dart format` and `flutter analyze` pass with zero issues.
