import 'dart:async';

import 'package:api_bindings/api_bindings.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/experimental/mutation.dart';
import 'package:okidoki/core/core.dart';
import 'package:okidoki/domain/chat/chat_message.dart' as domain;
import 'package:okidoki/mutations/mutations/chat/chat_mutations.dart';
import 'package:okidoki/presentation/presentation.dart';
import 'package:okidoki/providers/providers.dart';
import 'package:snowflake_id/id.dart';

// import 'package:super_clipboard/super_clipboard.dart';

class const MessageTextField({
  super.key,
  required final String hintText,
  final SnowflakeId? guildId,
  required final SnowflakeId channelId,
  required final ValueNotifier<domain.ChatMessage?> editingMessage,
  required final ChatNavigationState navigation,
}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<MessageTextField> createState() => MessageEntryState();
}

class MessageEntryState extends ConsumerState<MessageTextField> {
  late TextEditingController _inputController;

  @override
  void initState() {
    super.initState();
    // final events = ClipboardEvents.instance;
    // events?.registerPasteEventListener((asdf) {
    //   debugPrint(asdf.toString());
    // });
    _inputController = TextEditingController(
      text: widget.navigation.draft(widget.channelId).value,
    )..addListener(onMessageChanged);
    widget.navigation.draft(widget.channelId).addListener(_onDraftChanged);
    widget.editingMessage.addListener(_onEditingMessageChanged);
    _onEditingMessageChanged();
  }

  @override
  void didUpdateWidget(covariant MessageTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final changedChannel =
        oldWidget.channelId != widget.channelId ||
        oldWidget.navigation != widget.navigation;
    if (changedChannel) {
      oldWidget.navigation
          .draft(oldWidget.channelId)
          .removeListener(
            _onDraftChanged,
          );
      widget.navigation.draft(widget.channelId).addListener(_onDraftChanged);
    }
    if (changedChannel || oldWidget.editingMessage != widget.editingMessage) {
      oldWidget.editingMessage.removeListener(_onEditingMessageChanged);
      if (changedChannel) {
        oldWidget.editingMessage.value = null;
        _activeEditingMessage = null;
      }
      widget.editingMessage.addListener(_onEditingMessageChanged);
      _onEditingMessageChanged();
    }
    if (changedChannel && widget.editingMessage.value == null) {
      _setInputText(widget.navigation.draft(widget.channelId).value);
    }
  }

  bool _settingInputText = false;

  void onMessageChanged() {
    if (!_settingInputText && widget.editingMessage.value == null) {
      widget.navigation.draft(widget.channelId).value = _inputController.text;
      ref.read(chatProvider(widget.channelId).notifier).sendTyping();
    }
  }

  void _onDraftChanged() {
    final draft = widget.navigation.draft(widget.channelId).value;
    if (widget.editingMessage.value == null && _inputController.text != draft) {
      _setInputText(draft);
    }
  }

  domain.ChatMessage? _activeEditingMessage;

  void _onEditingMessageChanged() {
    final next = widget.editingMessage.value;
    if (next?.id == _activeEditingMessage?.id) return;

    _activeEditingMessage = next;

    if (next != null) {
      _setInputText(next.content);
      _focusNode.requestFocus();
    } else {
      _setInputText(widget.navigation.draft(widget.channelId).value);
    }
  }

  void _setInputText(String text) {
    _settingInputText = true;
    _inputController.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _settingInputText = false;
  }

  void _cancelEditing() {
    if (widget.editingMessage.value != null) {
      widget.editingMessage.value = null;
    }
  }

  // FutureOr<void> _attachFile(DataReaderFile file) {
  //   debugPrint(file.fileName);
  //   return null;
  // }

  FutureOr<void> _attachFile(dynamic file) {
    debugPrint(file.fileName);
    return null;
  }

