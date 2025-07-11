import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DoctorAppointmentsController extends GetxController {
  final selectedDayIndex = 0.obs;

  /// أيام الشهر الحالية
  List<Map<String, dynamic>> get days {
    final now = DateTime.now();
    final daysInMonth = DateUtils.getDaysInMonth(now.year, now.month);
    const weekdayLabels = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
    return List.generate(daysInMonth, (i) {
      final d = DateTime(now.year, now.month, i + 1);
      return {'label': weekdayLabels[d.weekday - 1], 'number': i + 1};
    });
  }

  /// أضفنا هنا مريض جديد ليظهر مباشرةً على اليوم الأول
  final allAppointments = [
    {'name': 'Test Patient', 'time': '08:00 ÖÖ', 'day': 1},
    {'name': 'Ahmed Hafız', 'time': '08:30 ÖÖ', 'day': 1},
    {'name': 'Mehmet Yılmaz', 'time': '10:30 ÖÖ', 'day': 3},
  ];

  /// كل فترات اليوم (08:00–18:00) بنِصف الساعة
  List<String> get allTimeSlots {
    final slots = <String>[];
    var hour = 8, minute = 0;
    while (hour < 18 || (hour == 18 && minute == 0)) {
      final hh = hour.toString().padLeft(2, '0');
      final mm = minute.toString().padLeft(2, '0');
      slots.add('$hh:$mm ÖÖ');
      minute += 30;
      if (minute == 60) {
        minute = 0;
        hour++;
      }
    }
    return slots;
  }

  /// لكل فترة ترجع اسم المريض إذا وجد موعد في اليوم المحدد
  Map<String, String> get appointmentsMap {
    final selectedDayNumber = days[selectedDayIndex.value]['number'];
    return {
      for (var slot in allTimeSlots)
        slot:
            allAppointments.firstWhere(
                  (a) => a['day'] == selectedDayNumber && a['time'] == slot,
                  orElse: () => {'name': ''},
                )['name']
                as String,
    };
  }
}
