import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/controller/auth_controller.dart';
import 'package:happyspace/page/chat/inbox_page.dart';
import 'package:happyspace/page/service_provider/add_service.dart';
import 'package:happyspace/page/service_provider/complete_word.dart';
import 'package:happyspace/page/service_provider/vendor_services.dart';
import 'package:happyspace/page/user/quick_notification.dart';
import 'package:happyspace/page/user/service_view.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class VendorHome extends StatefulWidget {
  const VendorHome({super.key});

  @override
  State<VendorHome> createState() => _VendorHomeState();
}

class _VendorHomeState extends State<VendorHome> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        body: Stack(
          children: [
            Container(decoration: BoxDecoration(color: MyColors.primary)),
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // text_widget(
                                //   "Hello ${currentUser1!.name},",
                                //   color: Colors.white,
                                //   fontSize: 15.6.sp,
                                // ),
                                // SizedBox(height: 1.h),
                                text_widget(
                                  "Hey, 👋  ${currentUser1!.name}",
                                  color: Colors.white,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ],
                            ),
                            const Spacer(),
                            InkWell(
                              onTap: () {
                                // Get.find<UserDrawerController>().closeDrawer();
                                AuthController.to.logout();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0, vertical: 8),
                                // margin: const EdgeInsets.all(18.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(80),
                                  border: Border.all(
                                    color: MyColors.white,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.logout_outlined,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 2.w),
                            currentUser1 != null &&
                                    currentUser1!.imageUrl != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(100),
                                    child: FancyShimmerImage(
                                      imageUrl: currentUser1!.imageUrl ?? "",
                                      height: 5.h,
                                      width: 5.h,
                                    ),
                                  )
                                : Image.asset("assets/icons/dp.png",
                                    height: 5.h),
                            // SizedBox(width: 2.w,),
                            // Image.asset("assets/icons/setting.png",height: 2.5.h,),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 22.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 4.h),
                              SizedBox(
                                height: 47.h,
                                child: GridView.count(
                                  crossAxisCount: 2, // 3 columns
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  childAspectRatio: 0.9,

                                  children: List.generate(4, (index) {
                                    List imgs = [
                                      "assets/icons/v1.png",
                                      "assets/icons/v2.png",
                                      "assets/icons/v3.png",
                                      "assets/icons/v4.png",
                                    ];
                                    List imgs1 = [
                                      "assets/images/os1.png",
                                      "assets/images/os2.png",
                                      "assets/images/os3.png",
                                      "assets/images/os4.png",
                                      "assets/images/os5.png",
                                    ];
                                    List txt = [
                                      "All Service",
                                      "Add Service",
                                      "Messages",
                                      "Completed Work",
                                      // "Car Transport",
                                    ];
                                    List txt1 = [
                                      "Logo Maker",
                                      "Web Design",
                                      "App Development",
                                      "SEO",
                                      "Q&A",
                                    ];
                                    return selectedIndex == 0
                                        ? onPress(
                                            ontap: () {
                                              index == 2
                                                  ? Get.to(
                                                      const InboxPageMobile1())
                                                  : index == 0
                                                      ? Get.to(
                                                          const VendorServices())
                                                      : index == 1
                                                          ? Get.to(
                                                              const AddService())
                                                          : Get.to(
                                                              const CompleteWorkPage());
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xffF8F8F8),
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Column(
                                                  children: [
                                                    const Spacer(),
                                                    Image.asset(
                                                      imgs[index],
                                                      height: 12.h,
                                                    ),
                                                    const Spacer(),
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Spacer(),
                                                          text_widget(
                                                            txt[index],
                                                            fontSize: 14.6.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                          const Spacer(),
                                                        ],
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          )
                                        : onPress(
                                            ontap: () {
                                              Get.to(
                                                ServiceView(title: txt[index]),
                                              );
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xffF8F8F8),
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Column(
                                                  children: [
                                                    Image.asset(
                                                      imgs1[index],
                                                      height: 12.h,
                                                    ),
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Spacer(),
                                                          text_widget(
                                                            txt1[index],
                                                            fontSize: 14.6.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                          const Spacer(),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                  }),
                                ),
                              ),
                              SizedBox(height: 3.h),
                              Row(
                                children: [
                                  text_widget(
                                    "Quick Notifications",
                                    fontWeight: FontWeight.w600,
                                  ),
                                  const Spacer(),
                                  onPress(
                                    ontap: () {
                                      Get.to(const QuickNotificationPage());
                                    },
                                    child: text_widget(
                                      "See All",
                                      fontWeight: FontWeight.w600,
                                      color: MyColors.primary,
                                      fontSize: 13.sp,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 3.h),
                              ...List.generate(4, (index) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 14.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xffF8F8F8),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(14.0),
                                      child: Row(
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/icons/user1.png",
                                                    height: 1.9.h,
                                                  ),
                                                  SizedBox(width: 3.w),
                                                  text_widget(
                                                    "Customer Name",
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 13.sp,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 2.h),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/icons/time.png",
                                                    height: 1.8.h,
                                                    color: Colors.black,
                                                  ),
                                                  SizedBox(width: 3.w),
                                                  text_widget(
                                                    "24 July, 2hr",
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 13.sp,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          const Spacer(),
                                          Image.asset(
                                            "assets/icons/arr.png",
                                            height: 3.h,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }),
                              SizedBox(height: 13.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
