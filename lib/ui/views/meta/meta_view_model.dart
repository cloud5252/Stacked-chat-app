import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/services/Isar_Auth/Isar_service.dart';
import 'package:stacked_chat_4pp/services/Meta_service/Meta_chat_service.dart';
import 'package:stacked_chat_4pp/services/Meta_service/meta_service.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'dart:async';

class MetaViewModel extends BaseViewModel {
  final _chatService = MetaChatService();

  final TextEditingController messageController = TextEditingController();

  List<MetaAiMessage> messages = [];
  StreamSubscription? _sub;

  void initialise() async {
    await IsarService.isar
        .writeTxn(() => IsarService.isar.metaAiMessages.clear());
    _sub = _chatService.getMessages().listen((data) {
      messages = data;
      rebuildUi();
    });
  }

  Future<void> metaSendMessag(String text) async {
    if (text.isEmpty) return;
    messageController.clear();

    await _chatService.sendMessage(
      messageText: text,
      role: 'user',
    );

     final response = await MetaService.translateToEnglish(text);
    debugPrint('🤖 Gemini Response: $response');
    await _chatService.sendMessage(
      messageText: response,
      role: 'model',
    );
  }

  @override
  void dispose() {
    _sub?.cancel();
    messageController.dispose();
    super.dispose();
  }
}
