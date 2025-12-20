import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/chat/chat_page.dart';
import 'package:happyspace/services/cloudinary_service.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:image_picker/image_picker.dart';
import '../../widget/txt_field.dart';

class EditProfileUser extends StatefulWidget {
  const EditProfileUser({super.key});

  @override
  State<EditProfileUser> createState() => _EditProfileUserState();
}

class _EditProfileUserState extends State<EditProfileUser> {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  File? imageFile;
  String? imageUrl;

  bool loading = false;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  // 🔹 LOAD USER DATA
  Future<void> _loadUser() async {
    final uid = _auth.currentUser!.uid;

    final snap = await _firestore.collection("users").doc(uid).get();

    if (!snap.exists) return;

    final data = snap.data()!;

    setState(() {
      nameCtrl.text = data['name'] ?? '';
      emailCtrl.text = data['email'] ?? '';
      phoneCtrl.text = data['phone'] ?? '';
      addressCtrl.text = data['address'] ?? '';
      imageUrl = data['imageUrl'];
    });
  }

  // 🔹 PICK IMAGE
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() => imageFile = File(picked.path));
    }
  }

  // 🔹 UPDATE PROFILE
  Future<void> updateProfile() async {
    try {
      setState(() => loading = true);

      final uid = _auth.currentUser!.uid;

      // Upload image (optional)
      if (imageFile != null) {
        imageUrl = await CloudinaryService.to.uploadImage(imageFile!);
      }

      await _firestore.collection("users").doc(uid).update({
        "name": nameCtrl.text.trim(),
        // "email": emailCtrl.text.trim(),
        "phone": phoneCtrl.text.trim(),
        "address": addressCtrl.text.trim(),
        "imageUrl": imageUrl,
        "updatedAt": FieldValue.serverTimestamp(),
      });

      Get.snackbar(
        "Success",
        "Profile updated successfully",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leadingWidth: 0,
          title: Row(
            children: [
              InkWell(
                onTap: () => Get.back(),
                child: DiamondMenuIcon(
                  icon: Remix.arrow_left_s_line,
                  clr: MyColors.primary,
                  clr1: MyColors.white,
                ),
              ),
              const Spacer(),
              text_widget("Edit Profile",
                  fontSize: 19.5.sp, fontWeight: FontWeight.w600),
              const Spacer(),
              const CircleAvatar(backgroundColor: Colors.transparent)
            ],
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.h),

              // 🔹 PROFILE IMAGE
              Center(
                child: GestureDetector(
                  onTap: pickImage,
                  child: CircleAvatar(
                    radius: 45,
                    backgroundImage: imageFile != null
                        ? FileImage(imageFile!)
                        : imageUrl != null
                            ? NetworkImage(imageUrl!) as ImageProvider
                            : const AssetImage("assets/icons/ep1.png"),
                  ),
                ),
              ),

              SizedBox(height: 6.h),

              _label("Name"),
              _field(nameCtrl, "John Doe"),

              _label("Email"),
              _field(emailCtrl, "Johndoe@gmail.com", false),

              _label("Phone"),
              _field(phoneCtrl, "+1 215 5645646"),

              _label("Address"),
              _field(addressCtrl, "New York"),

              SizedBox(height: 6.h),

              gradientButton(
                loading ? "Saving..." : "Save Changes",
                font: 16,
                txtColor: MyColors.white,
                ontap: loading ? null : updateProfile,
                width: 90,
                height: 5.5,
                radius: BorderRadius.circular(40),
                isColor: true,
                clr: MyColors.primary,
              ),

              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String txt) => Padding(
        padding: EdgeInsets.only(bottom: .8.h, top: 2.h),
        child: text_widget(
          txt,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      );

  Widget _field(TextEditingController ctrl, String hint,
      [bool enabled = true]) {
    return textFieldWithPrefixSuffuxIconAndHintText(
      hint,
      enable: enabled,
      controller: ctrl,
      bColor: Colors.transparent,
      isSuffix: true,
      suffixIcon: "assets/icons/pen.png",
      radius: 12,
      hintColor: const Color(0xff6B6B6B),
      fillColor: const Color(0xffF8F8F8),
    );
  }
}
