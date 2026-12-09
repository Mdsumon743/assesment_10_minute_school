import 'dart:convert';
import 'dart:io';

import 'package:assesment_10_minute_school/app.dart';
import 'package:assesment_10_minute_school/core/const/app_constants.dart';
import 'package:assesment_10_minute_school/core/network_call/dio_client.dart';
import 'package:assesment_10_minute_school/features/notices/data/datasources/connectivity_probe.dart';
import 'package:assesment_10_minute_school/features/notices/data/datasources/mock_notice_http_adapter.dart';
import 'package:assesment_10_minute_school/features/notices/data/datasources/notice_local_storage.dart';
import 'package:assesment_10_minute_school/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:assesment_10_minute_school/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

late Map<String, dynamic> _enTranslations;
late Map<String, dynamic> _bnTranslations;
late String _rawNoticesJson;

class _InMemoryTranslationLoader extends AssetLoader {
  const _InMemoryTranslationLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    final map = locale.languageCode == 'bn' ? _bnTranslations : _enTranslations;
    return Map<String, dynamic>.of(map);
  }
}

class _InMemoryNoticeAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    final bytes = utf8.encode(_rawNoticesJson);
    return ByteData.sublistView(Uint8List.fromList(bytes));
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) {
    return SynchronousFuture<String>(_rawNoticesJson);
  }
}

Future<
  ({
    NoticeRepositoryImpl repository,
    MockNoticeHttpAdapter adapter,
    SharedPreferences prefs,
  })
>
_buildTestStack({
  Duration loadDelay = const Duration(seconds: 5),
  Duration saveDelay = const Duration(milliseconds: 200),
  Map<String, Object>? initialPrefs,
}) async {
  SharedPreferences.setMockInitialValues(
    initialPrefs ?? const <String, Object>{},
  );
  final prefs = await SharedPreferences.getInstance();
  final storage = NoticeLocalStorage(prefs);
  final adapter = MockNoticeHttpAdapter(
    localStorage: storage,
    assetBundle: _InMemoryNoticeAssetBundle(),
    connectivityProbe: const ConnectivityProbe(enabled: false),
    loadDelay: loadDelay,
    saveDelay: saveDelay,
  );
  final dio = DioClient.create(adapter: adapter);
  final repository = NoticeRepositoryImpl(dio: dio, mockAdapter: adapter);
  return (repository: repository, adapter: adapter, prefs: prefs);
}

