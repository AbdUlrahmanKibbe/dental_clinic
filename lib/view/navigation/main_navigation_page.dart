// lib/view/navigation/main_navigation_page.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../view/appointments/appointments_page.dart';
import '../../view/home/home_page.dart';
import 'widgets/bottom_nav_bar.dart';
import 'controller/navigation_controller.dart';
import '../../view/notification/controller/notification_controller.dart';
import '../../view/notification/notification_page.dart';
import '../../view/profile/controller/profile_controller.dart';
import '../../view/profile/profile_page.dart';

class MainNavigationPage extends StatelessWidget {
  MainNavigationPage({Key? key}) : super(key: key) {
    Get.lazyPut<NotificationController>(() => NotificationController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
  }

  final List<Widget> pages =  [
    HomePage(),
    AppointmentsPage(),
    NotificationPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final navCtrl = Get.put(NavigationController());

    return Obx(() {
      return Scaffold(
        body: IndexedStack(
          index: navCtrl.currentIndex.value,
          children: pages,
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: navCtrl.currentIndex.value,
          onTap: navCtrl.changeTab,
        ),
      );
    });
  }
}
