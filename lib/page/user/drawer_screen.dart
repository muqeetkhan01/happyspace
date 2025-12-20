import 'dart:async';
import 'dart:developer';

import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/controller/auth_controller.dart';

import 'package:happyspace/page/auth/change_password.dart';
import 'package:happyspace/page/auth/login_page.dart';
import 'package:happyspace/page/service_provider/notification_page.dart';
import 'package:happyspace/page/user/contact_us.dart';
import 'package:happyspace/page/user/edit_profile.dart';
import 'package:happyspace/page/user/my_bookings.dart';
import 'package:happyspace/page/user/my_reviews.dart';
import 'package:happyspace/page/user/privacy_page.dart';
import 'package:happyspace/page/user/term_page.dart';
import 'package:happyspace/page/user/user_home.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

List<String> titles = [
  "Home",
  "My Booking",
  "Notifications",
  "Change Password",
  "My Reviews",
  "Contact Us",
  "Privacy Policy",
  "Teams & Conditions",
  "Edit Profile",
];

List images = [
  "assets/icons/d1.png",
  "assets/icons/d2.png",
  "assets/icons/d3.png",
  "assets/icons/d4.png",
  "assets/icons/d5.png",
  "assets/icons/supp.png",
  "assets/icons/d6.png",
  "assets/icons/d7.png",
  "assets/icons/d8.png",
];

class UserDrawer extends StatefulWidget {
  const UserDrawer({super.key});

  @override
  State<UserDrawer> createState() => _UserDrawerState();
}

class _UserDrawerState extends State<UserDrawer> {
  int currentIndex = -1;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserDrawerController>(
      init: UserDrawerController(),
      builder: (UserDrawerController con) => GestureDetector(
        onTap: () {
          con.closeDrawer();
        },
        child: Stack(
          children: [
            Scaffold(
              resizeToAvoidBottomInset: false,
              backgroundColor: MyColors.primary,
              body: Stack(
                children: [
                  Directionality(
                    textDirection: appLanguage == 'en'
                        ? TextDirection.ltr
                        : TextDirection.rtl,
                    child: ZoomDrawer(
                      disableDragGesture: true,
                      controller: con.zoomDrawerController,
                      menuScreen: DrawerScreen(setIndex: (index) {
                        setState(() {
                          currentIndex = index;
                          con.open = false;
                        });
                      }),
                      mainScreen: const UserHome(),
                      borderRadius: 30,
                      showShadow: true,
                      angle: -10,
                      slideWidth: 290,
                      shadowLayer1Color: Colors.transparent,
                      shadowLayer2Color: Colors.grey.shade100,
                      menuBackgroundColor: Colors.transparent,
                    ),
                  ),

                  // ================= HEADER (UI SAME, DATA REAL) =================
                  con.open
                      ? Positioned.fill(
                          child: Directionality(
                          textDirection: TextDirection.ltr,
                          child: SafeArea(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 18.0),
                                    child: GestureDetector(
                                      onTap: () =>
                                          Get.find<UserDrawerController>()
                                              .closeDrawer(),
                                      child: CircleAvatar(
                                        radius: 2.5.h,
                                        backgroundColor: MyColors.white,
                                        child: Container(
                                          width: 5.2.h,
                                          height: 5.2.h,
                                          alignment: Alignment.center,
                                          child: Icon(
                                            Remix.arrow_left_s_line,
                                            size: 3.0.h,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 1.h),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12.0),
                                    child: Obx(() {
                                      final user =
                                          AuthController.to.appUser.value;

                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          currentUser1 != null &&
                                                  currentUser1!.imageUrl != ""
                                              ? ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          100),
                                                  child: FancyShimmerImage(
                                                      imageUrl: currentUser1!
                                                              .imageUrl ??
                                                          "",
                                                      width: 6.h,
                                                      height: 6.h),
                                                )
                                              : Image.asset(
                                                  "assets/icons/dp.png",
                                                  height: 6.h),
                                          SizedBox(height: 2.h),
                                          text_widget(
                                            "Hey, ${currentUser1!.name} 👋".tr,
                                            color: MyColors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          SizedBox(height: 1.h),
                                          text_widget(
                                            user?.name ?? "",
                                            color: MyColors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ],
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ))
                      : const SizedBox(),

                  // ================= SIGN OUT =================
                  con.open
                      ? Positioned.fill(
                          child: Align(
                          alignment: Alignment.bottomLeft,
                          child: SafeArea(
                            bottom: false,
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Get.find<UserDrawerController>()
                                          .closeDrawer();
                                      AuthController.to.logout();
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 30.0, vertical: 8),
                                      margin: const EdgeInsets.all(18.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(80),
                                        border: Border.all(
                                          color: MyColors.white,
                                        ),
                                      ),
                                      child: text_widget(
                                        "Sign Out".tr,
                                        color: MyColors.white,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ))
                      : const SizedBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= MENU (UNCHANGED) =================

class DrawerScreen extends StatefulWidget {
  final ValueSetter setIndex;
  const DrawerScreen({super.key, required this.setIndex});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserDrawerController>(
      init: UserDrawerController(),
      builder: (UserDrawerController con) => Scaffold(
        backgroundColor: Colors.transparent,
        body: Directionality(
          textDirection: TextDirection.ltr,
          child: Stack(children: [
            Positioned.fill(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  height: 75.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Center(
                          child: SizedBox(
                            width: 47.w,
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(vertical: 80),
                              itemCount: titles.length,
                              itemBuilder: (context, index) => InkWell(
                                onTap: () {
                                  con.closeDrawer();
                                  if (index == 1) Get.to(const MyBookings());
                                  if (index == 2) {
                                    Get.to(const NotificationPage());
                                  }
                                  if (index == 3) {
                                    Get.to(const ChangePassword());
                                  }
                                  if (index == 4) Get.to(const MyReviewPage());
                                  if (index == 5) Get.to(const ContactUsPage());
                                  if (index == 6) Get.to(const PrivacyPage());
                                  if (index == 7) {
                                    Get.to(const TermsConditionPage());
                                  }
                                  if (index == 8) {
                                    Get.to(const EditProfileUser());
                                  }
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Container(
                                    height: 4.5.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Row(
                                      children: [
                                        SizedBox(width: 1.w),
                                        appLanguage == 'en'
                                            ? Image.asset(
                                                images[index],
                                                height: 2.4.h,
                                                width: 2.4.h,
                                                color: MyColors.white,
                                              )
                                            : const SizedBox(),
                                        appLanguage == 'en'
                                            ? SizedBox(width: 3.w)
                                            : const SizedBox(),
                                        Text(
                                          titles[index].tr,
                                          style: GoogleFonts.plusJakartaSans(
                                            color: MyColors.white,
                                            fontSize: 14.6.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        appLanguage != 'en'
                                            ? SizedBox(width: 3.w)
                                            : const SizedBox(),
                                        appLanguage != 'en'
                                            ? Image.asset(
                                                images[index],
                                                height: 2.h,
                                                color: MyColors.white,
                                              )
                                            : const SizedBox(),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

// ================= CONTROLLER =================

class UserDrawerController extends GetxController {
  final zoomDrawerController = ZoomDrawerController();
  bool open = false;

  void toggleDrawer() {
    Timer(const Duration(microseconds: 30), () {
      open = true;
      update();
    });
    zoomDrawerController.toggle?.call();
    update();
  }

  void closeDrawer() {
    Timer(const Duration(microseconds: 800), () {
      open = false;
      update();
    });
    zoomDrawerController.close?.call();
    update();
  }
}
