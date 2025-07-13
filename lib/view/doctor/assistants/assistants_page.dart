import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/doctor/assistants/controller/assistants_controller.dart';
import 'package:dental_clinic/view/doctor/assistants/widgets/add_assistant_button.dart';
import 'package:dental_clinic/view/doctor/assistants/widgets/assistants_list.dart';
import 'package:dental_clinic/view/doctor/assistants/widgets/assistants_search_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class AssistantsPage extends StatelessWidget {
  const AssistantsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AssistantsController());
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInDown(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            title: Text('Asistanlar', style: AppTextStyles.header),
            iconTheme: const IconThemeData(color: AppColors.whiteFFFFFF),
            centerTitle: true,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Column(
          children: [
            const AssistantsSearchField(),
            const SizedBox(height: 18),
            AddAssistantButton(
              onPressed: () {
                Get.toNamed(AppRoutes.add_asistan);
              },
            ),
            const SizedBox(height: 18),
            Expanded(child: const AssistantsList()),
          ],
        ),
      ),
    );
  }
}
