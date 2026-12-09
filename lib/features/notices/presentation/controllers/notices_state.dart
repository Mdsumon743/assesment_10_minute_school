import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_failure.dart';

part 'notices_state.freezed.dart';

@freezed
sealed class NoticeRetryAction with _$NoticeRetryAction {
  const factory NoticeRetryAction.markSingleRead(String noticeId) =
      RetryMarkSingleRead;
  const factory NoticeRetryAction.markAllRead() = RetryMarkAllRead;
  const factory NoticeRetryAction.setStatus({
    required String noticeId,
    required bool isRead,
  }) = RetrySetStatus;
}

@freezed
sealed class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent.saveFailed({
    required int eventId,
    required String messageKey,
    required NoticeRetryAction retryAction,
  }) = SaveFailedFeedbackEvent;

  const factory NoticeFeedbackEvent.statusSwiped({
    required int eventId,
    required String messageKey,
    required String noticeId,
    required bool previousIsRead,
  }) = StatusSwipedFeedbackEvent;
}

@freezed
abstract class NoticesBoardState with _$NoticesBoardState {
  const NoticesBoardState._();

  const factory NoticesBoardState({
    @Default(true) bool isInitialLoading,
    @Default(false) bool isRefreshing,
    @Default(<Notice>[]) List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> pendingNoticeIds,
    @Default(false) bool isMarkingAllRead,
    NoticeFailure? loadError,
    NoticeFeedbackEvent? feedbackEvent,
  }) = _NoticesBoardState;

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  bool get canMarkAllRead =>
      unreadCount > 0 &&
      !isMarkingAllRead &&
      !isInitialLoading &&
      loadError == null;

  List<Notice> get filteredNotices {
    return switch (activeFilter) {
      NoticeFilter.all => notices,
      // Keep an expanded card visible in the Unread view until collapsed so the
      // student can finish reading the text they just opened.
      NoticeFilter.unread =>
        notices
            .where((n) => !n.isRead || n.id == expandedNoticeId)
            .toList(),
      NoticeFilter.exams || NoticeFilter.classes || NoticeFilter.general =>
        notices
            .where((n) => n.category == activeFilter.matchingCategory)
            .toList(),
    };
  }
}
