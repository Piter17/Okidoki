import 'package:hooks_riverpod/experimental/mutation.dart';
import 'package:okidoki/mutations/mutations/guild/guild_mutations.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/utils/utils.dart';

class AddChannelDialog extends HookConsumerWidget {
  const AddChannelDialog({super.key, required this.guildId});

  final SnowflakeId guildId;

  static Future<void> open(BuildContext context, SnowflakeId guildId) {
    return showResponsivePopup(
      context: context,
      showDragHandle: true,
      builder: (context) => AddChannelDialog(guildId: guildId),
      dialogConstraints: BoxConstraints(maxWidth: 560),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channelNameController = useTextEditingController();
    final mutation = GuildMutations.getCreateChannel();

    return Padding(
      padding: context.values.containerPadding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DialogHeader(
            text: "Utwórz kanał",
          ),
          TextFormField(
            controller: channelNameController,
          ),
          Button(
            onPressed: mutation is MutationPending
                ? null
                : () => mutation
                      .run(
                        ref,
                        GuildMutations.createChannelCb(
                          guildId: guildId,
                          name: channelNameController.text,
                        ),
                      )
                      .then((x) {
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      }),
            buttonType: ButtonType.secondary,
            child: Text(context.s.guild_add_channel),
          ),
        ],
      ),
    );
  }
}
