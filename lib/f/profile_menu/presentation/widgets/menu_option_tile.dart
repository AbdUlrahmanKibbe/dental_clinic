// lib/f/profile_menu/presentation/widgets/menu_option_tile.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:car_parts_store/f/core/constants/app_colors.dart';
import '../../data/models/menu_option_model.dart';

class MenuOptionTile extends StatelessWidget {
  final MenuOptionModel option;
  const MenuOptionTile({Key? key, required this.option}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget? trailing;
    if (option.trailing != null) {
      trailing = ConstrainedBox(
        constraints: BoxConstraints.tightFor(width: 50.w, height: 30.h),
        child: Center(child: option.trailing!),
      );
    }

    return ListTile(
      onTap: option.onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      leading: SvgPicture.asset(
        option.iconPath,
        width: 24.r,
        height: 24.r,
        color: AppColors.iconColor,
      ),
      title: Text(
        option.title,
        style: TextStyle(fontSize: 14.sp),
      ),
      subtitle: option.subtitle != null
          ? Text(
              option.subtitle!,
              style: TextStyle(fontSize: 12.sp, color: AppColors.textA6A3B8),
            )
          : null,
      trailing: trailing,
    );
  }
}
