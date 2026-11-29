import 'package:api_bindings/api_bindings.dart';
import 'package:okidoki/core/core.dart';
import 'package:okidoki/mutations/mutations.dart';
import 'package:okidoki/utils/utils.dart';

class UserMutations {
  static Mutation getChangeName() => Mutation();
  static MutationCallback<void> changeName(String username) =>
      (tsx) => tsx.callApi(
        (x) => x.getUserApi().updateUsername(username: username),
        errorText: "",
      );

  static Mutation getChangeProfileName() => Mutation();
  static MutationCallback<void> changeProfileName(String profileName) =>
      (tsx) => tsx.callApi(
        (x) => x.getUserProfileApi().updateProfile(
          updateUserProfileRequest: UpdateUserProfileRequest(
            profileName: profileName,
          ),
        ),
        errorText: "",
      );

  static Mutation getChangeProfilePicture() => Mutation();
  static MutationCallback<UserProfileDto> changeProfilePicture(
    FileContent image,
  ) =>
      (tsx) => tsx.callApi(
        (x) => x.getUserProfileApi().updateAvatar(
          avatar: image.toDio(),
        ),
        errorText: "",
      );

  static MutationCallback<void> declineInvite(SnowflakeId id) =>
      (tsx) => tsx.callApi(
        (x) => x.getFriendsApi().declineRequest(senderId: id),
        errorText: "",
      );

  static MutationCallback<void> revokeFriendInvite(SnowflakeId id) =>
      (tsx) => tsx.callApi(
        (x) => x.getFriendsApi().revokeRequest(targetId: id),
        errorText: "",
      );
}
