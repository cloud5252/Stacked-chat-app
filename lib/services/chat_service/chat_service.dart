import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/services/Isar_Auth/Isar_service.dart';

class ChatService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String getChatRoomId(String userId1, String userId2) {
    final ids = [userId1, userId2]..sort();
    return ids.join('_');
  }

  Future<void> sendMessage({
    required String receiverId,
    required String messageText,
    String? audioUrl,
    bool isVoiceMessage = false,
  }) async {
    final String currentUserId = _firebaseAuth.currentUser!.uid;
    final String currentUserEmail = _firebaseAuth.currentUser!.email ?? '';
    final DateTime now = DateTime.now();
    final String chatRoomId = getChatRoomId(currentUserId, receiverId);

    final messageRef = _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .doc();

    final String generatedFirebaseId = messageRef.id;

    try {
      final db = IsarService.isar;
      final localMessage = ChatMessage()
        ..firebaseId = generatedFirebaseId
        ..chatRoomId = chatRoomId
        ..senderId = currentUserId
        ..senderEmail = currentUserEmail
        ..receiverId = receiverId
        ..messageText = messageText
        ..timestamp = now
        ..isRead = 0
        ..audioUrl = audioUrl
        ..isVoiceMessage = isVoiceMessage;

      await db.writeTxn(() => db.chatMessages.put(localMessage));
      debugPrint("✅ Isar: Message saved locally");
    } catch (e) {
      debugPrint("❌ Isar Error: $e");
      return;
    }

    try {
      await messageRef.set({
        'receiverID': receiverId,
        'senderEmail': currentUserEmail,
        'senderId': currentUserId,
        'timestamp': Timestamp.fromDate(now),
        'message': messageText,
        'messageId': generatedFirebaseId,
        'isRead': 1,
        'audioUrl': audioUrl,
        'isVoiceMessage': isVoiceMessage,
      });

      // ChatRoom update karo
      await _firestore.collection('chat_rooms').doc(chatRoomId).set({
        'participants': [currentUserId, receiverId],
        'lastMessage': messageText,
        'lastMessageTime': Timestamp.now(),
      }, SetOptions(merge: true));

      debugPrint("✅ Firebase: Message sent!");
    } catch (e) {
      debugPrint("📡 Offline: Message saved locally only");
    }
  }

  // Messages get karo
  Stream<List<ChatMessage>> getMessages({
    required String reveiverid,
    required String currentUserName,
  }) {
    final String currentUserId = _firebaseAuth.currentUser!.uid;
    final String chatRoomId = getChatRoomId(currentUserId, reveiverid);
    final isar = IsarService.isar;

    // ✅ Real-time Firebase listener
    _listenMessagesFromFirebase(chatRoomId);

    return isar.chatMessages
        .filter()
        .chatRoomIdEqualTo(chatRoomId)
        .sortByTimestamp()
        .watch(fireImmediately: true);
  }

  void _listenMessagesFromFirebase(String chatRoomId) {
    _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .listen((snapshot) async {
      final isar = IsarService.isar;

      await isar.writeTxn(() async {
        for (var doc in snapshot.docs) {
          final data = doc.data();
          final firebaseId = doc.id;
          final int firestoreStatus = data['isRead'] ?? 1;

          final existing = await isar.chatMessages
              .filter()
              .firebaseIdEqualTo(firebaseId)
              .findFirst();

          if (existing == null) {
            final msg = ChatMessage()
              ..firebaseId = firebaseId
              ..chatRoomId = chatRoomId
              ..senderId = data['senderId']
              ..senderEmail = data['senderEmail'] ?? ''
              ..receiverId = data['receiverID'] ?? ''
              ..messageText = data['message']
              ..isRead = firestoreStatus
              ..timestamp = (data['timestamp'] as Timestamp).toDate();
            await isar.chatMessages.put(msg);
          } else if (existing.isRead != firestoreStatus) {
            existing.isRead = firestoreStatus;
            await isar.chatMessages.put(existing);
          }
        }
      });
    });
  }

  listenChatingUsers(String currentUserId) {
    _firestore
        .collection('chat_rooms')
        .where('participants', arrayContains: currentUserId)
        .snapshots()
        .listen((snapshot) async {
      final isar = IsarService.isar;

      for (var doc in snapshot.docs) {
        final data = doc.data();
        final List participants = data['participants'] ?? [];
        final String p1 = participants[0] ?? '';
        final String p2 = participants.length > 1 ? participants[1] : '';

        final String otherUserId = p1 == currentUserId ? p2 : p1;
        String otherUserName = "Unknown User";

        try {
          final userDoc =
              await _firestore.collection('Users').doc(otherUserId).get();
          if (userDoc.exists && userDoc.data() != null) {
            otherUserName = userDoc.data()?['username'] ?? "No Name Set";
          }
        } catch (e) {
          otherUserName = "Error Loading";
        }

        List<String> ids = [p1, p2];
        ids.sort();
        String uniqueRoomId = ids.join('_');

        final chatRoom = ChatRoom()
          ..id = fastHash(uniqueRoomId)
          ..participant1Id = p1
          ..participant2Id = p2
          ..otherUserName = otherUserName
          ..lastMessage = data['lastMessage'] ?? ''
          ..lastMessageTime =
              (data['lastMessageTime'] as Timestamp?)?.toDate() ??
                  DateTime.now();

        await isar.writeTxn(() async {
          await isar.chatRooms.put(chatRoom);
        });
      }
    });
  }

  Stream<List<ChatRoom>> getChatRoomsFromIsar(String currentUserId) {
    final isar = IsarService.isar;
    return isar.chatRooms
        .filter()
        .group((q) => q
            .participant1IdEqualTo(currentUserId, caseSensitive: false)
            .or()
            .participant2IdEqualTo(currentUserId, caseSensitive: false))
        .sortByLastMessageTimeDesc()
        .watch(fireImmediately: true);
  }
}

int fastHash(String s) {
  var hash = 0xcbf29ce484222325;
  var i = 0;
  while (i < s.length) {
    var codeUnit = s.codeUnitAt(i++);
    hash ^= codeUnit >> 8;
    hash *= 0x100000001b3;
    hash ^= codeUnit & 0xff;
    hash *= 0x100000001b3;
  }
  return hash;
}
