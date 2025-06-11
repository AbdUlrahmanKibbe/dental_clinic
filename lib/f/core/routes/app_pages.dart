import 'package:car_parts_store/f/core/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:car_parts_store/f/home/presentation/bindings/home_binding.dart';
import 'package:car_parts_store/f/home/presentation/pages/home_page.dart';
import 'package:car_parts_store/f/doctor/presentation/bindings/doctor_binding.dart';
import 'package:car_parts_store/f/doctor/presentation/pages/doctor_page.dart';
import 'package:car_parts_store/f/notification/presentation/bindings/notification_binding.dart';
import 'package:car_parts_store/f/notification/presentation/pages/notification_page.dart';
// import 'package:car_parts_store/f/profile_menu/presentation/bindings/profile_menu_binding.dart';
// import 'package:car_parts_store/f/profile_menu/presentation/pages/profile_menu_page.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
  GetPage(
      name: AppRoutes.doctor,
      page: () => const DoctorPage(),
      binding: BindingsBuilder(() {
        HomeBinding().dependencies();
        DoctorBinding().dependencies();
      }),
    ),
    GetPage(
      name: AppRoutes.notification,
      page: () => const NotificationPage(),
      binding: NotificationBinding(),
    ),
    // GetPage(
    //   name: AppRoutes.profile,
    //   page: () => const ProfileMenuPage(),
    //   binding: ProfileMenuBinding(),
    // ),
  ];
}
