import 'package:car_parts_store/f/home/presentation/controllers/home_controller.dart';
import 'package:car_parts_store/f/home/presentation/widgets/specialist_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class SpecialistList extends GetView<HomeController> {
  const SpecialistList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170.h + 8.h, // تعطي شوية padding فوق وتحت لو بدك
      child: Obx(
        () => ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: controller.specialists.length,
          separatorBuilder: (_, __) => SizedBox(width: 18.w),
          itemBuilder: (_, i) {
            final s = controller.specialists[i];
            return SpecialistCard(
              imagePath: s.imagePath,
              name: s.name,
              specialty: s.specialty,
            );
          },
        ),
      ),
    );
  }
}