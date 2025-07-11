import 'package:get/get.dart';

class AppointmentsController extends GetxController {
  final selectedDayIndex = 4.obs;
  final selectedTimeSlot = '9:00 am'.obs;

  final List<Map<String, dynamic>> days = [
    {'label': 'Cum', 'number': 1},
    {'label': 'Cmt', 'number': 2},
    {'label': 'Pzr', 'number': 3},
    {'label': 'Pzt', 'number': 4},
    {'label': 'Sal', 'number': 5},
    {'label': 'Çar', 'number': 6},
    {'label': 'Per', 'number': 7},
    {'label': 'Cum', 'number': 10},
    {'label': 'Cmt', 'number': 11},
    {'label': 'Pzr', 'number': 12},
    {'label': 'Pzt', 'number': 13},
    {'label': 'Sal', 'number': 14},
    {'label': 'Çar', 'number': 15},
  ];

  final List<String> morningSlots = [
    '8:30 am',
    '9:00 am',
    '9:30 am',
    '10:00 am',
    '10:30 am',
    '11:00 am',
    '11:30 am',
  ];

  final List<String> afternoonSlots = [
    '13:30 pm',
    '14:00 pm',
    '14:30 pm',
    '15:00 pm',
    '15:30 pm',
    '16:00 pm',
  ];
}
