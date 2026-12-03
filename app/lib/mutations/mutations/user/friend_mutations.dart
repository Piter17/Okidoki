import 'package:okidoki/mutations/mutations.dart';
import 'package:okidoki/utils/utils.dart';

class FriendMutations {
  static Mutation<void> getSendInviteById() => Mutation<void>();
  static MutationCallback<void> sendInviteByIdCb(SnowflakeId id) =>
      (tsx) => tsx.callApi(
        (x) => x.getFriendsApi().sendRequestById(userId: id),
        errorTitle: "Failed to send friend request to user $id",
      );

  static Mutation<void> getSendInvite() => Mutation<void>();
  static MutationCallback<void> sendInviteCb(String username) =>
      (tsx) => tsx.callApi(
        (x) => x.getFriendsApi().sendRequestByUsername(username: username),
        errorTitle: "Failed to send friend request to $username",
      );
  static Mutation<void> getAcceptInvite() => Mutation<void>();
  static MutationCallback<void> acceptInviteCb(SnowflakeId id) =>
      (tsx) => tsx.callApi(
        (x) => x.getFriendsApi().acceptRequest(senderId: id),
        errorTitle: "Failed to accept friend request from user $id",
      );

  static Mutation<void> getDeclineInvite() => Mutation<void>();
  static MutationCallback<void> declineInviteCb(SnowflakeId id) =>
      (tsx) => tsx.callApi(
        (x) => x.getFriendsApi().declineRequest(senderId: id),
        errorTitle: "Failed to decline friend request from user $id",
      );

  static Mutation<void> getRevokeFriendInvite() => Mutation<void>();
  static MutationCallback<void> revokeFriendInviteCb(SnowflakeId id) =>
      (tsx) => tsx.callApi(
        (x) => x.getFriendsApi().revokeRequest(targetId: id),
        errorTitle: "Failed to revoke friend request to user $id",
      );
}
