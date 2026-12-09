import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_spacing.dart';
import '../controllers/debug_switch_controller.dart';
import '../controllers/notices_controller.dart';

class DebugPanelSheet extends ConsumerWidget {
  const DebugPanelSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final semantic = context.noticeColors;
    final colorScheme = Theme.of(context).colorScheme;
    final debugConfig = ref.watch(debugSwitchControllerProvider);
    final debugNotifier = ref.read(debugSwitchControllerProvider.notifier);
    final noticesNotifier = ref.read(noticesControllerProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          spacing.lg,
          spacing.sm,
          spacing.lg,
          spacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: semantic.readBorder,
                  borderRadius: BorderRadius.circular(spacing.radiusPill),
                ),
              ),
            ),
            SizedBox(height: spacing.md),
            Row(
              children: <Widget>[
                Icon(Icons.tune_rounded, color: colorScheme.primary),
                SizedBox(width: spacing.xs),
                Expanded(
                  child: Text(
                    context.tr('debug_title'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: semantic.unreadTitle,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: spacing.xxs),
            Text(
              context.tr('debug_subtitle'),
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: semantic.subtitleText),
            ),
            SizedBox(height: spacing.md),
            SwitchListTile.adaptive(
              key: const ValueKey<String>('switch_fail_next_load'),
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colorScheme.primary,
              title: Text(
                context.tr('debug_fail_next_load'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(context.tr('debug_fail_next_load_desc')),
              value: debugConfig.failNextLoadOnce,
              onChanged: debugNotifier.setFailNextLoadOnce,
            ),
            SwitchListTile.adaptive(
              key: const ValueKey<String>('switch_fail_next_save'),
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colorScheme.primary,
              title: Text(
                context.tr('debug_fail_next_save'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(context.tr('debug_fail_next_save_desc')),
              value: debugConfig.failNextSaveOnce,
              onChanged: debugNotifier.setFailNextSaveOnce,
            ),
            SwitchListTile.adaptive(
              key: const ValueKey<String>('switch_simulate_empty'),
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colorScheme.primary,
              title: Text(
                context.tr('debug_simulate_empty'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(context.tr('debug_simulate_empty_desc')),
              value: debugConfig.simulateEmptyResponse,
              onChanged: debugNotifier.setSimulateEmptyResponse,
            ),
            SizedBox(height: spacing.sm),
            Wrap(
              spacing: spacing.sm,
              runSpacing: spacing.xs,
              children: <Widget>[
                OutlinedButton.icon(
                  key: const ValueKey<String>('debug_reload_now_button'),
                  onPressed: () {
                    Navigator.of(context).pop();
                    noticesNotifier.loadInitialNotices();
                  },
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: Text(context.tr('debug_reload_now')),
                ),
                TextButton.icon(
                  key: const ValueKey<String>('debug_reset_state_button'),
                  onPressed: () {
                    Navigator.of(context).pop();
                    noticesNotifier.resetDemoData();
                  },
                  icon: const Icon(Icons.restart_alt_rounded, size: 18),
                  label: Text(context.tr('debug_reset_read')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
