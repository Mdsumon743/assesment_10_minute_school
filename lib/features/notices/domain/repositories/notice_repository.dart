import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../entities/notice.dart';

part 'notice_repository.g.dart';

/// Simple repository contract between presentation and data layers.
/// Screens and controllers only depend on this interface, never on `data/`.
abstract class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAllAsRead();

  Future<void> setReadStatus(String id, {required bool isRead});

  Future<void> resetDemoData();

  // Simple one-shot debug switches required by the assessment brief
  bool get failNextLoadOnce;
  set failNextLoadOnce(bool value);

  bool get failNextSaveOnce;
  set failNextSaveOnce(bool value);

  bool get simulateEmpty;
  set simulateEmpty(bool value);
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('Provided in main.dart via ProviderScope');
}
