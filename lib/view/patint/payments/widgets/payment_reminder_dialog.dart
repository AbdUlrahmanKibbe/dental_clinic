import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class PaymentReminderDialog extends StatelessWidget {
  const PaymentReminderDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        width: 343,
        padding: const EdgeInsets.all(16),
        decoration: ShapeDecoration(
          color: AppColors.whiteFFFFFF,
          shadows: const [
            BoxShadow(
              color: Color(0x051C1917),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
            BoxShadow(
              color: Color(0x071C1917),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: SvgPicture.asset(
                'assets/icons/payment_success_icon.svg',
                width: 100,
                height: 100,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Bir sonraki randevunuzda\nyanınızda getirmeyi unutmayın',
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(
                fontSize: 24,
                color: AppColors.textPrimary,
                letterSpacing: -0.29,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Tamam',
                  style: AppTextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 16,
                    letterSpacing: -0.11,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
