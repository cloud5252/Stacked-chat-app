import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/services/chat_service/chat_service.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:flutter/material.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/services/FB_Auth/Authentication.dart';

class ChatViewModel extends StreamViewModel<List<ChatMessage>> {
  final TextEditingController messageController = TextEditingController();
  final _chatService = locator<ChatService>();
  final _navigationService = locator<NavigationService>();
  final _auth = locator<Authentication>();

  // ✅ Ye constructor se aayega
  final String receiverId;
  final String receiverName;

  ChatViewModel({
    required this.receiverId,
    required this.receiverName,
  });

  String get currentUserId => _auth.getCurrentuser()?.uid ?? '';
  String get currentUserEmail => _auth.getCurrentuser()?.email ?? '';
  String get currentUserName => _auth.getCurrentuser()?.displayName ?? '';

  // ✅ receiverId use ho raha hai
  @override
  Stream<List<ChatMessage>> get stream => _chatService.getMessages(
      reveiverid: receiverId, currentUserName: currentUserName);

  List<ChatMessage> get messages => data ?? [];

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty) return;
    messageController.clear();

    await _chatService.sendMessage(
      receiverId: receiverId,
      messageText: text,
    );
  }

  void navigatorPop() {
    _navigationService.back();
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }
}
