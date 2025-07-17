import 'package:dental_clinic/view/doctor/coupons/controller/doctor_coupons_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DoctorAddCouponController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final titleCtrl = TextEditingController();
  final expiryDateCtrl = TextEditingController();
  final normalPriceCtrl = TextEditingController();
  final discountedPriceCtrl = TextEditingController();

  @override
  void onClose() {
    titleCtrl.dispose();
    expiryDateCtrl.dispose();
    normalPriceCtrl.dispose();
    discountedPriceCtrl.dispose();
    super.onClose();
  }

  Future<void> pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now.subtract(Duration(days: 365)),
      lastDate: now.add(Duration(days: 365 * 5)),
    );
    if (picked != null) {
      expiryDateCtrl.text = '${picked.day.toString().padLeft(2, '0')} '
          '${picked.month.toString().padLeft(2, '0')} '
          '${picked.year}';
    }
  }

  void addCoupon() {
    if (formKey.currentState?.validate() ?? false) {
      Get.find<DoctorCouponsController>().coupons.add({
        'title': titleCtrl.text,
        'expiryDate': expiryDateCtrl.text,
        'normalPrice': normalPriceCtrl.text,
        'discountedPrice': discountedPriceCtrl.text,
      });
      Get.back(result: {
        'title': titleCtrl.text,
        'expiryDate': expiryDateCtrl.text,
        'normalPrice': normalPriceCtrl.text,
        'discountedPrice': discountedPriceCtrl.text,
      });
    }
  }
}
