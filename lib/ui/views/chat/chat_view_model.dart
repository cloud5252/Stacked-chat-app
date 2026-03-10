import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/services/audio_service/audio_service.dart';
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

  final String receiverId;
  final String receiverName;

  ChatViewModel({
    required this.receiverId,
    required this.receiverName,
  }) {
    messageController.addListener(() {
      rebuildUi();
    });
  }

  String get currentUserId => _auth.getCurrentuser()?.uid ?? '';
  String get currentUserEmail => _auth.getCurrentuser()?.email ?? '';
  String get currentUserName => _auth.getCurrentuser()?.displayName ?? '';

  @override
  Stream<List<ChatMessage>> get stream => _chatService.getMessages(
      reveiverid: receiverId, currentUserName: currentUserName);

  List<ChatMessage> get messages => data ?? [];

  Future<void> sendMessage([String? text]) async {
    final messageText = text ?? messageController.text.trim();
    if (messageText.isEmpty) return;
    messageController.clear();

    await _chatService.sendMessage(
      receiverId: receiverId,
      messageText: messageText,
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

  // ✅ AudioService add karo
  final _audioService = locator<AudioService>();

  bool isRecording = false;

// ✅ Recording shuru karo — jab mic button hold karo
  Future<void> startVoiceRecording() async {
    isRecording = true;
    rebuildUi();
    await _audioService.startRecording();
  }

  Future<void> stopAndSendVoiceMessage() async {
    isRecording = false;
    rebuildUi();

    final path = await _audioService.stopRecording();
    if (path != null) {
      setBusy(true);
      final text = await _audioService.transcribeWithGemini(path);
      setBusy(false);
      if (text != null && text.isNotEmpty) {
        messageController.text = text;
        rebuildUi();
      }
    }
  }

  Future<void> cancelRecording() async {
    await _audioService.stopRecording();
    isRecording = false;
    rebuildUi();
  }

  Widget iconToggled() {
    if (messageController.text.isNotEmpty) {
      return const Icon(Icons.send, color: Colors.white);
    } else {
      return const Icon(Icons.mic, color: Colors.white);
    }
  }
}
