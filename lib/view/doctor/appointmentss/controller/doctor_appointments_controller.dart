import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DoctorAppointmentsController extends GetxController {
  // مؤشر اليوم المحدد (index يبدأ من 0)
  final selectedDayIndex = 0.obs;

  // التاريخ الحالي كـ Rx ليكون ديناميكي
  final Rx<DateTime> currentDate = DateTime.now().obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    // ضبط الاختيار الافتراضي بناءً على اليوم الحالي
    selectedDayIndex.value = currentDate.value.day - 1;

    // تهيئة تحديث التاريخ كل ساعة (يتحقق إن اليوم تغير)
    _timer = Timer.periodic(const Duration(hours: 1), (_) {
      final now = DateTime.now();
      if (now.day != currentDate.value.day ||
          now.month != currentDate.value.month) {
        currentDate.value = now;
        selectedDayIndex.value = now.day - 1;
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  /// اسم الشهر بالتركي (مثال: Temmuz)
  String get currentMonthName =>
       DateFormat.MMMM('tr').format(currentDate.value);


  /// أيام الشهر مع اختصار اليوم بالتركي (Pzt, Sal, …)
  List<Map<String, dynamic>> get days {
    final year = currentDate.value.year;
    final month = currentDate.value.month;
    final daysInMonth = DateUtils.getDaysInMonth(year, month);
    return List.generate(daysInMonth, (i) {
      final d = DateTime(year, month, i + 1);
      return {
        'label': DateFormat.E('tr').format(d), // Pzt, Sal, Çar, ...
        'number': d.day,
      };
    });
  }

  /// توليد فترات اليوم (08:00–18:00) بنصف ساعة بصيغة تركية
  List<String> get allTimeSlots {
    final slots = <String>[];
    var hour = 8, minute = 0;
    while (hour < 18 || (hour == 18 && minute == 0)) {
      final d = DateTime(0, 0, 0, hour, minute);
      slots.add(DateFormat('hh:mm a', 'tr').format(d)); // مثال: 08:00 ÖÖ
      minute += 30;
      if (minute == 60) {
        minute = 0;
        hour++;
      }
    }
    return slots;
  }

  /// مواعيد المرضى الثابتة
  final allAppointments = [
    {'name': 'Test Patient', 'time': '08:00 ÖÖ', 'day': 1},
    {'name': 'Ahmed Hafız', 'time': '08:30 ÖÖ', 'day': 1},
    {'name': 'Mehmet Yılmaz', 'time': '10:30 ÖÖ', 'day': 3},
  ];

  /// بناء خريطة وقت → اسم مريض لليوم المحدد
  Map<String, String> get appointmentsMap {
    final dayNum = days[selectedDayIndex.value]['number'];
    return {
      for (var slot in allTimeSlots)
        slot: allAppointments.firstWhere(
          (a) => a['day'] == dayNum && a['time'] == slot,
          orElse: () => {'name': ''},
        )['name'] as String,
    };
  }
}