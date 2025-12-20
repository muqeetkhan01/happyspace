import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/controller/auth_controller.dart';
import 'package:happyspace/page/auth/login_page.dart';
import 'package:happyspace/page/auth/verification_page.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SingupPage extends StatefulWidget {
  const SingupPage({super.key});

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  final AuthController auth = AuthController.to;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final experienceController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  File? pickedImage;

  // --------------------------------------------------
  // IMAGE PICKER
  // --------------------------------------------------
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final res = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );

    if (res != null) {
      setState(() {
        pickedImage = File(res.path);
      });
    }
  }

  // --------------------------------------------------
  // VALIDATION
  // --------------------------------------------------
  bool _validate() {
    if (nameController.text.trim().isEmpty) {
      _error("Name is required");
      return false;
    }

    if (emailController.text.trim().isEmpty ||
        !emailController.text.contains("@")) {
      _error("Enter a valid email");
      return false;
    }

    if (phoneController.text.trim().isEmpty) {
      _error("Phone number is required");
      return false;
    }

    if (addressController.text.trim().isEmpty) {
      _error("Address is required");
      return false;
    }

    if (userType == 2 && experienceController.text.trim().isEmpty) {
      _error("Experience is required");
      return false;
    }

    if (passwordController.text.length < 6) {
      _error("Password must be at least 6 characters");
      return false;
    }

    if (passwordController.text != confirmPasswordController.text) {
      _error("Passwords do not match");
      return false;
    }

    return true;
  }

  void _error(String msg) {
    Get.snackbar(
      "Error",
      msg,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // --------------------------------------------------
  // SIGNUP
  // --------------------------------------------------
  Future<void> _signup() async {
    if (!_validate()) return;
    if (auth.isLoading.value) return;

    final success = await auth.signup(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      address: addressController.text.trim(),
      password: passwordController.text,
      imageFile: pickedImage,
    );

    if (success == true) {
      Get.to(const VerificationPage());
    }
  }

  // --------------------------------------------------
  // UI
  // --------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset("assets/icons/shape.png"),
            SizedBox(height: 3.h),
            Image.asset("assets/icons/logo.png", height: 4.7.h),
            SizedBox(height: 2.h),
            text_widget(
              "Lets Get Started",
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 2.h),
            text_widget(
              "Create An Account Of Direct Task",
              fontSize: 14.sp,
              color: Colors.black54,
            ),
            SizedBox(height: 3.h),
            GestureDetector(
              onTap: pickImage,
              child: CircleAvatar(
                radius: 5.h,
                backgroundColor: Colors.grey.shade200,
                backgroundImage:
                    pickedImage != null ? FileImage(pickedImage!) : null,
                child: pickedImage == null
                    ? Icon(Icons.camera_alt, size: 3.h, color: Colors.grey)
                    : null,
              ),
            ),
            SizedBox(height: 1.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label("Name"),
                  _field("John Doe", nameController),
                  _gap(),
                  _label("Email"),
                  _field("email@gmail.com", emailController),
                  _gap(),
                  _label("Phone"),
                  _field("+1 234 567890", phoneController),
                  _gap(),
                  _label("Address"),
                  _field("New York", addressController),
                  if (userType == 2) ...[
                    _gap(),
                    _label("Experience"),
                    _field("3 Years", experienceController),
                  ],
                  _gap(),
                  _label("Password"),
                  _field("Password", passwordController, obscure: true),
                  _gap(),
                  _label("Confirm Password"),
                  _field("Confirm Password", confirmPasswordController,
                      obscure: true),
                  SizedBox(height: 8.h),
                  Obx(() {
                    final loading = auth.isLoading.value;

                    return AbsorbPointer(
                      absorbing: loading,
                      child: gradientButton(
                        loading ? "Creating Account..." : "Sign Up",
                        font: 16,
                        txtColor: MyColors.white,
                        ontap: _signup,
                        width: 90,
                        height: 5.5,
                        radius: BorderRadius.circular(40),
                        isColor: true,
                        clr: MyColors.primary,
                      ),
                    );
                  }),
                  SizedBox(height: 6.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      text_widget("Already have an account? "),
                      onPress(
                        ontap: () => Get.to(const LoginPage()),
                        child: text_widget(
                          "Login",
                          color: MyColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------
  // HELPERS
  // --------------------------------------------------
  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: text_widget(
          text,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _field(String hint, TextEditingController controller,
      {bool obscure = false}) {
    return textFieldWithPrefixSuffuxIconAndHintText(
      hint,
      controller: controller,
      radius: 12,
      obsecure: obscure,
      isSuffix: obscure,
      fillColor: const Color(0xffF8F8F8),
      bColor: Colors.transparent,
      hintColor: const Color(0xff6B6B6B),
    );
  }

  Widget _gap() => SizedBox(height: 2.h);
}
