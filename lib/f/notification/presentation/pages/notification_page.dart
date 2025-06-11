import 'package:car_parts_store/f/home/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../controllers/notification_controller.dart';
import '../widgets/notification_list.dart';

class NotificationPage extends GetView<NotificationController> {
  const NotificationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          'Notification',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.whiteFFFFFF,
          ),
        ),
        leading: BackButton(color: AppColors.white),
        centerTitle: true,
      ),
      body: SafeArea(child: NotificationList()),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
