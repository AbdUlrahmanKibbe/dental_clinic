// import 'package:dental_clinic/view/doctor/assistants/controller/assistants_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'assistant_list_item.dart';

// class AssistantsList extends StatelessWidget {
//   const AssistantsList({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final ctrl = Get.find<AssistantsController>();
//     return Obx(() {
//       if (ctrl.filtered.isEmpty) {
//         return const Center(child: Text('Asistan bulunamadı'));
//       }
//       return ListView.builder(
//         itemCount: ctrl.filtered.length,
//         itemBuilder: (ctx, i) {
//           final a = ctrl.filtered[i];
//           return AssistantListItem(
//             index: i,
//             name: a['name']!,
//             avatar: a['avatar']!,
//             onTap: () {
//               Get.back(result: a['name']);
//             },
//           );
//         },
//       );
//     });
//   }
// }














import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/doctor/assistants/controller/assistants_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'assistant_list_item.dart';

class AssistantsList extends StatelessWidget {
  const AssistantsList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AssistantsController>();
    return Obx(() {
      final list = ctrl.filtered;
      if (list.isEmpty) return const Center(child: Text('Asistan bulunamadı'));
      return ListView.builder(
        itemCount: list.length,
        itemBuilder: (ctx, i) {
          final a = list[i];
          return AssistantListItem(
  index: i,
  name: a['name']!,
  avatar: a['avatar']!,
  onTap: () {
    final args = Get.arguments as Map<String, dynamic>?;

    // ✅ إذا جاي من صفحة AddTaskPage
    if (args != null && args['fromTaskPage'] == true) {
      Get.back(result: a['name']);
    } else {
      // ✅ فتح صفحة تفاصيل المساعد وتمرير البيانات
      Get.toNamed(AppRoutes.add_asistan, arguments: a);
    }
  },
);

        },
      );
    });
  }
}
