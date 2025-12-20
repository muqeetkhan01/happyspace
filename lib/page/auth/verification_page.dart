import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/pop.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  File? selectedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image =
        await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/icons/za.png',
            fit: BoxFit.fill,
          ),
          Positioned(
            top: 23.h,
            left: 7.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                text_widget(
                  'Verification',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff1E1E1E),
                ),
                const SizedBox(height: 3),
                text_widget(
                  'Please Upload You ID For Personal Verification',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff8A8A8A),
                ),
                SizedBox(height: 13.h),

                // ✅ IMAGE PICKER ADDED HERE
                GestureDetector(
                  onTap: pickImage,
                  child: CircleAvatar(
                    radius: 9.h,
                    backgroundColor: const Color(0xffF8F8F8),
                    backgroundImage:
                        selectedImage != null ? FileImage(selectedImage!) : null,
                    child: selectedImage == null
                        ? Image.asset(
                            'assets/icons/za2.png',
                            height: 7.h,
                          )
                        : null,
                  ),
                ),

                SizedBox(height: 4.h),
                text_widget(
                  ' Upload ID JPG or PDF Format',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff1E1E1E),
                ),
                SizedBox(height: 20.h),
                gradientButton(
                  "Submit",
                  font: 16,
                  txtColor: MyColors.white,
                  ontap: () {
                    Get.to(const SubmitPage());
                  },
                  width: 90,
                  height: 5.5,
                  radius: BorderRadius.circular(40),
                  isColor: true,
                  clr: MyColors.primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
