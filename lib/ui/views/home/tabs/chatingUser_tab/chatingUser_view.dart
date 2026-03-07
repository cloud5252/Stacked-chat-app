import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'chatingUser_viewModel.dart';
import 'common/popup_menu.dart';

class ChatingUsersView extends StackedView<ChatinguserViewmodel> {
  const ChatingUsersView({Key? key}) : super(key: key);

  @override
  Widget builder(
      BuildContext context, ChatinguserViewmodel viewModel, Widget? child) {
    return GestureDetector(
      onTap: () => viewModel.onScreenTap(context),
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: const Text('DeepChat'),
          actions: [
            IconButton(
              icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
              onPressed: () => viewModel.onCameraTap(),
            ),
            const ChatPopupMenu(),
          ],
        ),
        backgroundColor: backgroundDartMode,
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: GestureDetector(
                onTap: () => viewModel.onSearchTap(),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF242C32),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextField(
                    focusNode: viewModel.searchFocusNode,
                    autofocus: false,
                    cursorColor: Colors.white,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Ask Meta AI or Search',
                      hintStyle: TextStyle(color: whiteColor, fontSize: 16),
                      prefixIcon: Icon(Icons.search, color: whiteColor),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    onChanged: (value) => viewModel.onSearchChanged(value),
                  ),
                ),
              ),
            ),
            Expanded(
              child: _buildChatContent(viewModel),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatContent(ChatinguserViewmodel viewModel) {
    if (viewModel.isBusy && viewModel.filteredChatRooms.isEmpty) {
      return const Center(child: CircularProgressIndicator(color: whiteColor));
    }

    if (!viewModel.isBusy && viewModel.filteredChatRooms.isEmpty) {
      return const Center(
        child: Text('No Chats Yet',
            style: TextStyle(color: Colors.white, fontSize: 16)),
      );
    }
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: viewModel.filteredChatRooms.length,
      itemBuilder: (context, index) {
        final room = viewModel.filteredChatRooms[index];
        return ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.green,
            child: Icon(Icons.person, color: Colors.white),
          ),
          title: Text(
            room.otherUserName ?? 'Unknown',
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            room.lastMessage ?? 'No message',
            style: const TextStyle(color: Colors.white70),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => viewModel.navigateToChat(room),
        );
      },
    );
  }

  @override
  ChatinguserViewmodel viewModelBuilder(BuildContext context) =>
      ChatinguserViewmodel();
}
