import 'package:isar/isar.dart';

part 'UserModel.g.dart';

@collection
class UserModel {
  @Index(unique: true, replace: true)
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  String? uid;
  @Index()
  String? name;
  String? email;
  DateTime? timestamp;
}

@collection
class Contact {
  @Index(unique: true, replace: true)
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  String? contactId;

  String? ownerId;
  String? contactName;
  String? contactEmail;
}

@collection
class ChatMessage {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  String? firebaseId;

  @Index()
  late String chatRoomId;

  late String senderId;
  late String senderEmail;
  late String receiverId;
  late String messageText;

  @Index()
  late DateTime timestamp;

  late int isRead;
  String? audioUrl;
  int? audioDuration;
  bool isVoiceMessage = false;
}

@collection
class MetaAiMessage {
  Id id = Isar.autoIncrement;

  late String messageText;
  late String role;
  late DateTime timestamp;
  bool isLoading = false;
}

@collection
class ChatRoom {
  Id id = Isar.autoIncrement;

  @Index()
  late String participant1Id;

  @Index()
  late String participant2Id;

  String? lastMessage;
  String? otherUserName;
  DateTime? lastMessageTime;

  // Unique Room ID banane ka tareeqa
  static String generateChatRoomId(String userId1, String userId2) {
    final ids = [userId1, userId2]..sort();
    return '${ids[0]}_${ids[1]}';
  }
}
