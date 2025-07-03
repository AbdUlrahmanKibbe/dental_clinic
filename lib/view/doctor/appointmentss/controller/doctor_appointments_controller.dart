import 'package:get/get.dart';

class DoctorAppointmentsController extends GetxController {
  final selectedDayIndex = 0.obs;

  final days = [
    {'label': 'Cum', 'number': 10},
    {'label': 'Cmt', 'number': 11},
    {'label': 'Pzr', 'number': 12},
    {'label': 'Pzt', 'number': 13},
    {'label': 'Sal', 'number': 14},
    {'label': 'Çar', 'number': 15},
  ];

  final allAppointments = [
    {'name': 'Ahmed Hafız', 'time': '08:00 ÖÖ', 'day': 14},
    {'name': 'Ahmed Hafız', 'time': '08:30 ÖÖ', 'day': 14},
    {'name': 'Ahmed Hafız', 'time': '09:00 ÖÖ', 'day': 14},
    {'name': 'Ahmed Hafız', 'time': '09:30 ÖÖ', 'day': 14},
  ];

  List<Map<String, dynamic>> get filteredAppointments {
    final selectedDay = days[selectedDayIndex.value]['number'];
    return allAppointments
        .where((appt) => appt['day'] == selectedDay)
        .toList();
  }
}
