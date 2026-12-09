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
    required this.isSaving,
    required this.onTap,
    required this.onSwipeToggleRead,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isSaving;
  final VoidCallback onTap;
  final Future<void> Function() onSwipeToggleRead;

  IconData _categoryIcon(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };
  }

  Future<void> _openAttachment(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri != null) {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (launched) return;
    }

    await Clipboard.setData(ClipboardData(text: rawUrl));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'attachment_copied',
              namedArgs: <String, String>{'url': rawUrl},
            ),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semantic = context.noticeColors;
    final colorScheme = Theme.of(context).colorScheme;
    final langCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final formattedTime = TimeFormatter.formatPublishedTime(
      notice.publishedAt,
      langCode,
    );
    final categoryLabel = context.tr(notice.category.translationKey);

    return Dismissible(
      key: ValueKey<String>('dismissible_${notice.id}'),
      direction: isSaving ? DismissDirection.none : DismissDirection.horizontal,
      confirmDismiss: (_) async {
        await onSwipeToggleRead();
        return false;
      },
      background: _SwipeActionBackground(
        alignment: Alignment.centerLeft,
        isMarkingRead: isUnread,
      ),
      secondaryBackground: _SwipeActionBackground(
        alignment: Alignment.centerRight,
        isMarkingRead: isUnread,
      ),
      child: AnimatedContainer(
        key: ValueKey<String>('notice_card_${notice.id}'),
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: isUnread ? semantic.unreadCardBg : semantic.readCardBg,
          borderRadius: BorderRadius.circular(spacing.radiusMd),
          border: Border.all(
            color: isUnread ? semantic.unreadBorder : semantic.readBorder,
            width: isUnread ? 1.3 : 1.0,
          ),
          boxShadow: isUnread
              ? <BoxShadow>[
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : const <BoxShadow>[],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(spacing.radiusMd),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Structural non-colour unread cue: solid accent bar on unread items.
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: isUnread ? 4.0 : 0.0,
                      color: colorScheme.primary,
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(spacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: isUnread
                                        ? semantic.unreadIconBg
                                        : semantic.readIconBg,
                                    borderRadius: BorderRadius.circular(
                                      spacing.radiusSm,
                                    ),
                                  ),
                                  child: Icon(
                                    _categoryIcon(notice.category),
                                    size: 22,
                                    color: isUnread
                                        ? semantic.unreadIconFg
                                        : semantic.readIconFg,
                                  ),
                                ),
                                SizedBox(width: spacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        notice.localizedTitle(langCode),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              fontWeight: isUnread
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                              color: isUnread
                                                  ? semantic.unreadTitle
                                                  : semantic.readTitle,
                                              height: 1.28,
                                            ),
                                      ),
                                      SizedBox(height: spacing.xxs),
                                      Text(
                                        '$formattedTime · $categoryLabel',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: isUnread
                                                  ? semantic.subtitleText
                                                  : semantic.readTitle,
                                              fontWeight: isUnread
                                                  ? FontWeight.w500
                                                  : FontWeight.w400,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: spacing.xs),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: <Widget>[
                                    if (isUnread)
                                      Container(
                                        key: ValueKey<String>(
                                          'new_badge_${notice.id}',
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: spacing.xs,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: semantic.unreadIconBg,
                                          borderRadius: BorderRadius.circular(
                                            spacing.radiusPill,
                                          ),
                                        ),
                                        child: Text(
                                          context.tr('new_badge'),
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall
                                              ?.copyWith(
                                                color: colorScheme.primary,
                                                fontWeight: FontWeight.w800,
                                              ),
                                        ),
                                      ),
                                    SizedBox(
                                      height: isUnread ? spacing.xxs : 0,
                                    ),
                                    AnimatedRotation(
                                      turns: isExpanded ? 0.5 : 0.0,
                                      duration: const Duration(
                                        milliseconds: 200,
                                      ),
                                      child: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        size: 20,
                                        color: semantic.subtitleText,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            AnimatedSize(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeOutCubic,
                              alignment: Alignment.topCenter,
                              child: isExpanded
                                  ? Padding(
                                      key: ValueKey<String>(
                                        'expanded_body_${notice.id}',
                                      ),
                                      padding: EdgeInsets.only(top: spacing.sm),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Divider(
                                            height: 1,
                                            color: semantic.readBorder,
                                          ),
                                          SizedBox(height: spacing.sm),
                                          Text(
                                            notice.localizedBody(langCode),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  color: semantic.bodyText,
                                                  height: 1.5,
                                                ),
                                          ),
                                          if (notice.hasAttachment) ...<Widget>[
                                            SizedBox(height: spacing.sm),
                                            ActionChip(
                                              key: ValueKey<String>(
                                                'attachment_chip_${notice.id}',
                                              ),
                                              avatar: Icon(
                                                Icons.attach_file_rounded,
                                                size: 16,
                                                color: colorScheme.primary,
                                              ),
                                              label: Text(
                                                context.tr('attachment_open'),
                                                style: TextStyle(
                                                  color: colorScheme.primary,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              backgroundColor:
                                                  semantic.unreadIconBg,
                                              side: BorderSide(
                                                color: semantic.unreadBorder,
                                              ),
                                              shape: const StadiumBorder(),
                                              onPressed: () => _openAttachment(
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
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.alignment,
    required this.isMarkingRead,
  });

  final Alignment alignment;
  final bool isMarkingRead;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colorScheme = Theme.of(context).colorScheme;
    final semantic = context.noticeColors;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.lg),
      decoration: BoxDecoration(
        color: semantic.unreadIconBg,
        borderRadius: BorderRadius.circular(spacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            isMarkingRead
                ? Icons.mark_email_read_rounded
                : Icons.mark_email_unread_rounded,
            color: colorScheme.primary,
            size: 20,
          ),
          SizedBox(width: spacing.xs),
          Text(
            context.tr(
              isMarkingRead ? 'swipe_action_read' : 'swipe_action_unread',
            ),
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
