import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/time_formatter.dart';
import '../../domain/entities/notice.dart';

class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({
    super.key,
    required this.activeFilter,
    required this.unreadCount,
    required this.onSelectFilter,
  });

  final NoticeFilter activeFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelectFilter;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colorScheme = Theme.of(context).colorScheme;
    final semantic = context.noticeColors;
    final langCode = context.locale.languageCode;

    return Wrap(
      spacing: spacing.xs,
      runSpacing: spacing.xs,
      children: NoticeFilter.values.map((filter) {
        final isSelected = filter == activeFilter;
        final isUnreadFilter = filter == NoticeFilter.unread;

        return Material(
          color: Colors.transparent,
          child: InkWell(
            key: ValueKey<String>('filter_chip_${filter.name}'),
            borderRadius: BorderRadius.circular(spacing.radiusPill),
            onTap: () => onSelectFilter(filter),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: EdgeInsets.symmetric(
                horizontal: spacing.md,
                vertical: spacing.xs,
              ),
              decoration: BoxDecoration(
                color: isSelected ? colorScheme.primary : colorScheme.surface,
                borderRadius: BorderRadius.circular(spacing.radiusPill),
                border: Border.all(
                  color: isSelected ? colorScheme.primary : semantic.readBorder,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    context.tr(filter.translationKey),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: isSelected
                          ? colorScheme.onPrimary
                          : semantic.subtitleText,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                  if (isUnreadFilter && unreadCount > 0) ...<Widget>[
                    SizedBox(width: spacing.xxs + 2),
                    Container(
                      key: const ValueKey<String>('unread_count_badge'),
                      padding: EdgeInsets.symmetric(
                        horizontal: spacing.xs - 1,
                        vertical: 1.5,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? colorScheme.onPrimary
                            : colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(spacing.radiusPill),
                      ),
                      child: Text(
                        TimeFormatter.localizeDigits('$unreadCount', langCode),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: isSelected
                              ? colorScheme.primary
                              : colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
