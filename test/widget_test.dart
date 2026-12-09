import 'dart:convert';
import 'dart:io';

import 'package:assesment_10_minute_school/app.dart';
import 'package:assesment_10_minute_school/core/const/app_constants.dart';
import 'package:assesment_10_minute_school/core/network_call/dio_client.dart';
import 'package:assesment_10_minute_school/features/notices/data/datasources/mock_notice_interceptor.dart';
import 'package:assesment_10_minute_school/features/notices/data/datasources/notice_local_storage.dart';
import 'package:assesment_10_minute_school/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:assesment_10_minute_school/features/notices/domain/repositories/notice_repository.dart';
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

Future<({NoticeRepositoryImpl repository, SharedPreferences prefs})>
_buildTestStack({
  Duration loadDelay = const Duration(seconds: 5),
  Duration saveDelay = const Duration(milliseconds: 200),
}) async {
  SharedPreferences.setMockInitialValues(const <String, Object>{});
  final prefs = await SharedPreferences.getInstance();
  final storage = NoticeLocalStorage(prefs);
  final interceptor = MockNoticeInterceptor(
    localStorage: storage,
    assetBundle: _InMemoryNoticeAssetBundle(),
    checkDeviceInternet: false,
    loadDelay: loadDelay,
    saveDelay: saveDelay,
  );
  final dio = DioClient.create(mockInterceptor: interceptor);
  final repository = NoticeRepositoryImpl(
    dio: dio,
    mockInterceptor: interceptor,
  );
  return (repository: repository, prefs: prefs);
}

Widget _wrapTestApp(NoticeRepository repository) {
  return EasyLocalization(
    supportedLocales: AppConstants.supportedLocales,
    path: AppConstants.translationsPath,
    fallbackLocale: AppConstants.englishLocale,
    startLocale: AppConstants.englishLocale,
    useOnlyLangCode: true,
    assetLoader: const _InMemoryTranslationLoader(),
    saveLocale: false,
    child: ProviderScope(
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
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

  test(
    'persists read flags in memory and survives simulated app restart',
    () async {
      final stack = await _buildTestStack(
        loadDelay: const Duration(milliseconds: 10),
        saveDelay: const Duration(milliseconds: 10),
      );

      final initial = await stack.repository.getNotices();
      expect(initial.length, 12);
      final unread = initial.firstWhere((n) => !n.isRead);

      await stack.repository.markAsRead(unread.id);

      // Next GET from in-memory Mock API returns updated read flag.
      final afterRead = await stack.repository.getNotices();
      expect(afterRead.firstWhere((n) => n.id == unread.id).isRead, isTrue);

      // Simulate app restart using the same SharedPreferences instance.
      final restartedInterceptor = MockNoticeInterceptor(
        localStorage: NoticeLocalStorage(stack.prefs),
        assetBundle: _InMemoryNoticeAssetBundle(),
        checkDeviceInternet: false,
        loadDelay: const Duration(milliseconds: 10),
      );
      final restartedRepo = NoticeRepositoryImpl(
        dio: DioClient.create(mockInterceptor: restartedInterceptor),
        mockInterceptor: restartedInterceptor,
      );

      final afterRestart = await restartedRepo.getNotices();
      expect(afterRestart.firstWhere((n) => n.id == unread.id).isRead, isTrue);
    },
  );

  testWidgets(
    'shows skeleton loading for 5 seconds then renders notice cards',
    (tester) async {
      final stack = await _buildTestStack(
        loadDelay: const Duration(seconds: 5),
      );

      await tester.pumpWidget(_wrapTestApp(stack.repository));
      await tester.pump();
      await tester.pump();

      expect(
        find.byKey(const ValueKey<String>('notice_skeleton_list')),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 4));
      expect(
        find.byKey(const ValueKey<String>('notice_skeleton_list')),
        findsOneWidget,
      );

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
    'expands card in place, optimistically marks read, and rolls back on failure',
    (tester) async {
      final stack = await _buildTestStack(
        loadDelay: const Duration(milliseconds: 50),
        saveDelay: const Duration(milliseconds: 250),
      );
      stack.repository.failNextSaveOnce = true;

      await tester.pumpWidget(_wrapTestApp(stack.repository));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey<String>('new_badge_n_001')),
        findsOneWidget,
      );
      expect(find.text('6'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_001')));
      await tester.pump();

      // Optimistic update: expanded in place, New badge gone, badge count 5.
      expect(
        find.byKey(const ValueKey<String>('expanded_body_n_001')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey<String>('new_badge_n_001')),
        findsNothing,
      );
      expect(find.text('5'), findsOneWidget);

      // Save fails -> rolls back to unread + shows RETRY snackbar.
      await tester.pump(const Duration(milliseconds: 300));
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
    'handles Error State + Retry, Unread caught-up state, and Bangla switch',
    (tester) async {
      final stack = await _buildTestStack(
        loadDelay: const Duration(milliseconds: 50),
        saveDelay: const Duration(milliseconds: 50),
      );
      stack.repository.failNextLoadOnce = true;

      await tester.pumpWidget(_wrapTestApp(stack.repository));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't load notices"), findsOneWidget);

      await tester.tap(
        find.byKey(const ValueKey<String>('error_retry_button')),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey<String>('notices_list_view')),
        findsOneWidget,
      );

      // Switch to Unread filter and Mark all read -> "You're all caught up"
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

      // Switch language to Bangla
      await tester.tap(
        find.byKey(const ValueKey<String>('language_toggle_button')),
      );
      await tester.pumpAndSettle();

      expect(find.text('নোটিশসমূহ'), findsOneWidget);
      expect(find.text('সব নোটিশ পড়া হয়ে গেছে'), findsOneWidget);
    },
  );
}
