import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/app/app.locator.dart';
import 'package:stacked_chat_4pp/app/app.router.dart';
import 'package:stacked_chat_4pp/services/FB_Auth/Authentication.dart';
import 'package:stacked_chat_4pp/services/chat_service/chat_service.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../../../models/UserModel.dart';

class ChatinguserViewmodel extends BaseViewModel implements Initialisable {
  final _chatService = locator<ChatService>();
  final _auth = locator<Authentication>();
  final _navigationService = locator<NavigationService>();
  final auth = locator<Authentication>();

  String get currentUserId => _auth.getCurrentuser()?.uid ?? '';

  StreamSubscription? _chatSub;
  List<ChatRoom> chatRooms = [];
  List<ChatRoom> filteredChatRooms = [];
  @override
  void initialise() {
    if (currentUserId.isEmpty) return;
    if (_chatSub != null) return;
    _listenToChatRooms();
  }

  _listenToChatRooms() {
    _chatSub = _chatService.getChatRoomsFromIsar(currentUserId).listen((data) {
      chatRooms = data;
      filteredChatRooms = data;
      setBusy(false);
      rebuildUi();
    });
  }

  void onSearchChanged(String query) {
    if (query.isEmpty) {
      filteredChatRooms = chatRooms;
    } else {
      filteredChatRooms = chatRooms
          .where((room) =>
              room.otherUserName?.toLowerCase().contains(query.toLowerCase()) ??
              false)
          .toList();
    }
    rebuildUi();
  }

  @override
  void dispose() {
    searchFocusNode.dispose();
    super.dispose();
  }

  bool isSearchActive = false;
  final searchFocusNode = FocusNode();
  void onSearchTap() {
    isSearchActive = true;
    searchFocusNode.requestFocus();
    rebuildUi();
  }

  void onScreenTap(BuildContext context) {
    searchFocusNode.unfocus();
    isSearchActive = false;
    rebuildUi();
  }

  void onSearchClose() {
    isSearchActive = false;
    rebuildUi();
  }

  void navigateToChat(ChatRoom room) {
    final String otherUserId = room.participant1Id == currentUserId
        ? room.participant2Id
        : room.participant1Id;
    _navigationService.navigateToChatView(
      receiverId: otherUserId,
      receiverName: otherUserId,
      userName: '',
      myId: currentUserId,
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
}
