import 'package:get/get.dart';

class AppointmentCreateController extends GetxController {
  final Rxn<String> selectedPatient = Rxn<String>();
  final Rxn<String> selectedDuration = Rxn<String>();
  final Rxn<DateTime> selectedDate = Rxn<DateTime>();
  final description = ''.obs;
  final RxBool isRecurring = false.obs;


  // في AppointmentCreateController
void pickPatient(String patientName) {
  selectedPatient.value = patientName;
}
 

  // void pickPatient(String patientName) => selectedPatient.value = patientName;
  void pickDuration(String durationLabel) =>
      selectedDuration.value = durationLabel;
  void pickDate(DateTime date) => selectedDate.value = date;
  void setDescription(String text) => description.value = text;
  void toggleRecurring(bool v) => isRecurring.value = v;


 final RxInt frequencyWeeks = 1.obs;
  // زيادة العداد
  void increaseFrequency() => frequencyWeeks.value++;
    void decreaseFrequency() {
    if (frequencyWeeks.value > 1) {
      frequencyWeeks.value--;
    }
  }

  void createAppointment() {
    if (selectedPatient.value == null ||
        selectedDuration.value == null ||
        selectedDate.value == null) {
      return;
    }
  }

  final RxList<String> selectedDays = <String>[].obs;

  void toggleDay(String day) {
    if (selectedDays.contains(day)) {
      selectedDays.remove(day);
    } else {
      selectedDays.add(day);
    }
  }

  // عدّاد إجمالي عدد المواعيد
  final RxInt totalAppointments = 1.obs;

  void increaseTotalAppointments() => totalAppointments.value++;
  void decreaseTotalAppointments() {
    if (totalAppointments.value > 1) {
      totalAppointments.value--;
    }
  }

   /// مدة الجلسة بالدقائق؛ null يعني لم يتم اختيارها بعد
  final RxnInt selectedDurationMinutes = RxnInt();

  /// زيادة المدة 30 دقيقة
  void increaseDuration() {
    if (selectedDurationMinutes.value == null) {
      selectedDurationMinutes.value = 30;
    } else {
      selectedDurationMinutes.value = selectedDurationMinutes.value! + 30;
    }
  }

  /// نقص المدة 30 دقيقة (لا تقل عن 30)
  void decreaseDuration() {
    final current = selectedDurationMinutes.value;
    if (current == null) return;
    if (current > 30) {
      selectedDurationMinutes.value = current - 30;
    } else {
      // إذا وصلت إلى 30 وأردنا إزالة الاختيار:
      selectedDurationMinutes.value = null;
    }
  }

  /// نص يعرّف بالمدة أو يبقى null
  String? get durationLabel =>
      selectedDurationMinutes.value == null
          ? null
          : '${selectedDurationMinutes.value} Dakika';
  
}
