import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class DetailTextDoctor extends StatelessWidget {
  const DetailTextDoctor({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Eksik dişler yalnızca estetik açıdan değil, çiğneme fonksiyonu ve genel ağız sağlığı açısından da önemli sorunlara yol açabilir.',
            style: TextStyle(
              fontSize: 20.sp,
              color: AppColors.text898A8D,
              height: 1.0,
            ),
            textAlign: TextAlign.start,
          ),
          SizedBox(height: 12.h),
          Text(
            'Implant tedavisi, kaybedilen dişin yerine kemik dokusuna yerleştirilen titanyum vidalar sayesinde kalıcı ve doğal bir çözüm sunar.',
            style: TextStyle(
              fontSize: 20.sp,
              color: AppColors.text898A8D,
              height: 1.0,
            ),
            textAlign: TextAlign.start,
          ),
        ],
      ),
    );
  }
}
