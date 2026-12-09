import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_failure.dart';
import '../../domain/providers/notice_domain_providers.dart';
import 'notices_state.dart';

part 'notices_controller.g.dart';

@riverpod
class NoticesController extends _$NoticesController {
  int _nextEventId = 1;

  @override
  NoticesBoardState build() {
    Future<void>.microtask(loadInitialNotices);
    return const NoticesBoardState(isInitialLoading: true);
  }

  /// Initial load or Retry from full-screen Error State (shows 5s skeletons).
  Future<void> loadInitialNotices() async {
    state = state.copyWith(
      isInitialLoading: true,
      isRefreshing: false,
      loadError: null,
      expandedNoticeId: null,
    );

    try {
      final notices = await ref.read(noticeRepositoryProvider).getNotices();
      if (!ref.mounted) return;
      state = state.copyWith(
        isInitialLoading: false,
        notices: notices,
        loadError: null,
      );
    } on NoticeFailure catch (failure) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isInitialLoading: false,
        notices: const <Notice>[],
        loadError: failure,
      );
    } on Object {
      if (!ref.mounted) return;
      state = state.copyWith(
        isInitialLoading: false,
        notices: const <Notice>[],
        loadError: const NoticeFailure.loadFailed(),
      );
    }
  }

  /// Pull-to-refresh handler. Shows Error State if refresh fails.
  Future<void> refreshNotices() async {
    if (state.isInitialLoading || state.isRefreshing) return;

    state = state.copyWith(isRefreshing: true, loadError: null);
    try {
      final notices = await ref.read(noticeRepositoryProvider).getNotices();
      if (!ref.mounted) return;
      state = state.copyWith(
        isRefreshing: false,
        notices: notices,
        loadError: null,
      );
    } on NoticeFailure catch (failure) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isRefreshing: false,
        notices: const <Notice>[],
        loadError: failure,
      );
    } on Object {
      if (!ref.mounted) return;
      state = state.copyWith(
        isRefreshing: false,
        notices: const <Notice>[],
        loadError: const NoticeFailure.loadFailed(),
      );
    }
  }

  void selectFilter(NoticeFilter filter) {
    if (state.activeFilter == filter) return;
    state = state.copyWith(
      activeFilter: filter,
      expandedNoticeId: null,
    );
  }

  /// Expands or collapses a notice card in place.
  /// If the notice is unread, marks it read optimistically right away and
  /// decrements the unread badge count at once, with rollback on save failure.
  Future<void> onNoticeTapped(String noticeId) async {
    final isCurrentlyExpanded = state.expandedNoticeId == noticeId;
    if (isCurrentlyExpanded) {
      state = state.copyWith(expandedNoticeId: null);
      return;
    }

    state = state.copyWith(expandedNoticeId: noticeId);

    final index = state.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final target = state.notices[index];
    if (target.isRead) return;

    await markSingleAsRead(noticeId);
  }

  /// Optimistically marks a single notice read with double-tap protection and rollback.
  Future<void> markSingleAsRead(String noticeId) async {
    // Double-tap / concurrent save protection.
    if (state.pendingNoticeIds.contains(noticeId) || state.isMarkingAllRead) {
      return;
    }

    final index = state.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final originalNotice = state.notices[index];
    if (originalNotice.isRead) return;

    final optimisticList = List<Notice>.of(state.notices);
    optimisticList[index] = originalNotice.copyWith(isRead: true);

    state = state.copyWith(
      notices: optimisticList,
      pendingNoticeIds: <String>{...state.pendingNoticeIds, noticeId},
    );

    try {
      await ref.read(noticeRepositoryProvider).markAsRead(noticeId);
      if (!ref.mounted) return;
      final remainingPending = Set<String>.of(state.pendingNoticeIds)
        ..remove(noticeId);
      state = state.copyWith(pendingNoticeIds: remainingPending);
    } on Object {
      if (!ref.mounted) return;
      _rollbackSingleNotice(
        noticeId: noticeId,
        revertIsRead: false,
        messageKey: 'save_failed_read',
        retryAction: NoticeRetryAction.markSingleRead(noticeId),
      );
    }
  }

  /// Optimistically marks all unread notices read, rolling back every affected
  /// item if the mock save fails.
  Future<void> markAllAsRead() async {
    // Protect against double taps while a bulk save is already running.
    if (state.isMarkingAllRead) return;

    final previouslyUnreadIds = state.notices
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toSet();

    if (previouslyUnreadIds.isEmpty) return;

    final optimisticList = state.notices
        .map((n) => n.isRead ? n : n.copyWith(isRead: true))
        .toList();

    final previousExpanded = state.expandedNoticeId;

    state = state.copyWith(
      notices: optimisticList,
      isMarkingAllRead: true,
      expandedNoticeId: state.activeFilter == NoticeFilter.unread
          ? null
          : previousExpanded,
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      if (!ref.mounted) return;
      state = state.copyWith(isMarkingAllRead: false);
    } on Object {
      if (!ref.mounted) return;
      final rolledBack = state.notices.map((notice) {
        if (previouslyUnreadIds.contains(notice.id)) {
          return notice.copyWith(isRead: false);
        }
        return notice;
      }).toList();

      state = state.copyWith(
        notices: rolledBack,
        isMarkingAllRead: false,
        expandedNoticeId: previousExpanded,
        feedbackEvent: NoticeFeedbackEvent.saveFailed(
          eventId: _nextEventId++,
          messageKey: 'save_failed_read',
          retryAction: const NoticeRetryAction.markAllRead(),
        ),
      );
    }
  }

  /// Bonus feature: Swipe to toggle read/unread status with Undo snackbar.
  Future<void> toggleReadBySwipe(String noticeId) async {
    if (state.pendingNoticeIds.contains(noticeId) || state.isMarkingAllRead) {
      return;
    }

    final index = state.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final current = state.notices[index];
    final nextIsRead = !current.isRead;

    await _setReadStatusOptimistically(
      noticeId: noticeId,
      targetIsRead: nextIsRead,
      emitUndoBanner: true,
    );
  }

  Future<void> undoSwipeStatus({
    required String noticeId,
    required bool previousIsRead,
  }) async {
    await _setReadStatusOptimistically(
      noticeId: noticeId,
      targetIsRead: previousIsRead,
      emitUndoBanner: false,
    );
  }

  Future<void> retryFailedSave(NoticeRetryAction action) async {
    switch (action) {
      case RetryMarkSingleRead(:final noticeId):
        await markSingleAsRead(noticeId);
      case RetryMarkAllRead():
        await markAllAsRead();
      case RetrySetStatus(:final noticeId, :final isRead):
        await _setReadStatusOptimistically(
          noticeId: noticeId,
          targetIsRead: isRead,
          emitUndoBanner: false,
        );
    }
  }

  Future<void> resetDemoData() async {
    await ref.read(noticeRepositoryProvider).resetToInitialMockState();
    if (!ref.mounted) return;
    await loadInitialNotices();
  }

  Future<void> _setReadStatusOptimistically({
    required String noticeId,
    required bool targetIsRead,
    required bool emitUndoBanner,
  }) async {
    if (state.pendingNoticeIds.contains(noticeId) || state.isMarkingAllRead) {
      return;
    }

    final index = state.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final previousIsRead = state.notices[index].isRead;
    if (previousIsRead == targetIsRead) return;

    final optimisticList = List<Notice>.of(state.notices);
    optimisticList[index] = state.notices[index].copyWith(isRead: targetIsRead);

    state = state.copyWith(
      notices: optimisticList,
      pendingNoticeIds: <String>{...state.pendingNoticeIds, noticeId},
      feedbackEvent: emitUndoBanner
          ? NoticeFeedbackEvent.statusSwiped(
              eventId: _nextEventId++,
              messageKey: targetIsRead
                  ? 'swiped_marked_read'
                  : 'swiped_marked_unread',
              noticeId: noticeId,
              previousIsRead: previousIsRead,
            )
          : state.feedbackEvent,
    );

    try {
      await ref
          .read(noticeRepositoryProvider)
          .setReadStatus(noticeId: noticeId, isRead: targetIsRead);
      if (!ref.mounted) return;
      final remainingPending = Set<String>.of(state.pendingNoticeIds)
        ..remove(noticeId);
      state = state.copyWith(pendingNoticeIds: remainingPending);
    } on Object {
      if (!ref.mounted) return;
      _rollbackSingleNotice(
        noticeId: noticeId,
        revertIsRead: previousIsRead,
        messageKey: targetIsRead ? 'save_failed_read' : 'save_failed_status',
        retryAction: NoticeRetryAction.setStatus(
          noticeId: noticeId,
          isRead: targetIsRead,
        ),
      );
    }
  }

  void _rollbackSingleNotice({
    required String noticeId,
    required bool revertIsRead,
    required String messageKey,
    required NoticeRetryAction retryAction,
  }) {
    final remainingPending = Set<String>.of(state.pendingNoticeIds)
      ..remove(noticeId);

    final rolledBack = state.notices.map((notice) {
      if (notice.id == noticeId) {
        return notice.copyWith(isRead: revertIsRead);
      }
      return notice;
    }).toList();

    state = state.copyWith(
      notices: rolledBack,
      pendingNoticeIds: remainingPending,
      feedbackEvent: NoticeFeedbackEvent.saveFailed(
        eventId: _nextEventId++,
        messageKey: messageKey,
        retryAction: retryAction,
      ),
    );
  }
}
