
import 'package:dental_clinic/view/doctor/home/doctor_home_page.dart';
import 'package:dental_clinic/view/patint/home/home_page.dart';
import 'package:dental_clinic/view/patint/notification/controller/notification_controller.dart';
import 'package:dental_clinic/view/patint/notification/notification_page.dart';
import 'package:dental_clinic/view/patint/profile/controller/profile_controller.dart';
import 'package:dental_clinic/view/patint/profile/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/bottom_nav_bar.dart';
import 'controller/navigation_controller.dart';

class MainNavigationPage extends StatelessWidget {
  MainNavigationPage({super.key}) {
    Get.lazyPut<NotificationController>(() => NotificationController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
  }

  final List<Widget> pages =  [
    HomePage(),
        DoctorHomePage(),
    // AppointmentsPage(),
    NotificationPage(),
    ProfilePage(),
  ];

   @override
  Widget build(BuildContext context) {
    final navCtrl = Get.put(NavigationController());

    return Obx(() {
      final tab = navCtrl.currentIndex.value;

      return Scaffold(
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, anim) =>
              FadeTransition(opacity: anim, child: child),
          child: IndexedStack(
            key: ValueKey<int>(tab),
            index: tab,
            children: pages,
          ),
        ),

        bottomNavigationBar: BottomNavBar(
          currentIndex: tab,
          onTap: navCtrl.changeTab,
        ),
      );
    });
  }
}
