import 'package:okidoki/presentation/presentation.dart';

class UserIdentity extends StatelessWidget {
  const UserIdentity({
    super.key,
    required this.avatar,
    required this.title,
    this.subtitle,
    this.trailing,
    this.spacing,
  });

  final Widget avatar;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final double? spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: spacing ?? context.values.spacingS,
      children: [
        avatar,
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.fonts.bodyStrong,
              ),
              if (subtitle case final subtitle?)
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.fonts.caption1.withColor(
                    context.palette.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}
