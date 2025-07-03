import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import '../controller/appointment_create_controller.dart';

class DaysSelector extends StatelessWidget {
  const DaysSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AppointmentCreateController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hangi Günler',
          style: AppTextStyles.body.copyWith(color: AppColors.darkGray),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showDaysDialog(context, ctrl),
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Color(0xFFD1D5DB)),
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_view_week,
                  color: AppColors.textA6A3B8,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Obx(() {
                    final days = ctrl.selectedDays;
                    final text =
                        days.isEmpty ? 'Hangi Günler' : days.join(', ');
                    return Text(text, style: AppTextStyles.inputHint);
                  }),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showDaysDialog(BuildContext context, AppointmentCreateController ctrl) {
    final allDays = [
      'Pazartesi',
      'Salı',
      'Çarşamba',
      'Perşembe',
      'Cuma',
      'Cumartesi',
      'Pazar',
    ];

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Gün Seç'),
          content: Obx(
            () => Column(
              mainAxisSize: MainAxisSize.min,
              children:
                  allDays.map((day) {
                    final isSelected = ctrl.selectedDays.contains(day);
                    return CheckboxListTile(
                      title: Text(day),
                      value: isSelected,
                      onChanged: (_) => ctrl.toggleDay(day),
                      controlAffinity: ListTileControlAffinity.leading,
                    );
                  }).toList(),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Get.back(), child: const Text('Tamam')),
          ],
        );
      },
    );
  }
}
