import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/const/app_constants.dart';
import 'core/network_call/dio_client.dart';
import 'features/notices/data/datasources/mock_notice_interceptor.dart';
import 'features/notices/data/datasources/notice_local_storage.dart';
import 'features/notices/data/repositories/notice_repository_impl.dart';
import 'features/notices/domain/repositories/notice_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  EasyLocalization.logger.enableLevels = const [];

  final prefs = await SharedPreferences.getInstance();
  final storage = NoticeLocalStorage(prefs);
  final mockInterceptor = MockNoticeInterceptor(localStorage: storage);
  final dio = DioClient.create(mockInterceptor: mockInterceptor);
  final repository = NoticeRepositoryImpl(
    dio: dio,
    mockInterceptor: mockInterceptor,
  );

  runApp(
    EasyLocalization(
      supportedLocales: AppConstants.supportedLocales,
      path: AppConstants.translationsPath,
      fallbackLocale: AppConstants.englishLocale,
      startLocale: AppConstants.englishLocale,
      useOnlyLangCode: true,
      child: ProviderScope(
        overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
        child: const NoticeBoardApp(),
      ),
    ),
  );
}
