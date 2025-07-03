import 'package:dental_clinic/view/patint/home/controller/home_controller.dart';
import 'package:dental_clinic/view/patint/home/widgets/side_rect_clipper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomeHeader extends StatelessWidget {
  HomeHeader({Key? key}) : super(key: key);
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cutAmount = 24.w;
    final diameter = screenWidth + cutAmount * 2;

    return Obx(() {
      return SizedBox(
        width: screenWidth,
        height: diameter,
        child: OverflowBox(
          maxWidth: diameter,
          alignment: Alignment.center,
          child: ClipRect(
            clipper: SideRectClipper(cutAmount),
            child: Container(
              width: diameter,
              height: diameter,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: ClipOval(
                child: SvgPicture.asset(
                  controller.doctorImageUrl.value,
                  width: diameter,
                  height: diameter,
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
