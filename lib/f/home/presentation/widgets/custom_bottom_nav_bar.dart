import 'package:car_parts_store/f/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:car_parts_store/f/core/constants/app_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({Key? key}) : super(key: key);

  final List<String> icons = const [
    'assets/icons/ic_home.svg',
    'assets/icons/ic_schedule.svg',
    'assets/icons/ic_notification.svg',
    'assets/icons/ic_documents.svg',
  ];

  @override
  Widget build(BuildContext context) {
    final currentRoute = Get.currentRoute;
    final routeToIndex = {
      AppRoutes.home: 0,
      AppRoutes.doctor: 1,
      AppRoutes.notification: 2,
      // AppRoutes.profile: 3,
    };
    final currentIndex = routeToIndex[currentRoute] ?? 0;

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (idx) {
        switch (idx) {
          case 0:
            if (currentRoute != AppRoutes.home) Get.offNamed(AppRoutes.home);
            break;
          case 1:
            if (currentRoute != AppRoutes.doctor) Get.offNamed(AppRoutes.doctor);
            break;
          case 2:
            if (currentRoute != AppRoutes.notification) Get.offNamed(AppRoutes.notification);
            break;
          // case 3:
          //   if (currentRoute != AppRoutes.profile) Get.offNamed(AppRoutes.profile);
          //   break;
        }
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.iconColor,
      unselectedItemColor: AppColors.iconColor,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      backgroundColor: Colors.white,
      items: List.generate(icons.length, (index) {
        final isSelected = index == currentIndex;
        return BottomNavigationBarItem(
          label: '',
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.selectedBg : Colors.transparent,
              borderRadius: BorderRadius.circular(7),
            ),
            child: SvgPicture.asset(
              icons[index],
              color: AppColors.iconColor,
              width: 22,
              height: 22,
            ),
          ),
        );
      }),
    );
  }
}
