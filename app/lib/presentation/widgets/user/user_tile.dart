import 'package:okidoki/domain/domain.dart';
import 'package:okidoki/presentation/presentation.dart';

class UserTile extends StatelessWidget {
  const UserTile({
    super.key,
    required this.user,
    this.onTap,
  }) : isSkeleton = false;

  UserTile.skeleton({
    super.key,
  }) : user = UserProfile.fake(key.hashCode),
       onTap = null,
       isSkeleton = true;

  final UserProfile user;
  final VoidCallback? onTap;
  final bool isSkeleton;

  @override
  Widget build(BuildContext context) {
    final avatar = UserAvatar(
      id: user.id,
      image: user.profilePicture,
      diameter: 40,
    );

    return Skeletonizer(
      enabled: isSkeleton,
      child: SizedBox(
        height: 48,
        child: InteractiveSurface(
          onTap: isSkeleton ? null : onTap,
          borderRadius: context.values.border,
          builder: (context, isHighlighted, child) => GlassSurface(
            borderRadius: context.values.border,
            blur: isHighlighted ? 8 : 0,
            opacity: isHighlighted ? 0.16 : 0,
            borderOpacity: isHighlighted ? 0.12 : 0,
            shadowOpacity: isHighlighted ? 0.08 : 0,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: child,
          ),
          child: UserIdentity(
            avatar: user.state == null || isSkeleton
                ? avatar
                : AvatarStatusBadge(state: user.state!, child: avatar),
            title: user.nickname,
          ),
        ),
      ),
    );
  }
}
