import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/app/app.router.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/services/FB_Auth/Authentication.dart';
import 'package:stacked_chat_4pp/services/Isar_Auth/Isar_service.dart';
import 'package:stacked_services/stacked_services.dart';

class StartupViewModel extends BaseViewModel {
  final _navigationService = locator<NavigationService>();
  final auth = locator<Authentication>();
  Future runStartupLogic() async {
    await Future.delayed(const Duration(milliseconds: 500));

    final user = await FirebaseAuth.instance.authStateChanges().first;

    if (user != null) {
      _navigationService.replaceWithHomeView();
    } else {
      _navigationService.replaceWithLogInView();
    }
  }

  Future<void> syncChatRooms() async {
    final user = auth.getCurrentuser();
    if (user != null) {
      listenToChatRoomsRealtime(user.uid);
    }
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  listenToChatRoomsRealtime(String currentUserId) {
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
