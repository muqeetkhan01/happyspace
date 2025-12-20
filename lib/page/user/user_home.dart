import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/controller/auth_controller.dart';
import 'package:happyspace/page/service_provider/notification_page.dart';
import 'package:happyspace/page/user/drawer_screen.dart';
import 'package:happyspace/page/user/service_view.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/txt_field.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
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
                            DiamondMenuIcon(
                              icon: Icons.menu,
                              clr: Colors.white,
                              clr1: MyColors.primary,
                              onPressed: () {
                                Get.find<UserDrawerController>().toggleDrawer();
                              },
                            ),
                            const Spacer(),

                            onPress(
                                ontap: () {
                                  Get.to(const NotificationPage());
                                },
                                child: Image.asset("assets/icons/bell.png",
                                    height: 2.5.h)),
                            SizedBox(width: 2.w),
                            currentUser1 != null && currentUser1!.imageUrl != ""
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(100),
                                    child: FancyShimmerImage(
                                        imageUrl: currentUser1!.imageUrl ?? "",
                                        width: 5.h,
                                        height: 5.h),
                                  )
                                : Image.asset("assets/icons/dp.png",
                                    height: 5.h),
                            // SizedBox(width: 2.w,),
                            // Image.asset("assets/icons/setting.png",height: 2.5.h,),
                          ],
                        ),
                        SizedBox(height: 1.h),
                        text_widget(
                          "Hello  ${currentUser1!.name},",
                          color: Colors.white,
                          fontSize: 15.6.sp,
                        ),
                        SizedBox(height: 1.h),
                        text_widget(
                          "What service do you need ?",
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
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
                              Row(
                                children: [
                                  Expanded(
                                    child: onPress(
                                      ontap: () {
                                        setState(() {
                                          selectedIndex = 0;
                                        });
                                      },
                                      child: Column(
                                        children: [
                                          text_widget(
                                            "Service",
                                            color: selectedIndex == 0
                                                ? MyColors.primary
                                                : Colors.black,
                                            fontSize: 15.5.sp,
                                            fontWeight: selectedIndex == 0
                                                ? FontWeight.w600
                                                : FontWeight.w400,
                                          ),
                                          SizedBox(height: 1.h),
                                          Container(
                                            height: 0.2.h,
                                            color: selectedIndex == 0
                                                ? MyColors.primary
                                                : Colors.transparent,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: onPress(
                                      ontap: () {
                                        setState(() {
                                          selectedIndex = 1;
                                        });
                                      },
                                      child: Column(
                                        children: [
                                          text_widget(
                                            "Online Service",
                                            color: selectedIndex == 1
                                                ? MyColors.primary
                                                : Colors.black,
                                            fontSize: 15.5.sp,
                                            fontWeight: selectedIndex == 1
                                                ? FontWeight.w600
                                                : FontWeight.w400,
                                          ),
                                          SizedBox(height: 1.h),
                                          Container(
                                            height: 0.2.h,
                                            color: selectedIndex == 1
                                                ? MyColors.primary
                                                : Colors.transparent,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 2.h),
                              textFieldWithPrefixSuffuxIconAndHintText(
                                'Search...',
                                isEmail: true,

                                fillColor: Colors.white,
                                mainTxtColor: Colors.black,
                                radius: 40,
                                padd: 13,
                                isPrefix: true,
                                prefixIcon: "assets/icons/s1.png",
                                //bColor: MyColors.primary2,
                                hintColor: Colors.black54,

                                pColor: MyColors.primary1,
                              ),
                              SizedBox(height: 2.h),
                              SizedBox(
                                height: 57.h,
                                child: GridView.count(
                                  crossAxisCount: 2, // 3 columns
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  childAspectRatio: 1,

                                  children: List.generate(5, (index) {
                                    List imgs = [
                                      "assets/images/s1.png",
                                      "assets/images/s2.png",
                                      "assets/images/s3.png",
                                      "assets/images/s4.png",
                                      "assets/images/s5.png",
                                    ];
                                    List imgs1 = [
                                      "assets/images/os1.png",
                                      "assets/images/os2.png",
                                      "assets/images/os3.png",
                                      "assets/images/os4.png",
                                      "assets/images/os5.png",
                                    ];
                                    List txt = [
                                      "Cleaning",
                                      "Removal",
                                      "Shop & Deliver",
                                      "Furniture Assembly",
                                      "Car Transport",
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
                                                      imgs[index],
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
                                                            txt[index],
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
