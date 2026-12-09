import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/time_formatter.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isBusy,
    required this.onTap,
    required this.onSwipe,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isBusy;
  final VoidCallback onTap;
  final Future<void> Function() onSwipe;

  IconData _iconFor(NoticeCategory category) => switch (category) {
    NoticeCategory.exams => Icons.campaign_rounded,
    NoticeCategory.classes => Icons.videocam_rounded,
    NoticeCategory.general => Icons.description_rounded,
  };

  Future<void> _openLink(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null &&
        await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      return;
    }
    await Clipboard.setData(ClipboardData(text: url));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr(
            'attachment_copied',
            namedArgs: <String, String>{'url': url},
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final lang = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final timeLabel = TimeFormatter.formatPublishedTime(
      notice.publishedAt,
      lang,
    );
    final categoryLabel = context.tr(notice.category.translationKey);

    return Dismissible(
      key: ValueKey<String>('swipe_${notice.id}'),
      direction: isBusy ? DismissDirection.none : DismissDirection.horizontal,
      confirmDismiss: (_) async {
        await onSwipe();
        return false; // Keep card in list while toggling status
      },
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        decoration: BoxDecoration(
          color: scheme.primaryContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        child: Icon(
          isUnread
              ? Icons.mark_email_read_rounded
              : Icons.mark_email_unread_rounded,
          color: scheme.primary,
        ),
      ),
      child: Opacity(
        // Read notices gently fade back; unread items stand out clearly.
        opacity: isUnread || isExpanded ? 1.0 : 0.68,
        child: Material(
          key: ValueKey<String>('notice_card_${notice.id}'),
          color: scheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            side: BorderSide(
              color: isUnread
                  ? scheme.primary.withValues(alpha: 0.45)
                  : scheme.outline,
              width: isUnread ? 1.3 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              // Non-colour unread cue: left accent bar + bold title + "New" pill.
              decoration: BoxDecoration(
                border: isUnread
                    ? Border(left: BorderSide(color: scheme.primary, width: 4))
                    : null,
              ),
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: isUnread
                              ? scheme.primaryContainer
                              : scheme.outline.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusSm,
                          ),
                        ),
                        child: Icon(
                          _iconFor(notice.category),
                          size: 21,
                          color: isUnread
                              ? scheme.primary
                              : scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              notice.localizedTitle(lang),
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontWeight: isUnread
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              '$timeLabel · $categoryLabel',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      if (isUnread)
                        Container(
                          key: ValueKey<String>('new_badge_${notice.id}'),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            context.tr('new_badge'),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: scheme.primary,
                            ),
                          ),
                        ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? Padding(
                            key: ValueKey<String>('expanded_body_${notice.id}'),
                            padding: const EdgeInsets.only(top: AppSpacing.sm),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Divider(color: scheme.outline),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  notice.localizedBody(lang),
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(height: 1.5),
                                ),
                                if (notice.hasAttachment) ...<Widget>[
                                  const SizedBox(height: AppSpacing.sm),
                                  ActionChip(
                                    avatar: Icon(
                                      Icons.attach_file_rounded,
                                      size: 16,
                                      color: scheme.primary,
                                    ),
                                    label: Text(context.tr('attachment_open')),
                                    onPressed: () => _openLink(
                                      context,
                                      notice.attachmentUrl!,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
