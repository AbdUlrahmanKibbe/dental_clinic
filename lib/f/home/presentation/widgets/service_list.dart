import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import 'service_item.dart';

class ServiceList extends GetView<HomeController> {
  const ServiceList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: controller.services.map((svc) {
              return Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: ServiceItem(
                  iconPath: svc.iconPath,
                  title: svc.title,
                ),
              );
            }).toList(),
          ),
        ));
  }
}