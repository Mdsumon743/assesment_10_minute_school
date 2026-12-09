import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/app_spacing.dart';

/// Animated skeleton placeholder list displayed during the 5-second Mock API fetch.
class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final semantic = context.noticeColors;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final barColor = Color.lerp(
          semantic.skeletonBase,
          semantic.skeletonHighlight,
          _controller.value,
        )!;

        return ListView.separated(
          key: const ValueKey<String>('notice_skeleton_list'),
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.only(top: spacing.xs, bottom: spacing.xl),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(spacing.md),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(spacing.radiusMd),
                border: Border.all(color: semantic.readBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(spacing.radiusSm),
                    ),
                  ),
                  SizedBox(width: spacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        FractionallySizedBox(
                          widthFactor: index.isEven ? 0.78 : 0.65,
                          child: Container(
                            height: 14,
                            decoration: BoxDecoration(
                              color: barColor,
                              borderRadius: BorderRadius.circular(
                                spacing.radiusPill,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: spacing.xs + 2),
                        FractionallySizedBox(
                          widthFactor: 0.46,
                          child: Container(
                            height: 11,
                            decoration: BoxDecoration(
                              color: barColor,
                              borderRadius: BorderRadius.circular(
                                spacing.radiusPill,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
