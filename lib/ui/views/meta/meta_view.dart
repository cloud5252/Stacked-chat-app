import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/meta/meta_view_model.dart';

class MetaView extends StackedView<MetaViewModel> {
  const MetaView({super.key});

  @override
  Widget builder(
    BuildContext context,
    MetaViewModel viewmodel,
    Widget? child,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: ListTile(
          contentPadding: EdgeInsets.zero,
          trailing: const Icon(Icons.lock_clock),
          leading: CircleAvatar(
            child: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF0064E0),
                      Color(0xFF00C8FF),
                      Color(0xFFB000FF),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const Icon(Icons.auto_awesome_outlined)),
          ),
          subtitle: const Text('With LIama 4'),
          title: const Text(
            'Business assistant',
            style: TextStyle(
              fontSize: 16,
              color: whiteColor,
            ),
          ),
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.more_vert,
              ))
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: false,
              itemCount: viewmodel.messages.length,
              itemBuilder: (context, index) {
                final msg = viewmodel.messages[index];
                final isUser = msg.role == 'user';
                return Align(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.blue : const Color(0xFF242C32),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg.messageText,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          _buildMessageInput(viewmodel),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildMessageInput(MetaViewModel viewModel) {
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
              onPressed: () =>
                  viewModel.metaSendMessag(viewModel.messageController.text),
              icon: const Icon(Icons.send, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void onViewModelReady(MetaViewModel viewModel) {
    viewModel.initialise();
  }

  @override
  MetaViewModel viewModelBuilder(BuildContext context) => MetaViewModel();
}
