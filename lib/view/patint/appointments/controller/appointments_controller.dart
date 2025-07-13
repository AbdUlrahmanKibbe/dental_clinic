import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AppointmentsController extends GetxController {
  final selectedDayIndex = 0.obs;
  final selectedTimeSlot = ''.obs;

  final DateTime currentDate = DateTime.now();

  String get currentMonthName => DateFormat.MMMM('tr').format(currentDate);

  List<Map<String, dynamic>> get days {
    final daysInMonth = DateUtils.getDaysInMonth(currentDate.year, currentDate.month);
    return List.generate(daysInMonth, (i) {
      final d = DateTime(currentDate.year, currentDate.month, i + 1);
      return {
        'label': DateFormat.E('tr').format(d), 
        'number': d.day,
      };
    });
  }

  final List<String> morningSlots = [
    '08:30',
    '09:00',
    '09:30',
    '10:00',
    '10:30',
    '11:00',
    '11:30',
  ];

  final List<String> afternoonSlots = [
    '13:30',
    '14:00',
    '14:30',
    '15:00',
    '15:30',
    '16:00',
  ];

  @override
  void onInit() {
    super.onInit();
    selectedDayIndex.value = currentDate.day - 1;
    selectedTimeSlot.value = morningSlots.first;
  }
}
