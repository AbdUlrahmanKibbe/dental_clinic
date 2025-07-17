import 'package:get/get.dart';

class DoctorCouponsController extends GetxController {
  final coupons = <Map<String, String>>[].obs;

  @override
  void onInit() {
    super.onInit();
    coupons.addAll([
      {
        'title': 'Diş bakım ve temizliğinde %25 indirim',
        'expiryDate': '21 06 2025',
        'normalPrice': '2.000',
        'discountedPrice': '1.500',
      },
      {
        'title': 'Diş bakım ve temizliğinde %25 indirim',
        'expiryDate': '21 06 2025',
        'normalPrice': '2.000',
        'discountedPrice': '1.500',
      },
      {
        'title': 'Diş bakım ve temizliğinde %25 indirim',
        'expiryDate': '21 06 2025',
        'normalPrice': '2.000',
        'discountedPrice': '1.500',
      },
    ]);
  }

  void removeCoupon(int index) {
    coupons.removeAt(index);
  }
}
