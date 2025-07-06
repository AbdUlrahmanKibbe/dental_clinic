// lib/view/doctor/assistants/widgets/assistants_list.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/assistants_controller.dart';
import 'assistant_list_item.dart';

class AssistantsList extends StatelessWidget {
  const AssistantsList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AssistantsController>();
    return Obx(() {
      if (ctrl.filtered.isEmpty) {
        return const Center(child: Text('Asistan bulunamadı'));
      }
      return ListView.builder(
        itemCount: ctrl.filtered.length,
        itemBuilder: (ctx, i) {
          final a = ctrl.filtered[i];
          return AssistantListItem(
            index: i,
            name: a['name']!,
            avatar: a['avatar']!,
            onTap: () {
              // مثال: تحرير أو عرض تفاصيل
            },
          );
        },
      );
    });
  }
}
