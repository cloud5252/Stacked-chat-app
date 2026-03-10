import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/chat/chat_view_model.dart';

class ChatView extends StackedView<ChatViewModel> {
  final String receiverId;
  final String receiverName;
  final String userName;
  final String myId;
  const ChatView({
    Key? key,
    required this.receiverId,
    required this.receiverName,
    required this.userName,
    required this.myId,
  }) : super(key: key);

  @override
  Widget builder(BuildContext context, ChatViewModel viewModel, Widget? child) {
    return Scaffold(
      backgroundColor: backgroundDartMode,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: backgroundDartMode,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => viewModel.navigatorPop(),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(viewModel.currentUserEmail),
      ),
      body: Column(
        children: [
          Expanded(child: _buildMessagesList(viewModel)),
          _buildMessageInput(viewModel),
          const SizedBox(height: 10)
        ],
      ),
    );
  }

  Widget _buildMessagesList(ChatViewModel viewModel) {
    if (viewModel.isBusy) {
      return const Center(child: CircularProgressIndicator());
    }

    if (viewModel.messages.isEmpty) {
      return const Center(
        child: Text('No messages yet!', style: TextStyle(color: Colors.white)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: viewModel.messages.length,
      itemBuilder: (context, index) {
        final message = viewModel.messages[index];
        // ✅ isMe check karo
        final bool isMe = message.senderId == viewModel.currentUserId;
        return _buildMessageBubble(message, isMe);
      },
    );
  }

  Widget _buildMessageBubble(ChatMessage message, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF005C4B) : const Color(0xFF242C32),
          borderRadius: BorderRadius.circular(12),
        ),
        child: message.isVoiceMessage
            ? _buildVoiceMessageWidget(message, isMe)
            : Text(
                message.messageText,
                style: const TextStyle(color: Colors.white),
              ),
      ),
    );
  }

  Widget _buildVoiceMessageWidget(ChatMessage message, bool isMe) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.play_arrow, color: Colors.white),
          onPressed: () {
            // Play audio — next step mein add karenge
          },
        ),
        const SizedBox(width: 8),
        Container(
          width: 150,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: Text(
              '🎙️ Voice message',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessageInput(ChatViewModel viewModel) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: viewModel.messageController,
              cursorColor: Colors.white,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: viewModel.isRecording
                    ? '🎙️ Listening...'
                    : 'Write here...',
                hintStyle: TextStyle(
                  color: viewModel.isRecording ? Colors.red : Colors.white54,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                    color: viewModel.isRecording ? Colors.red : Colors.white24,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(
                    color: viewModel.isRecording ? Colors.red : Colors.white,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              viewModel.sendMessage(viewModel.messageController.text);
            },
            child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                    color: Color(0xFF00A884),
                    borderRadius: BorderRadius.circular(15)),
                child: viewModel.iconToggled()),
          ),
        ],
      ),
    );
  }

  @override
  ChatViewModel viewModelBuilder(BuildContext context) => ChatViewModel(
        receiverId: receiverId,
        receiverName: receiverName,
      );
}
