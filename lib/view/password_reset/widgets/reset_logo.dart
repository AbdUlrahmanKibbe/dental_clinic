import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetLogo extends StatelessWidget {
  const ResetLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/images/logo2.svg', 
      width: 50.w,
      height: 50.h,
    );
  }
}