  @override
  void dispose() {
    widget.editingMessage.removeListener(_onEditingMessageChanged);
    widget.navigation.draft(widget.channelId).removeListener(_onDraftChanged);
    _inputController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  final _textFieldKey = GlobalKey();
  final _focusNode = FocusNode();
  Mutation<ChatMessageDto> get _sendMutation =>
      widget.navigation.sendMutation(widget.channelId);
  Mutation<ChatMessageDto> get _editMutation =>
      widget.navigation.editMutation(widget.channelId);

  @override
  Widget build(BuildContext context) {
    final chat = ref.watch(chatProvider(widget.channelId));
    final editingMessage = widget.editingMessage.value;
    final isSubmitting =
        ref.watch(_sendMutation) is MutationPending ||
        ref.watch(_editMutation) is MutationPending;

    final typingText = chat.usersTyping.isEmpty
        ? null
        : "${chat.usersTyping.keys.join(', ')} are typing...";

    var textField = Actions(
      actions: {
        PasteTextIntent: PasteSpecialAction(
          inputController: _inputController,
          attachFile: _attachFile,
        ),
        InsertNewlineIntent: InsertNewLineAction(_inputController),
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (intent) => _submit(),
        ),
      },
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.escape): _cancelEditing,
        },
        child: TextField(
          key: _textFieldKey,
          controller: _inputController,
          contentInsertionConfiguration: ContentInsertionConfiguration(
            onContentInserted: (a) {
              debugPrint(a.toString());
            },
          ),
          focusNode: _focusNode,
          textAlignVertical: TextAlignVertical.center,
          decoration: InputDecoration(
            fillColor: context.appColors.transparent,
            hintText: editingMessage == null
                ? widget.hintText
                : context.s.generic_edit,
            prefixIcon: Icon(
              editingMessage == null ? Icons.add_circle : Icons.edit,
            ),
            suffixIcon: isSubmitting
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : editingMessage != null
                ? IconButton(
                    tooltip: context.s.generic_close,
                    onPressed: _cancelEditing,
                    icon: const Icon(Icons.close),
                  )
                : null,
            maintainLabelSize: true,
            border: UnderlineInputBorder(borderSide: BorderSide.none),
          ),
          minLines: 1,
          maxLines: 5,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.send,
          onSubmitted: (_) => _submit(),
        ),
      ),
    );
    final attachments = [];

    final container = Surface(
      variant: .popup,
      // contextStyle: ContextColors.light,
      borderRadius: context.values.borderS,
      // decoration: BoxDecoration(
      //   borderRadius: .circular(8),
      //   color: Color(0xff444444),
      // ),
      // padding: .only(bottom: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (attachments.isNotEmpty)
            SizedBox(
              height: 100,
              child: ListView.separated(
                padding: .all(8),
                scrollDirection: .horizontal,
                itemBuilder: (i, item) => AttachmentTile(),
                itemCount: attachments.length,
                separatorBuilder: (context, index) => SizedBox(width: 0),
              ),
            ),
          textField,
        ],
      ),
    );
    return Column(
      children: [
        SizedBox(
          height: 24,
          child: Row(
            children: [if (typingText != null) Text(typingText)],
          ),
        ),
        container,
      ],
    );
  }

  Future<void> _submit() async {
    final draft = _inputController.text;
    final text = draft.trim();
    if (text.isEmpty ||
        ref.read(_sendMutation) is MutationPending ||
        ref.read(_editMutation) is MutationPending) {
      return;
    }
    _focusNode.requestFocus();

    final editingMessage = widget.editingMessage.value;
    if (editingMessage != null) {
      await _submitEdit(text, editingMessage);
      return;
    }

    final channelId = widget.channelId;
    final navigation = widget.navigation;
    try {
      final response = await _sendMutation.run(
        ref,
        ChatMutations.sendMessageCb(
          channelId: channelId,
          content: text,
        ),
      );
      navigation.clearDraftIfUnchanged(channelId, draft);
      navigation.updateMessage(domain.ChatMessage.fromDto(response));
    } catch (error, stackTrace) {
      if (mounted) {
        await ErrorDialog.showError(context: context, error: error);
      } else {
        debugPrint('Failed to send message to channel $channelId: $error');
        debugPrintStack(stackTrace: stackTrace);
      }
    }
  }

  Future<void> _submitEdit(
    String text,
    domain.ChatMessage editingMessage,
  ) async {
    if (text == editingMessage.content) {
      widget.editingMessage.value = null;
      return;
    }

    final channelId = widget.channelId;
    final navigation = widget.navigation;
    try {
      final response = await _editMutation.run(
        ref,
        ChatMutations.editMessageCb(
          messageId: editingMessage.id,
          channelId: channelId,
          content: text,
        ),
      );
      navigation.updateMessage(domain.ChatMessage.fromDto(response));
      if (!mounted || widget.channelId != channelId) return;
      if (widget.editingMessage.value?.id == editingMessage.id) {
        widget.editingMessage.value = null;
      }
    } catch (error, stackTrace) {
      if (mounted) {
        await ErrorDialog.showError(context: context, error: error);
      } else {
        debugPrint('Failed to edit message in channel $channelId: $error');
        debugPrintStack(stackTrace: stackTrace);
      }
    }
  }
}
