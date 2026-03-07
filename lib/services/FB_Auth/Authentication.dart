import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/services/Isar_Auth/Isar_service.dart';

class Authentication {
  static final Authentication _instance = Authentication._internal();
  factory Authentication() => _instance;
  Authentication._internal();
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  String? get currentUsers => _firebaseAuth.currentUser?.email;

  User? getCurrentuser() {
    return _firebaseAuth.currentUser;
  }

  Future<UserCredential> signIn(String email, String password) async {
    try {
      UserCredential? userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      // if (userCredential.user != null) {
      //   await _isarService.syncContactsFromFirestore(userCredential.user!.uid);
      // }
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  Future<UserCredential?> createdAccount(
    String name,
    String email,
    String password,
  ) async {
    try {
      // 1. Account create karein
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      final firebaseUser = userCredential.user;

      // Null check taake crash na ho
      if (firebaseUser == null) {
        throw Exception("User creation failed on Firebase");
      }

      final String uid = firebaseUser.uid;

      // 2. UserModel banayein
      final user = UserModel()
        ..uid = uid
        ..name = name
        ..email = email
        ..timestamp = DateTime.now();

      // 3. Local Database (Isar) mein save karein
      final isar = IsarService.isar;
      await isar.writeTxn(() async {
        await isar.userModels.put(user);
      });

      // 4. Firestore mein save karein
      // (Ab aapne UID pehle hi nikaal li hai, toh '!' ki zaroorat nahi)
      await firestore.collection('Users').doc(uid).set({
        'uid': uid,
        'email': email,
        'username': name,
        'data': FieldValue
            .serverTimestamp(), // Behtar hai ke server time use karein
      });

      return userCredential;
    } on FirebaseAuthException catch (e) {
      // Yahan error ko properly log karein
      debugPrint("Firebase Auth Error: ${e.code} - ${e.message}");
      rethrow; // Is se ViewModel ko pata chalega ke error aaya hai
    } catch (e) {
      debugPrint("General Error in createdAccount: $e");
      return null;
    }
  }

    Future<void> logOut() async {
      await _firebaseAuth.signOut();
    }
}
