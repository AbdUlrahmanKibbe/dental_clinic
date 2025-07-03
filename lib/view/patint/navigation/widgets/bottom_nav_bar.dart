import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const BottomNavBar({
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });

  static const _icons = [
    'assets/icons/ic_home.svg',
    'assets/icons/ic_schedule.svg',
    'assets/icons/ic_notification.svg',
    'assets/icons/ic_documents.svg',
  ];

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedItemColor: AppColors.iconColor,
      unselectedItemColor: AppColors.iconColor,
      items: List.generate(_icons.length, (idx) {
        final isSelected = idx == currentIndex;
        return BottomNavigationBarItem(
          label: '',
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.selectedBg : Colors.transparent,
              borderRadius: BorderRadius.circular(7),
            ),
            child: SvgPicture.asset(
              _icons[idx],
              color:isSelected ? AppColors.white : AppColors.iconColor,
              width: 22,
              height: 22,
            ),
          ),
        );
      }),
    );
  }
}
