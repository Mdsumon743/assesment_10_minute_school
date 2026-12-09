import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_spacing.dart';

class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semantic = context.noticeColors;
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.xl),
        child: Column(
          key: const ValueKey<String>('notice_error_view'),
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: semantic.errorTint,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 40,
                color: colorScheme.error,
              ),
            ),
            SizedBox(height: spacing.lg),
            Text(
              context.tr('error_title'),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: semantic.unreadTitle,
              ),
            ),
            SizedBox(height: spacing.xs),
            Text(
              context.tr('error_subtitle'),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: semantic.subtitleText, height: 1.45),
            ),
            SizedBox(height: spacing.lg),
            FilledButton(
              key: const ValueKey<String>('error_retry_button'),
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.primary,
                foregroundColor: colorScheme.onPrimary,
                shape: const StadiumBorder(),
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.xl,
                  vertical: spacing.sm,
                ),
              ),
              child: Text(
                context.tr('retry'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
