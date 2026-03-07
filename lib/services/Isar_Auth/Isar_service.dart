import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';

Isar? _globalIsar;

class IsarService {
  static final IsarService _instance = IsarService._internal();
  factory IsarService() => _instance;
  IsarService._internal();
  static Isar get isar {
    if (_globalIsar == null) {
      print("❌ ERROR: Isar instance dastiab nahi hai!");
      throw Exception("Isar not initialized");
    }
    return _globalIsar!;
  }

  static Future<void> init() async {
    if (_globalIsar != null && _globalIsar!.isOpen) return;

    final dir = await getApplicationDocumentsDirectory();
    _globalIsar = await Isar.open([
      UserModelSchema,
      ContactSchema,
      ChatMessageSchema,
      ChatRoomSchema,
    ], directory: dir.path);
    print("🔥 Isar Engine Started and Assigned!");
  }

  Future<void> addFirestoreUserToContacts(
      {required UserModel otherUser,
      required String myId,
      required String myName,
      required String myEmail}) async {
    final contactsCollection =
        FirebaseFirestore.instance.collection('Contacts');

    await contactsCollection.add({
      'ownerId': myId,
      'contactId': otherUser.uid,
      'contactName': otherUser.name,
      'contactEmail': otherUser.email,
    });

    await contactsCollection.add({
      'ownerId': otherUser.uid,
      'contactId': myId,
      'contactName': myName,
      'contactEmail': myEmail,
    });

    final nayaContact = Contact()
      ..ownerId = myId
      ..contactId = otherUser.uid
      ..contactName = otherUser.name ?? 'Unknown'
      ..contactEmail = otherUser.email ?? 'Unknown';

    await IsarService.isar.writeTxn(() async {
      await IsarService.isar.contacts.put(nayaContact);
    });
  }

  void listenToFirebaseContacts(String myId) {
    FirebaseFirestore.instance
        .collection('Contacts')
        .where('ownerId', isEqualTo: myId)
        .snapshots()
        .listen((snapshot) async {
      if (snapshot.docs.isNotEmpty) {
        List<Contact> firestoreContacts = snapshot.docs.map((doc) {
          final data = doc.data();
          return Contact()
            ..ownerId = data['ownerId']
            ..contactId = data['contactId']
            ..contactName = data['contactName'] ?? 'Unknown'
            ..contactEmail = data['contactEmail'] ?? 'Unknown';
        }).toList();

        // Isar mein update karein
        await isar.writeTxn(() async {
          await isar.contacts.putAll(firestoreContacts);
        });
        print(
            "⚡ Live Sync: ${firestoreContacts.length} contacts updated from Firebase");
      }
    });
  }

  Stream<List<Contact>> watchContacts(String currentUserId) {
    return isar.contacts
        .filter()
        .ownerIdEqualTo(currentUserId)
        .watch(fireImmediately: true);
  }

// jab app delete ho jai to phir se data connect kerna ka function
  Future<void> syncContactsFromFirestore(String myId) async {
    final isarInstance = IsarService.isar;

    final snapshot = await FirebaseFirestore.instance
        .collection('Contacts')
        .where('ownerId', isEqualTo: myId)
        .get();

    if (snapshot.docs.isNotEmpty) {
      List<Contact> firestoreContacts = snapshot.docs.map((doc) {
        final data = doc.data();
        return Contact()
          ..ownerId = data['ownerId']
          ..contactId = data['contactId']
          ..contactName = data['contactName'] ?? 'Unknown'
          ..contactEmail = data['contactEmail'] ?? 'Unknown';
      }).toList();

      await isarInstance.writeTxn(() async {
        await isarInstance.contacts.putAll(firestoreContacts);
      });

      print(
          "✅ ${firestoreContacts.length} Contacts synced from Firebase to Isar");
    }
  }
}
