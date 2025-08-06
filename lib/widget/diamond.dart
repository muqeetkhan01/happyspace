import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:happyspace/config/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'dart:math' as math;

class DiamondMenuIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final Color? clr;
  final Color? clr1;



  const DiamondMenuIcon({
    super.key,
    required this.icon,
     this.onPressed,
     this.clr,
     this.clr1,


  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: GestureDetector(
       onTap: onPressed ?? Get.back,
        child: Container(
             width: 4.5.h,
            height: 4.5.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: clr?? MyColors.primary,
          ),
          child: Container(
            width: 4.h,
            height: 4.h,
            alignment: Alignment.center,
            child: 
            Transform(
  alignment: Alignment.center,
  transform: Matrix4.rotationY(Get.locale?.languageCode == 'ar' ? math.pi : 0),
  child:  Icon(icon, size: 2.6.h, color:clr1?? Colors.white),
)
           
          ),
        ),
      ),
    );
  }
}

class _HexagonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        colors: [Colors.white, Colors.grey.shade100],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    final double w = size.width;
    final double h = size.height;
    final double s = w / 2;

    final double r = w / 2;
    final centerX = w / 2;
    final centerY = h / 2;

    for (int i = 0; i < 6; i++) {
      double angle = (math.pi / 3) * i - math.pi / 6;
      double x = centerX + r * math.cos(angle);
      double y = centerY + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    canvas.drawShadow(path, Colors.black.withOpacity(0.2), 4.0, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}