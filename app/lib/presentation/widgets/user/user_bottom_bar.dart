import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/utils/skeleton_text_generator.dart';

class UserBottomBar extends StatefulWidget {
  const UserBottomBar({
    super.key,
    required this.user,
    this.isSkeleton = false,
    this.onProfileTap,
  });

  const UserBottomBar.skeleton({super.key})
    : user = null,
      isSkeleton = true,
      onProfileTap = null;

  final UserProfile? user;
  final bool isSkeleton;
  final VoidCallback? onProfileTap;

  @override
  State<UserBottomBar> createState() => _UserBottomBarState();
}

class _UserBottomBarState extends State<UserBottomBar> {
  late final String _usernamePlaceholder;
  late final String _accountPlaceholder;

  @override
  void initState() {
    super.initState();
    _usernamePlaceholder = TextGen.nick();
    _accountPlaceholder = TextGen.nick();
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    final isSkeleton = widget.isSkeleton;
    final title =
        user?.nickname ??
        (isSkeleton ? _usernamePlaceholder : context.s.user_status_placeholder);
    final subtitle =
        user?.userName ??
        (isSkeleton ? _accountPlaceholder : context.s.user_status_placeholder);
    final avatar = UserAvatar(
      id: user?.id ?? SnowflakeId.zero,
      image: user?.profilePicture,
      diameter: 40,
    );

    return Skeletonizer(
      enabled: isSkeleton,
      child: InteractiveSurface(
        onTap: isSkeleton ? null : widget.onProfileTap,
        borderRadius: context.values.border,
        builder: (context, isHighlighted, child) {
          final glass = context.glassTheme;
          return GlassSurface(
            borderRadius: context.values.border,
            opacity: glass.opacity * (isHighlighted ? 1 : 0.45),
            borderOpacity: glass.borderOpacity * (isHighlighted ? 1 : 0.35),
            shadowOpacity: isHighlighted ? 0.18 : 0.08,
            padding: context.values.containerPadding,
            child: child,
          );
        },
        child: Row(
          spacing: context.values.spacingS,
          children: [
            Expanded(
              child: UserIdentity(
                avatar: user?.state == null || isSkeleton
                    ? avatar
                    : AvatarStatusBadge(
                        state: user!.state!,
                        child: avatar,
                      ),
                title: title,
                subtitle: subtitle,
              ),
            ),
            Skeleton.keep(
              child: IconButton(
                tooltip: context.s.settings_user,
                icon: const Icon(Icons.settings),
                onPressed: () => SettingsPage.open(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
