import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:happyspace/config/colors.dart';
import 'package:happyspace/page/chat/chat_page.dart';
import 'package:happyspace/widget/custom_button.dart';
import 'package:happyspace/widget/diamond.dart';
import 'package:happyspace/widget/ontap.dart';
import 'package:happyspace/widget/pop.dart';
import 'package:happyspace/widget/txt_widget.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../widget/txt_field.dart';

class VendorServiceDetail extends StatefulWidget {
  const VendorServiceDetail({super.key});

  @override
  State<VendorServiceDetail> createState() => _VendorServiceDetailState();
}

class _VendorServiceDetailState extends State<VendorServiceDetail> {
  List<String> serviceType = ["Online Service", "Offline Service"];
  List<String> onlineType = ["Online Service", "Offline Service"];
  List<String> offlineType = [
    "Cleaning",
    "Removal",
    "Shop & Deliver",
    "Furniture Assembly",
    "Car Transport",
  ];

  String category = '';
  String selectedService = '';

  bool isEdit = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: isEdit
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: gradientButton(
                        "Discard",
                        font: 16,
                        txtColor: MyColors.primary,
                        ontap: () {
                          isEdit
                              ? setState(() {
                                  isEdit = false;
                                })
                              : Get.back();
                        },
                        width: 90,
                        height: 5.5,
                        radius: BorderRadius.circular(40),
                        isColor: false,
                        clr: MyColors.white,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: gradientButton(
                        "Save Changes",
                        font: 16,
                        txtColor: MyColors.white,
                        ontap: () {},
                        width: 90,
                        height: 5.5,
                        radius: BorderRadius.circular(40),
                        isColor: true,
                        clr: MyColors.primary,
                      ),
                    )
                  ],
                ),
              )
            : const SizedBox(),
        appBar: AppBar(
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          elevation: 0,
          leadingWidth: 0,
          title: Row(
            children: [
              DiamondMenuIcon(
                icon: Remix.arrow_left_s_line,
                clr: MyColors.primary,
                clr1: MyColors.white,
                onPressed: () {
                  isEdit
                      ? setState(() {
                          isEdit = false;
                        })
                      : Get.back();
                },
              ),
              const Spacer(),
              text_widget(
                "Service Detail",
                fontSize: 19.5.sp,
                fontWeight: FontWeight.w600,
              ),
              const Spacer(),
              //  PopupMenuButton<String>(
              //       color: MyColors.white,
              //       offset: Offset(2, 40),
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadiusGeometry.circular(12)
              //       ),
              //       icon:Image.asset("assets/icons/more.png",height: 2.6.h,),
              //       onSelected: (value) {
              //         // Handle menu actions
              //       },
              //       itemBuilder: (context) => [
              //          PopupMenuItem(

              //           value: "edit", child: Row(children: [Icon(Icons.edit, color: Colors.green), SizedBox(width: 8), text_widget("Edit",fontSize: 14.sp,)])),
              //      PopupMenuDivider(),
              //          PopupMenuItem(value: "delete", child: Row(children: [Icon(Icons.delete, color: Colors.red), SizedBox(width: 8), text_widget("Delete",fontSize: 14.sp,)])),
              //       ],
              //     ),
              isEdit
                  ? const SizedBox()
                  : GestureDetector(
                      onTapDown: (TapDownDetails details) {
                        final offset = details.globalPosition;
                        showMenu(
                          context: context,
                          position: RelativeRect.fromLTRB(
                            offset.dx,
                            offset.dy,
                            0,
                            0,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          items: [
                            PopupMenuItem(
                              padding: EdgeInsets.zero,
                              child: InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                  setState(() {
                                    isEdit = true;
                                  });
                                  // Handle edit
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFFF5F8FF,
                                    ), // Light blue background
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.edit, color: Colors.blue),
                                      SizedBox(width: 10),
                                      Text(
                                        "Edit",
                                        style: TextStyle(color: Colors.blue),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            PopupMenuItem(
                              padding: EdgeInsets.zero,
                              child: InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                  Get.to(const DeleteServicePage());
                                  // Handle delete
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFFFFF3F3,
                                    ), // Light red background
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.delete, color: Colors.red),
                                      SizedBox(width: 10),
                                      Text(
                                        "Delete",
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                      child: Image.asset("assets/icons/more.png", height: 24),
                    ),

              SizedBox(width: 2.w),
            ],
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            SizedBox(height: 3.h),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22.0,
                    vertical: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 37.h,
                        child: GridView.count(
                          crossAxisCount: 2, // 3 columns
                          crossAxisSpacing: 8,
                          padding: const EdgeInsets.all(0),
                          mainAxisSpacing: 8,
                          childAspectRatio: 1.2,

                          children: List.generate(4, (index) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Stack(
                                children: [
                                  Image.asset(
                                    "assets/images/img.png",
                                    fit: BoxFit.cover,
                                    height: Get.height,
                                    width: Get.width,
                                  ),
                                  isEdit
                                      ? Positioned.fill(
                                          child: Align(
                                          alignment: Alignment.topRight,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Image.asset(
                                              "assets/images/del.png",
                                              height: 2.8.h,
                                            ),
                                          ),
                                        ))
                                      : const SizedBox(),
                                ],
                              ),
                            );
                          }),
                        ),
                      ),
                      // SizedBox(height: 2.h),
                      text_widget(
                        "Name",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      SizedBox(height: 0.8.h),
                      textFieldWithPrefixSuffuxIconAndHintText(
                        "John Doe",
                        bColor: Colors.transparent,
                        isSuffix: isEdit,
                        suffixIcon: "assets/icons/pen.png",
                        radius: 12,
                        hintColor: const Color(0xff6B6B6B),
                        fillColor: const Color(0xffF8F8F8),
                      ),
                      SizedBox(height: 2.h),
                      text_widget(
                        "Service Description",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      SizedBox(height: 0.8.h),
                      textFieldWithPrefixSuffuxIconAndHintText(
                        "Johndeogh@gmail.com",
                        bColor: Colors.transparent,
                        // isSuffix: isEdit,
                        line: 5,
                        suffixIcon: "assets/icons/pen.png",

                        radius: 12,
                        hintColor: const Color(0xff6B6B6B),
                        fillColor: const Color(0xffF8F8F8),
                      ),
                      SizedBox(height: 2.h),
                      text_widget(
                        "Price",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      SizedBox(height: 0.8.h),
                      textFieldWithPrefixSuffuxIconAndHintText(
                        "\$45",
                        bColor: Colors.transparent,
                        isSuffix: isEdit,
                        suffixIcon: "assets/icons/pen.png",
                        radius: 12,
                        hintColor: const Color(0xff6B6B6B),
                        fillColor: const Color(0xffF8F8F8),
                      ),

                      SizedBox(height: 2.h),
                      text_widget(
                        "Select Service Type",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      SizedBox(height: 0.8.h),
                      DropdownButtonHideUnderline(
                        child: DropdownButton2<String>(
                          isExpanded: true,

                          hint: Text(
                            category != '' ? category : "Select Service Type",
                            style: GoogleFonts.workSans(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF676767),
                            ),
                          ),
                          items: serviceType
                              .map(
                                (String item) => DropdownMenuItem<String>(
                                  // enabled: widget.isEdit,
                                  value: item,
                                  child: Text(
                                    item,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 14.sp,
                                      color: MyColors.black,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                          // value:  con.vehicleModel.category,
                          onChanged: (String? value) {
                            isEdit
                                ? setState(() {
                                    category = value!;
                                  })
                                : null;
                            setState(() {});
                          },

                          buttonStyleData: ButtonStyleData(
                            decoration: BoxDecoration(
                              color: const Color(0xffF8F8F8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            height: 6.5.h,
                            width: 100.w,
                          ),
                          dropdownStyleData: DropdownStyleData(
                            elevation: 0,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: Colors.white,
                            ),
                          ),
                          iconStyleData: IconStyleData(
                            icon: Icon(Remix.arrow_down_s_line, size: 3.4.h),
                          ),
                          menuItemStyleData: const MenuItemStyleData(
                            height: 40,
                          ),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      text_widget(
                        "Select Service Category",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      SizedBox(height: 0.8.h),
                      DropdownButtonHideUnderline(
                        child: DropdownButton2<String>(
                          isExpanded: true,

                          hint: Text(
                            selectedService != ''
                                ? selectedService
                                : "Select Service Category",
                            style: GoogleFonts.workSans(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF676767),
                            ),
                          ),
                          items: category.contains("online")
                              ? onlineType
                                  .map(
                                    (String item) => DropdownMenuItem<String>(
                                      // enabled: widget.isEdit,
                                      value: item,
                                      child: Text(
                                        item,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 14.sp,
                                          color: MyColors.black,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList()
                              : offlineType
                                  .map(
                                    (String item) => DropdownMenuItem<String>(
                                      // enabled: widget.isEdit,
                                      value: item,
                                      child: Text(
                                        item,
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: 14.sp,
                                          color: MyColors.black,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                          // value:  con.vehicleModel.category,
                          onChanged: (String? value) {
                            isEdit
                                ? setState(() {
                                    selectedService = value!;
                                  })
                                : null;
                            setState(() {});
                          },

                          buttonStyleData: ButtonStyleData(
                            decoration: BoxDecoration(
                              color: const Color(0xffF8F8F8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            height: 6.5.h,
                            width: 100.w,
                          ),
                          dropdownStyleData: DropdownStyleData(
                            elevation: 0,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: Colors.white,
                            ),
                          ),
                          iconStyleData: IconStyleData(
                            icon: Icon(Remix.arrow_down_s_line, size: 3.4.h),
                          ),
                          menuItemStyleData: const MenuItemStyleData(
                            height: 40,
                          ),
                        ),
                      ),

                      SizedBox(height: 7.h),
                      SizedBox(height: 13.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
