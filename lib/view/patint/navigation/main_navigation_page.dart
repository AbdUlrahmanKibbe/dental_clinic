import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/view/patint/appointments/appointments_page.dart';
import 'package:dental_clinic/view/patint/home/home_page.dart';
import 'package:dental_clinic/view/patint/notification/notification_page.dart';
import 'package:dental_clinic/view/patint/profile/profile_page.dart';
import 'package:dental_clinic/view/patint/notification/controller/notification_controller.dart';
import 'package:dental_clinic/view/patint/profile/controller/profile_controller.dart';
import 'package:dental_clinic/view/patint/navigation/controller/navigation_controller.dart';
import 'package:dental_clinic/view/patint/navigation/widgets/bottom_nav_bar.dart';

class MainNavigationPage extends StatelessWidget {
  MainNavigationPage({Key? key}) : super(key: key) {
    // lazyPut لباقي الـ controllers
    Get.lazyPut<NotificationController>(() => NotificationController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);

    // هنا نقرأ قيمة الـ argument (0 أو 1) أو 0 إفتراضياً
    final initialTab = (Get.arguments is int) ? Get.arguments as int : 0;
    // ننشئ NavigationController ونهيّئ currentIndex عليه
    final navCtrl = Get.put(NavigationController());
    navCtrl.currentIndex.value = initialTab;
  }

  final List<Widget> pages = [
    HomePage(),
    AppointmentsPage(),
    NotificationPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final navCtrl = Get.find<NavigationController>();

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
