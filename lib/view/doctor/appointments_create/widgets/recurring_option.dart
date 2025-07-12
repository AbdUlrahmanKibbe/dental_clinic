import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class RecurringOption extends StatefulWidget {
  const RecurringOption({super.key});

  @override
  State<RecurringOption> createState() => _RecurringOptionState();
}

class _RecurringOptionState extends State<RecurringOption> {
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selected = !selected;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: ShapeDecoration(
          color: selected ? AppColors.selectedBg : Colors.white,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: selected ? AppColors.primary : const Color(0xFFD1D5DB),
            ),
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'YENILEYEN RANDEVU',
                style: AppTextStyles.body.copyWith(
                  color: selected ? AppColors.white : AppColors.gray60,
                  letterSpacing: 1.2,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? AppColors.primary : const Color(0xFFD1D5DB),
                ),
              ),
              child:
                  selected
                      ? const Icon(Icons.check, size: 16, color: Colors.white)
                      : null,
            ),
          ],
        ),
      ),
    );
  }
}
