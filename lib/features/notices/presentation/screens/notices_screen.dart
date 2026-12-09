import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_spacing.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../controllers/debug_switch_controller.dart';
import '../controllers/notices_controller.dart';
import '../controllers/notices_state.dart';
import '../widgets/debug_panel_sheet.dart';
import '../widgets/filter_chips_bar.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_empty_view.dart';
import '../widgets/notice_error_view.dart';
import '../widgets/notice_skeleton_list.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  void _openDebugSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false,
      builder: (_) => const DebugPanelSheet(),
    );
  }

  void _showFeedbackSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedbackEvent event,
  ) {
    final semantic = context.noticeColors;
    final colorScheme = Theme.of(context).colorScheme;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    switch (event) {
      case SaveFailedFeedbackEvent(:final messageKey, :final retryAction):
        messenger.showSnackBar(
          SnackBar(
            key: const ValueKey<String>('rollback_snackbar'),
            backgroundColor: semantic.snackbarBg,
            duration: const Duration(seconds: 5),
            content: Text(
              context.tr(messageKey),
              style: TextStyle(
                color: semantic.snackbarFg,
                fontWeight: FontWeight.w500,
              ),
            ),
            action: SnackBarAction(
              label: context.tr('retry_upper'),
              textColor: colorScheme.primary,
              onPressed: () {
                ref
                    .read(noticesControllerProvider.notifier)
                    .retryFailedSave(retryAction);
              },
            ),
          ),
        );
      case StatusSwipedFeedbackEvent(
        :final messageKey,
        :final noticeId,
        :final previousIsRead,
      ):
        messenger.showSnackBar(
          SnackBar(
            key: const ValueKey<String>('swipe_undo_snackbar'),
            backgroundColor: semantic.snackbarBg,
            duration: const Duration(seconds: 4),
            content: Text(
              context.tr(messageKey),
              style: TextStyle(
                color: semantic.snackbarFg,
                fontWeight: FontWeight.w500,
              ),
            ),
            action: SnackBarAction(
              label: context.tr('undo_upper'),
              textColor: colorScheme.primary,
              onPressed: () {
                ref
                    .read(noticesControllerProvider.notifier)
                    .undoSwipeStatus(
                      noticeId: noticeId,
                      previousIsRead: previousIsRead,
                    );
              },
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<NoticesBoardState>(noticesControllerProvider, (previous, next) {
      final nextEvent = next.feedbackEvent;
      final prevEventId = previous?.feedbackEvent?.eventId;
      if (nextEvent != null && nextEvent.eventId != prevEventId) {
        _showFeedbackSnackBar(context, ref, nextEvent);
      }
    });

    final boardState = ref.watch(noticesControllerProvider);
    final debugConfig = ref.watch(debugSwitchControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    final spacing = context.spacing;
    final semantic = context.noticeColors;
    final colorScheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;

    final showControlsAndFilters =
        !boardState.isInitialLoading && boardState.loadError == null;

    final armedLabels = <String>[
      if (debugConfig.failNextLoadOnce) context.tr('debug_fail_next_load'),
      if (debugConfig.failNextSaveOnce) context.tr('debug_fail_next_save'),
      if (debugConfig.simulateEmptyResponse) context.tr('debug_simulate_empty'),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: spacing.sm),
              // Top utility row: Language toggle, Theme toggle, Debug switch
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      context.tr('app_title'),
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: semantic.unreadTitle,
                            letterSpacing: -0.3,
                          ),
                    ),
                  ),
                  if (showControlsAndFilters && boardState.notices.isNotEmpty)
                    TextButton(
                      key: const ValueKey<String>('mark_all_read_button'),
                      onPressed: boardState.canMarkAllRead
                          ? controller.markAllAsRead
                          : null,
                      style: TextButton.styleFrom(
                        foregroundColor: colorScheme.primary,
                        padding: EdgeInsets.symmetric(horizontal: spacing.xs),
                      ),
                      child: Text(
                        context.tr('mark_all_read'),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  IconButton(
                    key: const ValueKey<String>('language_toggle_button'),
                    tooltip: context.tr('tooltip_language'),
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      final nextLocale = context.locale.languageCode == 'bn'
                          ? const Locale('en')
                          : const Locale('bn');
                      context.setLocale(nextLocale);
                    },
                    icon: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: spacing.xs,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: semantic.unreadIconBg,
                        borderRadius: BorderRadius.circular(spacing.radiusPill),
                      ),
                      child: Text(
                        context.tr('language_short'),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey<String>('theme_toggle_button'),
                    tooltip: context.tr('tooltip_theme'),
                    visualDensity: VisualDensity.compact,
                    onPressed: () {
                      ref
                          .read(themeModeControllerProvider.notifier)
                          .toggle(brightness);
                    },
                    icon: Icon(
                      brightness == Brightness.dark
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_outlined,
                      size: 20,
                      color: semantic.subtitleText,
                    ),
                  ),
                  IconButton(
                    key: const ValueKey<String>('debug_panel_button'),
                    tooltip: context.tr('tooltip_debug'),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _openDebugSheet(context),
                    icon: Badge(
                      isLabelVisible: debugConfig.hasArmedCondition,
                      backgroundColor: colorScheme.error,
                      child: Icon(
                        Icons.bug_report_outlined,
                        size: 20,
                        color: debugConfig.hasArmedCondition
                            ? colorScheme.error
                            : semantic.subtitleText,
                      ),
                    ),
                  ),
                ],
              ),
              if (armedLabels.isNotEmpty) ...<Widget>[
                SizedBox(height: spacing.xs),
                InkWell(
                  borderRadius: BorderRadius.circular(spacing.radiusSm),
                  onTap: () => _openDebugSheet(context),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: spacing.sm,
                      vertical: spacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: semantic.errorTint,
                      borderRadius: BorderRadius.circular(spacing.radiusSm),
                    ),
                    child: Row(
                      children: <Widget>[
                        Icon(
                          Icons.science_outlined,
                          size: 16,
                          color: colorScheme.error,
                        ),
                        SizedBox(width: spacing.xs),
                        Expanded(
                          child: Text(
                            context.tr(
                              'debug_armed_banner',
                              namedArgs: <String, String>{
                                'items': armedLabels.join(', '),
                              },
                            ),
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: colorScheme.error,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              if (showControlsAndFilters &&
                  boardState.notices.isNotEmpty) ...<Widget>[
                SizedBox(height: spacing.sm),
                FilterChipsBar(
                  activeFilter: boardState.activeFilter,
                  unreadCount: boardState.unreadCount,
                  onSelectFilter: controller.selectFilter,
                ),
              ],
              SizedBox(height: spacing.sm),
              Expanded(
                child: _buildBody(
                  context: context,
                  boardState: boardState,
                  controller: controller,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required NoticesBoardState boardState,
    required NoticesController controller,
  }) {
    final spacing = context.spacing;

    if (boardState.isInitialLoading) {
      return const NoticeSkeletonList();
    }

    if (boardState.loadError != null) {
      return NoticeErrorView(onRetry: controller.loadInitialNotices);
    }

    final visibleNotices = boardState.filteredNotices;

    return RefreshIndicator(
      color: Theme.of(context).colorScheme.primary,
      onRefresh: controller.refreshNotices,
      child: visibleNotices.isEmpty
          ? NoticeEmptyView(
              activeFilter: boardState.activeFilter,
              hasAnyNoticesAtAll: boardState.notices.isNotEmpty,
            )
          : ListView.separated(
              key: const ValueKey<String>('notices_list_view'),
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(top: spacing.xxs, bottom: spacing.xl),
              itemCount: visibleNotices.length,
              separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
              itemBuilder: (context, index) {
                final notice = visibleNotices[index];
                final isExpanded = boardState.expandedNoticeId == notice.id;
                final isSaving =
                    boardState.isMarkingAllRead ||
                    boardState.pendingNoticeIds.contains(notice.id);

                return NoticeCard(
                  notice: notice,
                  isExpanded: isExpanded,
                  isSaving: isSaving,
                  onTap: () => controller.onNoticeTapped(notice.id),
                  onSwipeToggleRead: () =>
                      controller.toggleReadBySwipe(notice.id),
                );
              },
            ),
    );
  }
}