Widget _wrapTestApp({
  required NoticeRepositoryImpl repository,
  required MockNoticeHttpAdapter adapter,
}) {
  return EasyLocalization(
    supportedLocales: AppConstants.supportedLocales,
    path: AppConstants.translationsPath,
    fallbackLocale: AppConstants.englishLocale,
    startLocale: AppConstants.englishLocale,
    useOnlyLangCode: true,
    assetLoader: const _InMemoryTranslationLoader(),
    saveLocale: false,
    child: ProviderScope(
      overrides: [
        noticeRepositoryProvider.overrideWithValue(repository),
        mockDebugControlProvider.overrideWithValue(adapter),
      ],
      child: const NoticeBoardApp(),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    _enTranslations = jsonDecode(
      await File('assets/translations/en.json').readAsString(),
    ) as Map<String, dynamic>;
    _bnTranslations = jsonDecode(
      await File('assets/translations/bn.json').readAsString(),
    ) as Map<String, dynamic>;
    _rawNoticesJson = await File('assets/mock/notices.json').readAsString();

    SharedPreferences.setMockInitialValues(const <String, Object>{});
    await EasyLocalization.ensureInitialized();
    EasyLocalization.logger.enableLevels = const [];
  });

  group('Mock API & Local Storage Persistence', () {
    test('persists read flags in memory and survives simulated app restart', () async {
      final stack = await _buildTestStack(
        loadDelay: const Duration(milliseconds: 10),
        saveDelay: const Duration(milliseconds: 10),
      );

      final initial = await stack.repository.getNotices();
      expect(initial.length, 12);
      final firstUnread = initial.firstWhere((n) => !n.isRead);

      await stack.repository.markAsRead(firstUnread.id);

      // Next GET from in-memory Mock API reflects updated read state.
      final afterRead = await stack.repository.getNotices();
      expect(
        afterRead.firstWhere((n) => n.id == firstUnread.id).isRead,
        isTrue,
      );

      // Simulate app restart with a brand new adapter backed by the same prefs.
      final restartedStorage = NoticeLocalStorage(stack.prefs);
      final restartedAdapter = MockNoticeHttpAdapter(
        localStorage: restartedStorage,
        assetBundle: _InMemoryNoticeAssetBundle(),
        connectivityProbe: const ConnectivityProbe(enabled: false),
        loadDelay: const Duration(milliseconds: 10),
        saveDelay: const Duration(milliseconds: 10),
      );
      final restartedRepo = NoticeRepositoryImpl(
        dio: DioClient.create(adapter: restartedAdapter),
        mockAdapter: restartedAdapter,
      );

      final afterRestart = await restartedRepo.getNotices();
      expect(
        afterRestart.firstWhere((n) => n.id == firstUnread.id).isRead,
        isTrue,
      );
    });
  });

  group('Notice 101 UI & State Verification', () {
    testWidgets(
      'keeps skeleton loading visible during 5-second delay then renders notices',
      (tester) async {
        final stack = await _buildTestStack(
          loadDelay: const Duration(seconds: 5),
        );

        await tester.pumpWidget(
          _wrapTestApp(repository: stack.repository, adapter: stack.adapter),
        );
        await tester.pump();
        await tester.pump();

        // Skeleton visible immediately and still visible at 4 seconds.
        expect(
          find.byKey(const ValueKey<String>('notice_skeleton_list')),
          findsOneWidget,
        );
        await tester.pump(const Duration(seconds: 4));
        expect(
          find.byKey(const ValueKey<String>('notice_skeleton_list')),
          findsOneWidget,
        );

        // After full 5 seconds, notices list renders.
        await tester.pump(const Duration(seconds: 1, milliseconds: 100));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('notices_list_view')),
          findsOneWidget,
        );
        expect(find.text('Class rescheduled'), findsOneWidget);
      },
    );

    testWidgets(
      'expands unread notice in place, optimistically marks read, and rolls back on failure',
      (tester) async {
        final stack = await _buildTestStack(
          loadDelay: const Duration(milliseconds: 50),
          saveDelay: const Duration(milliseconds: 300),
        );
        stack.adapter.setFailNextSaveOnce(true);

        await tester.pumpWidget(
          _wrapTestApp(repository: stack.repository, adapter: stack.adapter),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pumpAndSettle();

        // Initially 6 unread notices and n_001 has a "New" badge.
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsOneWidget,
        );
        expect(find.text('6'), findsOneWidget);

        // Tap n_001 -> expands in place AND optimistically removes "New" badge at once.
        await tester.tap(
          find.byKey(const ValueKey<String>('notice_card_n_001')),
        );
        await tester.pump();

        expect(
          find.byKey(const ValueKey<String>('expanded_body_n_001')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsNothing,
        );
        expect(find.text('5'), findsOneWidget);

        // Once the armed save fails after 300ms, item rolls back to unread + shows RETRY snackbar.
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsOneWidget,
        );
        expect(find.text('6'), findsOneWidget);
        expect(find.text("Couldn't mark as read"), findsOneWidget);
        expect(find.text('RETRY'), findsOneWidget);
      },
    );

    testWidgets(
      'displays Error State on load failure and recovers on Retry, plus Unread caught-up Empty State',
      (tester) async {
        final stack = await _buildTestStack(
          loadDelay: const Duration(milliseconds: 50),
          saveDelay: const Duration(milliseconds: 50),
        );
        stack.adapter.setFailNextLoadOnce(true);

        await tester.pumpWidget(
          _wrapTestApp(repository: stack.repository, adapter: stack.adapter),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pumpAndSettle();

        // Error state appears because one-shot load failure was armed.
        expect(
          find.byKey(const ValueKey<String>('notice_error_view')),
          findsOneWidget,
        );
        expect(find.text("Couldn't load notices"), findsOneWidget);

        // Tap Retry -> one-shot failure was already consumed, so notices load cleanly.
        await tester.tap(
          find.byKey(const ValueKey<String>('error_retry_button')),
        );
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('notices_list_view')),
          findsOneWidget,
        );

        // Switch to Unread filter and tap Mark all read -> friendly "You're all caught up" view.
        await tester.tap(
          find.byKey(const ValueKey<String>('filter_chip_unread')),
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey<String>('mark_all_read_button')),
        );
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pumpAndSettle();

        expect(find.text("You're all caught up"), findsOneWidget);
      },
    );

    testWidgets('supports Bangla localization switch and global Empty State', (
      tester,
    ) async {
      final stack = await _buildTestStack(
        loadDelay: const Duration(milliseconds: 50),
      );

      await tester.pumpWidget(
        _wrapTestApp(repository: stack.repository, adapter: stack.adapter),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      // Switch locale from English to Bangla.
      await tester.tap(
        find.byKey(const ValueKey<String>('language_toggle_button')),
      );
      await tester.pumpAndSettle();

      expect(find.text('নোটিশসমূহ'), findsOneWidget);
      expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);

      // Simulate global empty response and reload.
      stack.adapter.setSimulateEmptyResponse(true);
      await tester.tap(
        find.byKey(const ValueKey<String>('debug_panel_button')),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey<String>('debug_reload_now_button')),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey<String>('notice_empty_view')),
        findsOneWidget,
      );
      expect(find.text('এখনও কোনো নোটিশ নেই'), findsOneWidget);
    });
  });
}
