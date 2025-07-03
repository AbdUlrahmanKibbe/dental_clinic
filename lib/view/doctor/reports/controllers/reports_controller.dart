import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class ReportsController {
  final TextEditingController searchController = TextEditingController();
  final List<Map<String, dynamic>> _allReports = const [
    {'patient': 'Ahmed Hafiz', 'action': 'Çekim', 'price': '12.000', 'color': AppColors.primary, 'status': 'Yapıldı'},
    {'patient': 'Ahmed Hafiz', 'action': 'Dolgu', 'price': '12.000', 'color': AppColors.error,   'status': 'Yapılmadı'},
    {'patient': 'Ahmed Hafiz', 'action': 'Dolgu', 'price': '12.000', 'color': AppColors.primary, 'status': 'Yapıldı'},
    {'patient': 'Ahmed Hafiz', 'action': 'Çekim', 'price': '12.000', 'color': AppColors.primary, 'status': 'Yapıldı'},
    {'patient': 'Ahmed Hafiz', 'action': 'Dolgu', 'price': '12.000', 'color': AppColors.error,   'status': 'Yapılmadı'},
  ];
  final ValueNotifier<List<Map<String, dynamic>>> filteredReports = ValueNotifier([]);

  ReportsController() {
    filteredReports.value = List.from(_allReports);
    searchController.addListener(_filterReports);
  }

  void _filterReports() {
    final query = searchController.text.toLowerCase();
    if (query.isEmpty) {
      filteredReports.value = List.from(_allReports);
    } else {
      filteredReports.value = _allReports.where((report) {
        return report['patient'].toLowerCase().contains(query)
            || report['action'].toLowerCase().contains(query)
            || report['price'].toLowerCase().contains(query)
            || report['status'].toLowerCase().contains(query);
      }).toList();
    }
  }

  void dispose() {
    searchController.dispose();
    filteredReports.dispose();
  }
}