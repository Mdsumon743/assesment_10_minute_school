import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    @Default(true) bool isLoading,
    @Default(false) bool hasError,
    @Default(<Notice>[]) List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    String? expandedId,
    @Default(<String>{}) Set<String> savingIds,
    @Default(false) bool isMarkingAll,
  }) = _NoticesState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  bool get canMarkAllRead =>
      unreadCount > 0 && !isMarkingAll && !isLoading && !hasError;

  List<Notice> get visibleNotices {
    return switch (activeFilter) {
      NoticeFilter.all => notices,
      // Keep an expanded item visible in Unread tab until collapsed.
      NoticeFilter.unread =>
        notices.where((n) => !n.isRead || n.id == expandedId).toList(),
      NoticeFilter.exams || NoticeFilter.classes || NoticeFilter.general =>
        notices
            .where((n) => n.category == activeFilter.matchingCategory)
            .toList(),
    };
  }
}

@riverpod
class NoticesController extends _$NoticesController {
  @override
  NoticesState build() {
    Future<void>.microtask(loadNotices);
    return const NoticesState(isLoading: true);
  }

  /// Loads notices from repository. Shows 5s skeleton when [showSkeleton] is true.
  Future<void> loadNotices({bool showSkeleton = true}) async {
    if (showSkeleton) {
      state = state.copyWith(
        isLoading: true,
        hasError: false,
        expandedId: null,
      );
    }

    try {
      final list = await ref.read(noticeRepositoryProvider).getNotices();
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, hasError: false, notices: list);
    } on Object {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        hasError: true,
        notices: const <Notice>[],
      );
    }
  }

  void selectFilter(NoticeFilter filter) {
    state = state.copyWith(activeFilter: filter, expandedId: null);
  }

  /// Expands or collapses a card in place.
  /// If unread, marks it read immediately and returns `false` if save failed & rolled back.
  Future<bool> onCardTapped(String id) async {
    if (state.expandedId == id) {
      state = state.copyWith(expandedId: null);
      return true;
    }

    state = state.copyWith(expandedId: id);

    final item = state.notices.where((n) => n.id == id).firstOrNull;
    if (item == null || item.isRead) return true;

    return setReadStatus(id, isRead: true);
  }

  /// Optimistically updates one notice's read flag with double-tap guard and rollback.
  Future<bool> setReadStatus(String id, {required bool isRead}) async {
    if (state.savingIds.contains(id) || state.isMarkingAll) return true;

    final index = state.notices.indexWhere((n) => n.id == id);
    if (index == -1) return true;

    final previous = state.notices[index].isRead;
    if (previous == isRead) return true;

    // 1. Optimistic UI update
    final updated = List<Notice>.of(state.notices);
    updated[index] = updated[index].copyWith(isRead: isRead);
    state = state.copyWith(
      notices: updated,
      savingIds: <String>{...state.savingIds, id},
    );

    // 2. Save to Mock API, or roll back on error
    try {
      await ref
          .read(noticeRepositoryProvider)
          .setReadStatus(id, isRead: isRead);
      if (ref.mounted) {
        state = state.copyWith(
          savingIds: Set<String>.of(state.savingIds)..remove(id),
        );
      }
      return true;
    } on Object {
      if (ref.mounted) {
        final rolledBack = state.notices
            .map((n) => n.id == id ? n.copyWith(isRead: previous) : n)
            .toList();
        state = state.copyWith(
          notices: rolledBack,
          savingIds: Set<String>.of(state.savingIds)..remove(id),
        );
      }
      return false;
    }
  }

  /// Optimistically marks all unread notices as read, with rollback on failure.
  Future<bool> markAllAsRead() async {
    if (state.isMarkingAll) return true;

    final unreadIds = state.notices
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toSet();
    if (unreadIds.isEmpty) return true;

    final prevExpanded = state.expandedId;
    state = state.copyWith(
      isMarkingAll: true,
      expandedId: state.activeFilter == NoticeFilter.unread
          ? null
          : prevExpanded,
      notices: state.notices.map((n) => n.copyWith(isRead: true)).toList(),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      if (ref.mounted) state = state.copyWith(isMarkingAll: false);
      return true;
    } on Object {
      if (ref.mounted) {
        final rolledBack = state.notices
            .map(
              (n) => unreadIds.contains(n.id) ? n.copyWith(isRead: false) : n,
            )
            .toList();
        state = state.copyWith(
          isMarkingAll: false,
          expandedId: prevExpanded,
          notices: rolledBack,
        );
      }
      return false;
    }
  }

  Future<void> resetDemoData() async {
    await ref.read(noticeRepositoryProvider).resetDemoData();
    if (ref.mounted) await loadNotices();
  }
}
