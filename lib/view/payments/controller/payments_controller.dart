import 'package:get/get.dart';

class PaymentsController extends GetxController {
  final totalDebt = 24000.obs;
  final showPending = true.obs;

  void showPendingPayments() => showPending.value = true;
  void showHistoryPayments() => showPending.value = false;
}
