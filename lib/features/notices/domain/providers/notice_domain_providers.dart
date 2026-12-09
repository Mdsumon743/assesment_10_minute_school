import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repositories/notice_repository.dart';

part 'notice_domain_providers.g.dart';

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in ProviderScope at startup.',
  );
}

@Riverpod(keepAlive: true)
MockDebugControl mockDebugControl(Ref ref) {
  throw UnimplementedError(
    'mockDebugControlProvider must be overridden in ProviderScope at startup.',
  );
}
