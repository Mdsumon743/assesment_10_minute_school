import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_spacing.dart';
import '../../domain/entities/notice.dart';

/// 1. Loading State: Simple pulsing skeleton cards shown during the 5s Mock API delay.
class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key});

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, _) {
        final placeholderColor = scheme.outline.withValues(
          alpha: 0.45 + (_pulse.value * 0.4),
        );

        return ListView.separated(
          key: const ValueKey<String>('notice_skeleton_list'),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (_, index) => Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(color: scheme.outline),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: placeholderColor,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        height: 14,
                        width: index.isEven ? 190 : 150,
                        decoration: BoxDecoration(
                          color: placeholderColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Container(
                        height: 11,
                        width: 100,
                        decoration: BoxDecoration(
                          color: placeholderColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// 2. Empty State: Shows "No notices yet" or Unread filter's "You're all caught up".
class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({
    super.key,
    required this.activeFilter,
    required this.hasAnyNotices,
  });

  final NoticeFilter activeFilter;
  final bool hasAnyNotices;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isCaughtUp = hasAnyNotices && activeFilter == NoticeFilter.unread;
    final isCategoryEmpty =
        hasAnyNotices && activeFilter.matchingCategory != null;

    final titleKey = isCaughtUp
        ? 'empty_unread_title'
        : isCategoryEmpty
        ? 'empty_category_title'
        : 'empty_title';

    final subtitleKey = isCaughtUp
        ? 'empty_unread_subtitle'
        : isCategoryEmpty
        ? 'empty_category_subtitle'
        : 'empty_subtitle';

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: <Widget>[
        const SizedBox(height: 110),
        Center(
          child: Padding(
            key: const ValueKey<String>('notice_empty_view'),
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                CircleAvatar(
                  radius: 38,
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(
                    isCaughtUp
                        ? Icons.task_alt_rounded
                        : Icons.campaign_rounded,
                    size: 36,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  context.tr(titleKey),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  context.tr(subtitleKey),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// 3. Error State: Friendly message with a Retry action button.
class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        key: const ValueKey<String>('notice_error_view'),
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            CircleAvatar(
              radius: 38,
              backgroundColor: scheme.error.withValues(alpha: 0.14),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 38,
                color: scheme.error,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              context.tr('error_title'),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              context.tr('error_subtitle'),
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              key: const ValueKey<String>('error_retry_button'),
              onPressed: onRetry,
              style: FilledButton.styleFrom(shape: const StadiumBorder()),
              child: Text(context.tr('retry')),
            ),
          ],
        ),
      ),
    );
  }
}
