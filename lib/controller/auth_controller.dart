import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/auth/choose_user.dart';

import '../models/user_model.dart';
import '../page/auth/login_page.dart';
import '../page/service_provider/vendor_home.dart';
import '../page/user/drawer_screen.dart';
import '../services/cloudinary_service.dart';

AppUser? currentUser1;

class AuthController extends GetxController {
  static AuthController get to => Get.find<AuthController>();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxBool isLoading = false.obs;

  // ✅ GLOBAL LOGGED-IN USER
  Rx<AppUser?> appUser = Rx<AppUser?>(null);

  User? get currentUser => _auth.currentUser;

  // ------------------------------------------------
  // AUTO SESSION HANDLING (LOGIN / APP START)
  // ------------------------------------------------
  Future<void> handleAuthState() async {
    final user = _auth.currentUser;

    if (user == null) {
      Get.offAll(const LoginPage());
      return;
    }

    try {
      final snap = await _firestore.collection("users").doc(user.uid).get();

      if (!snap.exists) {
        await logout();
        return;
      }

      final userData = AppUser.fromMap(snap.data()!);
      appUser.value = userData;
      currentUser1 = userData;
      if (userData.userType == 1) {
        Get.offAll(const UserDrawer());
      } else {
        Get.offAll(const VendorHome());
      }
    } catch (e) {
      await logout();
    }
  }

  // ------------------------------------------------
  // SIGN UP (PROFESSIONAL – RETURNS BOOL)
  // ------------------------------------------------
  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String address,
    required String password,
    File? imageFile,
  }) async {
    try {
      isLoading.value = true;

      // 1️⃣ Firebase Auth
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      // 2️⃣ Upload image (optional)
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await CloudinaryService.to.uploadImage(imageFile);
      }

      // 3️⃣ Create user model
      final user = AppUser(
        uid: cred.user!.uid,
        name: name.trim(),
        email: email.trim(),
        phone: phone.trim(),
        address: address.trim(),
        userType: userType, // from Choose User screen
        imageUrl: imageUrl,
        createdAt: DateTime.now(),
      );

      // 4️⃣ Save to Firestore
      await _firestore.collection("users").doc(user.uid).set(user.toMap());
      currentUser1 = user;
      isLoading.value = false;
      return true; // ✅ SUCCESS
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Signup Failed",
        e.message ?? "Something went wrong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "Unexpected error occurred",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
  }

  // ------------------------------------------------
  // LOGIN
  // ------------------------------------------------
  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      isLoading.value = false;
      await handleAuthState();
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Login Failed",
        e.message ?? "Invalid credentials",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // ------------------------------------------------
  // FORGOT PASSWORD
  // ------------------------------------------------
  Future<void> forgotPassword(String email) async {
    try {
      isLoading.value = true;

      await _auth.sendPasswordResetEmail(email: email.trim());

      isLoading.value = false;

      Get.snackbar(
        "Email Sent",
        "Password reset email has been sent",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // ------------------------------------------------
  // LOGOUT
  // ------------------------------------------------
  Future<void> logout() async {
    appUser.value = null;
    await _auth.signOut();
    Get.offAll(const ChooseUser());
  }
}
