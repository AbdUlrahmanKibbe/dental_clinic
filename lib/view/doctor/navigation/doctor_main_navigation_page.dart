import 'package:dental_clinic/view/doctor/navigation/controller/navigation_controller.dart';
import 'package:dental_clinic/view/doctor/navigation/widget/doctor_bottom_nav_bar.dart';
import 'package:dental_clinic/view/patint/notification/controller/notification_controller.dart';
import 'package:dental_clinic/view/patint/notification/notification_page.dart';
import 'package:dental_clinic/view/patint/supports/supports_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/view/doctor/home/doctor_home_page.dart';

class DoctorMainNavigationPage extends StatelessWidget {
  DoctorMainNavigationPage({super.key}) {
    // تسجيل الكنترولرات
    Get.lazyPut(() => NotificationController(), fenix: true);
    Get.put(DoctorNavigationController());
  }

  final List<Widget> pages = [
    DoctorHomePage(),
    const SupportsPage(customHeader: true),
    NotificationPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final navCtrl = Get.find<DoctorNavigationController>();

    return Obx(() {
      final tab = navCtrl.currentIndex.value;

      return Scaffold(
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeInOut,
          child: KeyedSubtree(
            key: ValueKey(tab),
            child: pages[tab],
          ),
        ),
        bottomNavigationBar: DoctorBottomNavBar(
          currentIndex: tab,
          onTap: navCtrl.changeTab,
        ),
      );
    });
  }
}
