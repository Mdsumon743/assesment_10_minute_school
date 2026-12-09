import '../entities/debug_failure_config.dart';
import '../entities/notice.dart';

/// Domain contract for fetching and persisting student notices.
abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String noticeId);

  Future<int> markAllAsRead();

  Future<void> setReadStatus({
    required String noticeId,
    required bool isRead,
  });

  Future<void> resetToInitialMockState();
}

/// Domain contract for deterministic one-shot failure and empty-state switches.
abstract interface class MockDebugControl {
  DebugFailureConfig get currentConfig;

  Stream<DebugFailureConfig> watchConfig();

  void setFailNextLoadOnce(bool enabled);

  void setFailNextSaveOnce(bool enabled);

  void setSimulateEmptyResponse(bool enabled);
}
