import 'package:get/get.dart';

class PaymentsController extends GetxController {
  var totalDebt = 4000.obs;
  var showPending = true.obs;
  var isContainerPressed = false.obs;

  void showPendingPayments() => showPending.value = true;
  void showHistoryPayments() => showPending.value = false;
  void toggleContainerPressed() =>
      isContainerPressed.value = !isContainerPressed.value;
}
