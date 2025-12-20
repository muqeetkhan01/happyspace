import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:happyspace/config/colors.dart';

import 'package:responsive_sizer/responsive_sizer.dart';
// import 'package:taha/config/colors.dart';

Widget textFieldWithPrefixSuffuxIconAndHintText(String hintText,
    {suffixIcon,
    prefixIcon,
    TextEditingController? controller,
    int line = 1,
    bool isSuffix = false,
    bool enable = true,
    bool isEmail = false,
    double? radius,
    double? padd,

    fillColor,
    bColor,
    mainTxtColor,
    pColor,
    hintColor,
    Function? ontap,
    bool isPrefix = false,
    color,
    iconColor,
    bool obsecure = false}) {
  return StatefulBuilder(
    builder: (BuildContext context, setState) {
      return TextField(
        maxLines: line,
        keyboardType: isEmail
            ? TextInputType.emailAddress
            : hintText == 'Zip Code' ||
                    hintText == 'Enter Zip Code' ||
                    hintText == 'Enter Phone Number'
                ? TextInputType.number
                : null,
        inputFormatters: hintText == 'Zip Code' || hintText == 'Enter Zip Code'
            ? [
                FilteringTextInputFormatter.digitsOnly, // Allows only numbers
                LengthLimitingTextInputFormatter(
                    5) // Limits to 6 digits (adjust as needed)
              ]
            : hintText == 'Enter Phone Number'
                ? [FilteringTextInputFormatter.digitsOnly]
                : [],
        onChanged: (value) {
          if (ontap != null) {
            ontap();
          }
        },
        enabled: enable,
        obscureText: obsecure,
        controller: controller,
        style: GoogleFonts.plusJakartaSans(
            color: mainTxtColor ?? Colors.black54, fontSize: 15.sp),
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.plusJakartaSans(
                fontSize: 13.7.sp,
                fontWeight: FontWeight.w400,
                color: hintColor ?? Colors.black54),
            contentPadding:  EdgeInsets.symmetric(vertical:padd?? 16),
            suffixIconConstraints: const BoxConstraints(),
             suffixIcon:
           isSuffix && suffixIcon.toString().contains("assets")?Padding(
               padding: const EdgeInsets.only(right:14.0),
               child: Image.asset(suffixIcon,height: 2.h,),
             ):
              isSuffix
                ? Padding(
                    padding: EdgeInsets.only(right:5.w, ),
                    child: InkWell(
                        onTap: () {
                          setState(() {
                            obsecure = !obsecure;
                          });
                        },

                        child: Icon(
                          suffixIcon ?? obsecure
                              ? Icons.visibility_off_outlined
                              : Icons.remove_red_eye_outlined,
                          size: suffixIcon == "assets/icons/edit.png" ||
       suffixIcon == "assets/icons/dap23.png"
                              ? 1.7.h
                              : 2.3.h,
                        )),
                  )
                : const SizedBox(),
            prefixIconConstraints:
                BoxConstraints(minWidth: isPrefix ? 13.w : 4.w),
            prefixIcon: isPrefix
                ? Transform.flip(
                    flipX: false,
                    child: InkWell(
                      onTap: () {},
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Image.asset(
                          prefixIcon,
                          height: prefixIcon == "assets/icons/mail.png"
                              ? 1.8.h
                              : 2.1.h,
                          color: pColor ?? Colors.black,
                        ),
                      ),
                    ),
                  )
                : const SizedBox(),
            filled: true,
            fillColor: fillColor ?? const Color(0xffF7F7F7),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 35),
                borderSide:
                    BorderSide(color: bColor ?? const Color(0xffD3DEF3), width: 1)),
            disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 35),
                borderSide:
                    BorderSide(color: bColor ?? const Color(0xffE6DCCD), width: 1)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 35),
                borderSide: BorderSide(color: MyColors.primary, width: 1))),
      );
    },
  );
}
