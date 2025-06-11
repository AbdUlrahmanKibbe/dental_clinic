import 'dart:ui';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScreenUtilHelper {
  static init() {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) => child!,
    );
  }
}
