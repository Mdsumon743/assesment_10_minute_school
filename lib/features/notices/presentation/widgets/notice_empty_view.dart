import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_spacing.dart';
import '../../domain/entities/notice.dart';

class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({
    super.key,
    required this.activeFilter,
    required this.hasAnyNoticesAtAll,
  });

  final NoticeFilter activeFilter;
  final bool hasAnyNoticesAtAll;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semantic = context.noticeColors;
    final colorScheme = Theme.of(context).colorScheme;

    final isUnreadCaughtUp =
        hasAnyNoticesAtAll && activeFilter == NoticeFilter.unread;
    final isCategoryEmpty =
        hasAnyNoticesAtAll && activeFilter.matchingCategory != null;

    final String title = isUnreadCaughtUp
        ? context.tr('empty_unread_title')
        : isCategoryEmpty
        ? context.tr('empty_category_title')
        : context.tr('empty_title');

    final String subtitle = isUnreadCaughtUp
        ? context.tr('empty_unread_subtitle')
        : isCategoryEmpty
        ? context.tr('empty_category_subtitle')
        : context.tr('empty_subtitle');

    final IconData icon = isUnreadCaughtUp
        ? Icons.task_alt_rounded
        : Icons.campaign_rounded;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xl),
                child: Column(
                  key: const ValueKey<String>('notice_empty_view'),
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: semantic.unreadIconBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 38, color: colorScheme.primary),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: semantic.unreadTitle,
                      ),
                    ),
                    SizedBox(height: spacing.xs),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: semantic.subtitleText,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
