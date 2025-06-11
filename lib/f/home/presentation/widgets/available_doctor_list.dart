import 'package:car_parts_store/f/home/presentation/controllers/home_controller.dart';
import 'package:car_parts_store/f/home/presentation/widgets/available_doctor_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class AvailableDoctorList extends GetView<HomeController> {
  const AvailableDoctorList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 152.h, // ارتفاع الكارد + شوية padding
      child: Obx(
        () => ListView(
          scrollDirection: Axis.horizontal,
          children:
              controller.doctors.map((d) {
                return AvailableDoctorCard(
                  title: d.title,
                  name: d.name,
                  dateRange: d.dateRange,
                  imagePath: d.imagePath,
                  onBook: controller.onBookNowPressed,
                );
              }).toList(),
        ),
      ),
    );
  }
}