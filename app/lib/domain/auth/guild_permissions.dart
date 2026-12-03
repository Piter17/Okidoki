enum GuildPermissions(final int value) {
  none(0),
  readContent(1 << 0),
  sendMessages(1 << 1),
  sendAttachments(1 << 2),
  createChannels(1 << 3),
  removeChannels(1 << 4),
  kickUser(1 << 5),
  banUser(1 << 6),
  pingEveryone(1 << 7),
  createInvitation(1 << 8),
  administrator(1 << 9),
  manageProfile(1 << 10),
}
