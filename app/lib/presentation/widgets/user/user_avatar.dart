import 'package:api_bindings/api_bindings.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:snowflake_id/id.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.image,
    required this.id,
    this.diameter = 40,
  });

  final SnowflakeId id;
  final String? image;
  final double diameter;

  static const _avatarColors = [
    Color(0xffdf4375),
    Color(0xffdf6f43),
    Color(0xffdfcc43),
    Color(0xff94df43),
    Color(0xff43df4f),
    Color(0xff43dfad),
    Color(0xff43b3df),
    Color(0xff4356df),
    Color(0xff8e43df),
    Color(0xffdf43d3),
  ];

  @override
  Widget build(BuildContext context) {
    final fallbackColor = _avatarColors[id % _avatarColors.length];
    final fallback = ColoredBox(
      color: fallbackColor,
      child: SvgPicture.asset(Assets.images.logo3),
    );

    return CircleImage(
      diameter: diameter,
      image: image == null ? null : NetworkImage(image!),
      fallback: fallback,
      foreground: DecoratedBox(
        decoration: BoxDecoration(
          color: image == null
              ? context.appColors.transparent
              : context.appColors.black.withValues(alpha: 0.18),
        ),
      ),
    );
  }
}

class AvatarStatusBadge extends StatelessWidget {
  const AvatarStatusBadge({
    super.key,
    required this.child,
    required this.state,
    this.diameter = 12,
  });

  final Widget child;
  final UserOnlineState state;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      UserOnlineState.offline => context.palette.disabled,
      UserOnlineState.dnd => context.appColors.danger.base,
      UserOnlineState.away => context.appColors.warning.base,
      UserOnlineState.online => context.appColors.success.base,
    };

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          right: -1,
          bottom: -1,
          child: Container(
            width: diameter,
            height: diameter,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: context.palette.background,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
