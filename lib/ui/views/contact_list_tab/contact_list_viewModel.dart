import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked_chat_4pp/app/app.bottomsheets.dart';
import 'package:stacked_chat_4pp/app/app.dialogs.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/app/app.router.dart';
import 'package:stacked_chat_4pp/app/app_enums.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/services/FB_Auth/Authentication.dart';
import 'package:stacked_chat_4pp/services/Isar_Auth/Isar_service.dart';
import 'package:stacked_chat_4pp/ui/common/app_strings.dart';
import 'package:stacked_services/stacked_services.dart';

class ContactViewmodel extends BaseViewModel implements Initialisable {
  final _isarService = locator<IsarService>();
  final _dialogService = locator<DialogService>();
  final _bottomSheetService = locator<BottomSheetService>();
  final auth = locator<Authentication>();
  final _snackbarService = locator<SnackbarService>();
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final navigationService = locator<NavigationService>();
  String? get currentUserEmail => auth.getCurrentuser()?.email;
  StreamSubscription? _sub;
  List<Contact> contacts = [];
  List<Contact> filteredContacts = [];

  @override
  void initialise() async {
    setBusy(true);

    await syncData();
    _listenContacts();
    setBusy(false);
  }

  String _lastQuery = "";

  void _listenContacts() {
    final user = auth.getCurrentuser();
    if (user == null) return;

    _sub = _isarService.watchContacts(user.uid).listen((data) {
      contacts = List.from(data);

      if (_lastQuery.isEmpty) {
        filteredContacts = List.from(data);
      } else {
        onSearchChanged(_lastQuery);
      }
      rebuildUi();
    });
  }

  void onSearchChanged(String query) {
    _lastQuery = query;

    if (query.isEmpty) {
      filteredContacts = List.from(contacts);
    } else {
      filteredContacts = contacts
          .where((contact) =>
              contact.contactName
                  ?.toLowerCase()
                  .contains(query.toLowerCase()) ??
              false)
          .toList();
    }
    rebuildUi();
  }

  Future<void> syncData() async {
    final user = auth.getCurrentuser();
    if (user != null) {
      await _isarService.syncContactsFromFirestore(user.uid);
    }
  }

  logOut() async {
    await _sub?.cancel();
    await auth.logOut();
    await navigationService.clearStackAndShow(Routes.logInView);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  int currentIndex = 0;
  void setIndex(int index) {
    currentIndex = index;
    rebuildUi();
  }

  void navigationPop() {
    navigationService.back();
  }

  void navigateToChat(Contact contact) {
    navigationService.navigateToChatView(
      receiverId: contact.contactId ?? '',
      receiverName: contact.contactName ?? '',
      userName: contact.contactName ?? '',
      myId: contact.ownerId ?? '',
    );
  }

  void navigateToNewContact() {
    navigationService.navigateTo(Routes.chatView);
  }

  void navigateToNewGroup() {
    // navigate to new group
  }

  void navigateToNewCommunity() {
    // navigate to new community
  }

  void showUserAddedMessage() {
    _snackbarService.showCustomSnackBar(
      variant: SnackbarType.success,
      title: 'Success',
      message: 'User has been ad successfully! ✅',
      duration: const Duration(seconds: 3),
      onTap: (result) {},
    );
  }

  final _imagePicker = ImagePicker();
  Future<void> onCameraTap() async {
    final XFile? photo = await _imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (photo != null) {
      setBusy(true);
      File file = File(photo.path);
      debugPrint('✅ Get Image  -----  $file');
      setBusy(false);
    }
  }

  bool isSearchActive = false;

  final searchFocusNode = FocusNode();
  void onSearchTap() {
    isSearchActive = true;
    searchFocusNode.requestFocus();
    rebuildUi();
  }

  void showDialog() async {
    var response = await _dialogService.showCustomDialog(
      variant: DialogType.addUser,
      title: 'Add User!',
      description: 'Please enter Email to add contact',
      mainButtonTitle: 'Add',
    );

    if (response != null && response.confirmed && response.data != null) {
      String email = response.data['email'];

      final currentUser = auth.getCurrentuser();

      if (currentUser == null) {
        return;
      }

      final results = await Future.wait([
        FirebaseFirestore.instance
            .collection('Users')
            .where('email', isEqualTo: email)
            .get(),
        FirebaseFirestore.instance
            .collection('Users')
            .doc(currentUser.uid)
            .get()
      ]);

      final userQuery = results[0] as QuerySnapshot<Map<String, dynamic>>;
      final myProfile = results[1] as DocumentSnapshot<Map<String, dynamic>>;

      String myActualName = myProfile.data()?['username'] ?? "0";

      if (userQuery.docs.isNotEmpty) {
        var otherUserData = userQuery.docs.first.data();

        UserModel otherUser = UserModel()
          ..uid = otherUserData['uid']
          ..name = otherUserData['username']
          ..email = otherUserData['email'];
        print('fraind Detail ================ ');
        print("fraind uid: ${otherUser.uid}");
        print("fraind name: ${otherUser.name}");
        print("fraind email: ${otherUser.email}");
        print('Your Detail ================ ');
        print("myId: ${currentUser.uid}");
        print("myName: $myActualName");
        print("myEmail: ${currentUser.email}");
        await _isarService.addFirestoreUserToContacts(
          otherUser: otherUser,
          myId: currentUser.uid,
          myName: myActualName,
          myEmail: currentUser.email ?? '',
        );

        showUserAddedMessage();
      } else {
        _snackbarService.showSnackbar(message: "User not found on this email!");
      }
    } else {}
  }

  void showBottomSheet() {
    _bottomSheetService.showCustomSheet(
      variant: BottomSheetType.notice,
      title: ksHomeBottomSheetTitle,
      description: ksHomeBottomSheetDescription,
    );
  }
}
