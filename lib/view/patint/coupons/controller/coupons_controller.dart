import 'package:get/get.dart';

class Coupon {
  final String description;
  final String endDate;         
  final String normalPrice;   
  final String discountedPrice; 

  Coupon({
    required this.description,
    required this.endDate,
    required this.normalPrice,
    required this.discountedPrice,
  });
}

class CouponsController extends GetxController {
  final coupons = <Coupon>[
    Coupon(
      description: 'Diş bakım ve temizliğinde %25 indirim',
      endDate: '21 06 2025',
      normalPrice: '2.000',
      discountedPrice: '1.500',
    ),
    Coupon(
      description: 'Diş bakım ve temizliğinde %25 indirim',
      endDate: '21 06 2025',
      normalPrice: '2.000',
      discountedPrice: '1.500',
    ),
    Coupon(
      description: 'Diş bakım ve temizliğinde %25 indirim',
      endDate: '21 06 2025',
      normalPrice: '2.000',
      discountedPrice: '1.500',
    ),
  ].obs;
}
