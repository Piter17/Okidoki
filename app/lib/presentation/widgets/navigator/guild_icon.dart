import 'package:flutter_svg/flutter_svg.dart';
import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/utils/utils.dart';

class GuildIcon extends StatelessWidget {
  const GuildIcon({
    super.key,
    required this.guildProfile,
    required this.isSelected,
    this.onTap,
    this.onSecondaryTap,
    this.onMiddleClick,
  }) : isSkeleton = false;

  const GuildIcon.skeleton({super.key})
    : guildProfile = null,
      isSelected = false,
      isSkeleton = true,
      onTap = null,
      onSecondaryTap = null,
      onMiddleClick = null;

  final Guild? guildProfile;
  final bool isSelected;
  final bool isSkeleton;
  final VoidCallback? onTap;
  final VoidCallback? onSecondaryTap;
  final VoidCallback? onMiddleClick;

  @override
  Widget build(BuildContext context) {
    final guild = guildProfile;
    final name = guild?.name ?? TextGen.guildName();
    final fallbackLabel = name.trim().isEmpty
        ? '?'
        : name.trim()[0].toUpperCase();

    return Skeletonizer(
      enabled: isSkeleton,
      child: NavigatorBaseItem(
        isSelected: isSelected,
        onTap: isSkeleton ? null : onTap,
        onSecondaryTap: isSkeleton ? null : onSecondaryTap,
        onMiddleClick: isSkeleton ? null : onMiddleClick,
        tooltip: guild?.name,
        child: CircleImage(
          diameter: 40,
          image: guild?.image == null ? null : NetworkImage(guild!.image!),
          backgroundColor: context.palette.tone,
          fallback: Center(
            child: Text(
              fallbackLabel,
              style: context.fonts.subtitle2Stronger,
            ),
          ),
        ),
      ),
    );
  }
}

class SelectedGuildIndicator extends StatelessWidget {
  const SelectedGuildIndicator({
    super.key,
    required this.child,
    required this.isSelected,
  });

  final Widget child;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      spacing: context.values.spacingS,
      children: [
        SizedBox(
          width: 4,
          height: 40,
          child: Align(
            child: AnimatedContainer(
              duration: context.values.fadeInDuration,
              width: 4,
              height: isSelected ? 24 : 0,
              decoration: BoxDecoration(
                color: context.palette.onSurface,
                borderRadius: const BorderRadius.horizontal(
                  right: Radius.circular(4),
                ),
              ),
            ),
          ),
        ),
        child,
        const SizedBox(width: 4),
      ],
    );
  }
}

class DMIcon extends StatelessWidget {
  const DMIcon({
    super.key,
    this.unreadItems,
    this.isSelected = false,
    this.onTap,
  });

  final int? unreadItems;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return NavigatorBaseItem(
      isSelected: isSelected,
      onTap: onTap,
      tooltip: context.s.friends_title,
      badgeText: unreadItems != null && unreadItems! > 0
          ? unreadItems.toString()
          : null,
      child: CircleImage(
        diameter: 40,
        backgroundColor: context.palette.tone,
        fallback: SvgPicture.asset(Assets.images.logo),
      ),
    );
  }
}

class AddGuildIcon extends StatelessWidget {
  const AddGuildIcon({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => NavigatorBaseItem(
    onTap: onTap,
    child: CircleImage(
      diameter: 40,
      backgroundColor: context.palette.hover,
      fallback: DecoratedBox(
        decoration: BoxDecoration(
          color: context.palette.border,
          shape: BoxShape.circle,
        ),
        child: const Center(child: Icon(Icons.add)),
      ),
    ),
  );
}

class NavigatorBaseItem extends StatelessWidget {
  const NavigatorBaseItem({
    super.key,
    required this.child,
    this.onTap,
    this.onSecondaryTap,
    this.onMiddleClick,
    this.size = 40,
    this.badgeText,
    this.tooltip,
    this.isSelected = false,
  });

  final void Function()? onTap;
  final void Function()? onSecondaryTap;
  final void Function()? onMiddleClick;
  final double size;
  final String? badgeText;
  final String? tooltip;
  final bool isSelected;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SelectedGuildIndicator(
      isSelected: isSelected,
      child: InteractiveSurface(
        onTap: onTap,
        onSecondaryTap: onSecondaryTap,
        onMiddleClick: onMiddleClick,
        tooltip: tooltip,
        borderRadius: BorderRadius.circular(size),
        builder: (context, isHighlighted, child) => AnimatedScale(
          duration: context.values.fadeInDuration,
          scale: isHighlighted ? 1.04 : 1,
          child: child,
        ),
        child: SizedBox.square(
          dimension: size,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(child: child),
              if (badgeText case final badgeText?)
                Positioned(
                  right: -4,
                  bottom: -4,
                  child: _NavigatorBadge(
                    label: badgeText,
                    maximumWidth: size * 0.75,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavigatorBadge extends StatelessWidget {
  const _NavigatorBadge({
    required this.label,
    required this.maximumWidth,
  });

  final String label;
  final double maximumWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 18, maxWidth: maximumWidth),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: context.appColors.primary.base,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: context.palette.background,
          width: 2,
        ),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: context.fonts.caption1Stronger.withColor(
          context.appColors.primary.onBase,
        ),
      ),
    );
  }
}
