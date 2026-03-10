import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/services/Isar_Auth/Isar_service.dart';

class MetaChatService {
  Future<void> sendMessage({
    required String messageText,
    required String role,
  }) async {
    try {
      final db = IsarService.isar;

      final localMessage = MetaAiMessage()
        ..role = role
        ..isLoading = true
        ..messageText = messageText
        ..timestamp = DateTime.now();

      await db.writeTxn(() => db.metaAiMessages.put(localMessage));
      debugPrint("✅ Isar: Message saved locally");
    } catch (e) {
      debugPrint("❌ Isar Error: $e");
      return;
    }
  }

  Stream<List<MetaAiMessage>> getMessages() {
    final db = IsarService.isar;
    return db.metaAiMessages
        .where()
        .sortByTimestamp()
        .watch(fireImmediately: true)
        .map((data) {
      for (var msg in data) {
        debugPrint('📦 Message — role: ${msg.role}, text: ${msg.messageText}');
      }
      return data;
    });
  }
}
