import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/time_formatter.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../controllers/notices_controller.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_state_views.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  void _showRollbackSnackBar(
    BuildContext context, {
    required Future<void> Function() onRetry,
  }) {
    final scheme = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            context.tr('save_failed_read'),
            style: const TextStyle(color: Colors.white),
          ),
          action: SnackBarAction(
            label: context.tr('retry_upper'),
            textColor: scheme.primary,
            onPressed: onRetry,
          ),
        ),
      );
  }

  void _showSwipeUndoSnackBar(
    BuildContext context, {
    required bool markedRead,
    required Future<void> Function() onUndo,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final key = markedRead ? 'swiped_marked_read' : 'swiped_marked_unread';
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            context.tr(key),
            style: const TextStyle(color: Colors.white),
          ),
          action: SnackBarAction(
            label: context.tr('undo_upper'),
            textColor: scheme.primary,
            onPressed: onUndo,
          ),
        ),
      );
  }

  void _openDebugSheet(BuildContext context, WidgetRef ref) {
    final repo = ref.read(noticeRepositoryProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      context.tr('debug_title'),
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: Text(context.tr('debug_fail_next_load')),
                      value: repo.failNextLoadOnce,
                      onChanged: (v) =>
                          setSheetState(() => repo.failNextLoadOnce = v),
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: Text(context.tr('debug_fail_next_save')),
                      value: repo.failNextSaveOnce,
                      onChanged: (v) =>
                          setSheetState(() => repo.failNextSaveOnce = v),
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: Text(context.tr('debug_simulate_empty')),
                      value: repo.simulateEmpty,
                      onChanged: (v) =>
                          setSheetState(() => repo.simulateEmpty = v),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: <Widget>[
                        OutlinedButton(
                          key: const ValueKey<String>(
                            'debug_reload_now_button',
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                            controller.loadNotices();
                          },
                          child: Text(context.tr('debug_reload_now')),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            controller.resetDemoData();
                          },
                          child: Text(context.tr('debug_reset_read')),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;
    final lang = context.locale.languageCode;

    final showTopControls =
        !state.isLoading && !state.hasError && state.notices.isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: AppSpacing.sm),
              // Header row: Title + Mark all read + Language / Theme / Debug
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      context.tr('app_title'),
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  if (showTopControls)
                    TextButton(
                      key: const ValueKey<String>('mark_all_read_button'),
                      onPressed: state.canMarkAllRead
                          ? () async {
                              final ok = await controller.markAllAsRead();
                              if (!ok && context.mounted) {
                                _showRollbackSnackBar(
                                  context,
                                  onRetry: () async {
                                    await controller.markAllAsRead();
                                  },
                                );
                              }
                            }
                          : null,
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
                      final next = lang == 'bn'
                          ? const Locale('en')
                          : const Locale('bn');
                      context.setLocale(next);
                    },
                    icon: Text(
                      context.tr('language_short'),
                      style: TextStyle(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey<String>('theme_toggle_button'),
                    tooltip: context.tr('tooltip_theme'),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => ref
                        .read(themeModeControllerProvider.notifier)
                        .toggle(brightness),
                    icon: Icon(
                      brightness == Brightness.dark
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_outlined,
                      size: 20,
                    ),
                  ),
                  IconButton(
                    key: const ValueKey<String>('debug_panel_button'),
                    tooltip: context.tr('tooltip_debug'),
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _openDebugSheet(context, ref),
                    icon: const Icon(Icons.bug_report_outlined, size: 20),
                  ),
                ],
              ),
              if (showTopControls) ...<Widget>[
                const SizedBox(height: AppSpacing.xs),
                _buildFilterChips(context, state, controller, lang),
              ],
              const SizedBox(height: AppSpacing.sm),
              Expanded(child: _buildBody(context, state, controller)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips(
    BuildContext context,
    NoticesState state,
    NoticesController controller,
    String lang,
  ) {
    final scheme = Theme.of(context).colorScheme;

    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: NoticeFilter.values.map((filter) {
        final selected = state.activeFilter == filter;
        final showBadge =
            filter == NoticeFilter.unread && state.unreadCount > 0;
        final countLabel = TimeFormatter.localizeDigits(
          '${state.unreadCount}',
          lang,
        );

        return ChoiceChip(
          key: ValueKey<String>('filter_chip_${filter.name}'),
          showCheckmark: false,
          shape: const StadiumBorder(),
          selectedColor: scheme.primary,
          backgroundColor: scheme.surface,
          side: BorderSide(color: selected ? scheme.primary : scheme.outline),
          selected: selected,
          onSelected: (_) => controller.selectFilter(filter),
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                context.tr(filter.translationKey),
                style: TextStyle(
                  color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              if (showBadge) ...<Widget>[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? scheme.onPrimary
                        : scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    countLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: scheme.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBody(
    BuildContext context,
    NoticesState state,
    NoticesController controller,
  ) {
    if (state.isLoading) {
      return const NoticeSkeletonList();
    }

    if (state.hasError) {
      return NoticeErrorView(onRetry: controller.loadNotices);
    }

    final items = state.visibleNotices;

    return RefreshIndicator(
      onRefresh: () => controller.loadNotices(showSkeleton: false),
      child: items.isEmpty
          ? NoticeEmptyView(
              activeFilter: state.activeFilter,
              hasAnyNotices: state.notices.isNotEmpty,
            )
          : ListView.separated(
              key: const ValueKey<String>('notices_list_view'),
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final notice = items[index];
                final isBusy =
                    state.isMarkingAll || state.savingIds.contains(notice.id);

                return NoticeCard(
                  notice: notice,
                  isExpanded: state.expandedId == notice.id,
                  isBusy: isBusy,
                  onTap: () async {
                    final ok = await controller.onCardTapped(notice.id);
                    if (!ok && context.mounted) {
                      _showRollbackSnackBar(
                        context,
                        onRetry: () async {
                          await controller.setReadStatus(
                            notice.id,
                            isRead: true,
                          );
                        },
                      );
                    }
                  },
                  onSwipe: () async {
                    final nextRead = !notice.isRead;
                    final ok = await controller.setReadStatus(
                      notice.id,
                      isRead: nextRead,
                    );
                    if (!context.mounted) return;
                    if (ok) {
                      _showSwipeUndoSnackBar(
                        context,
                        markedRead: nextRead,
                        onUndo: () async {
                          await controller.setReadStatus(
                            notice.id,
                            isRead: !nextRead,
                          );
                        },
                      );
                    } else {
                      _showRollbackSnackBar(
                        context,
                        onRetry: () async {
                          await controller.setReadStatus(
                            notice.id,
                            isRead: nextRead,
                          );
                        },
                      );
                    }
                  },
                );
              },
            ),
    );
  }
}
