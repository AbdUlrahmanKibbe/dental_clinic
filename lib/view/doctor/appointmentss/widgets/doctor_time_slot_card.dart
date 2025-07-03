import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class DoctorTimeSlotCard extends StatelessWidget {
  final String time;
  final String patient;

  const DoctorTimeSlotCard({required this.time, this.patient = '', super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: ShapeDecoration(
        color: AppColors.background,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 102,
              height: 33,
              decoration: const ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  time,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.textA6A3B8,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Nunito',
                    height: 0.14,
                    letterSpacing: -0.24,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                patient,
                style: const TextStyle(
                  color: AppColors.darkGray, 
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
