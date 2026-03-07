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
      return const Center(child: Text('No messages yet!'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: viewModel.messages.length,
      itemBuilder: (context, index) {
        final message = viewModel.messages[index];
        return _buildMessageItem(message, viewModel, context);
      },
    );
  }

  Widget _buildMessageItem(
      ChatMessage message, ChatViewModel viewModel, BuildContext context) {
    final isCurrentUser = message.senderId == viewModel.currentUserId;

    return Align(
      alignment: isCurrentUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.70, // ✅ Screen ka 75%
        ),
        margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
        decoration: BoxDecoration(
          color: isCurrentUser ? messagsendUserColor : messagreceiverUserColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment:
              isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              message.messageText,
              style: TextStyle(
                color: isCurrentUser ? Colors.white : Colors.white,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${message.timestamp.hour}:${message.timestamp.minute.toString().padLeft(2, '0')}',
              style: TextStyle(
                fontSize: 14,
                color: isCurrentUser ? timeStempColor : timeStempColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput(ChatViewModel viewModel) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              cursorColor: Colors.white,
              cursorWidth: 2,
              controller: viewModel.messageController,
              decoration: InputDecoration(
                hintText: 'Write here...',
                hintStyle: const TextStyle(color: Colors.white, fontSize: 17),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white, width: 2),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: sendbutton,
            ),
            child: IconButton(
              onPressed: () => viewModel.sendMessage(),
              icon: const Icon(Icons.send, color: Colors.white),
            ),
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
