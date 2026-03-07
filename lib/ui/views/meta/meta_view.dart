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
        title: const ListTile(
          contentPadding: EdgeInsets.zero,
          trailing: Icon(Icons.lock_clock),
          leading: CircleAvatar(),
          subtitle: Text('With LIama 4'),
          title: Text(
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
          const Expanded(
            child: Text('Data'),
          ),
          _buildMessageInput(viewmodel),
          const SizedBox(height: 10)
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
              onPressed: () {},
              icon: const Icon(Icons.send, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  MetaViewModel viewModelBuilder(BuildContext context) => MetaViewModel();
}
