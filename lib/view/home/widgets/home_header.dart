
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controller/home_controller.dart';

class SideRectClipper extends CustomClipper<Rect> {
  final double cut; 
  SideRectClipper(this.cut);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(cut, 0, size.width - cut * 2, size.height);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Rect> oldClipper) => false;
}

class HomeHeader extends StatelessWidget {
  HomeHeader({Key? key}) : super(key: key);

  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final double diameter = 375.w;
    final double cutAmount = 8.w;

    return Obx(() {
      return Center(
        child: ClipRect(
          clipper: SideRectClipper(cutAmount),
          child: Container(
            width: diameter,
            height: diameter,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: SvgPicture.asset(
                controller.doctorImageUrl.value,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      );
    });
  }
}
