
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final name = 'Mustafa Erşahan'.obs;

  final menuItems = <Map<String, String>>[
    {'title': 'Randevularım', 'icon': 'assets/icons/ic_document.svg'},
    {'title': 'Kuponlar', 'icon': 'assets/icons/ic_voucher.svg'},
    {'title': 'Güvenlik ve Gizlilik', 'icon': 'assets/icons/lock-closed.svg'},
    {'title': 'Diller', 'icon': 'assets/icons/ic_language1.svg'},
    {'title': 'Oral Diagnoz', 'icon': 'assets/icons/ic_location_pin.svg'},
    {'title': 'Galeri', 'icon': 'assets/icons/ic_galeri.svg'},
    {'title': 'Ödemeler', 'icon': 'assets/icons/ic_clinic_calendar.svg'},


    {'title': 'Destek', 'icon': 'assets/icons/ic_support.svg'},
    {'title': 'Çıkış Yap', 'icon': 'assets/icons/ic_logout.svg'},
    

    
  ].obs;
}
