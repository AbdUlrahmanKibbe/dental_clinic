import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReportDetailController extends GetxController {
  final RxList<ReportDetailItem> items = <ReportDetailItem>[].obs;
  final TextEditingController searchController = TextEditingController();
  RxList<ReportDetailItem> get filteredItems {
    final query = searchController.text.toLowerCase();
    if (query.isEmpty) return items;
    return items
        .where((it) =>
            it.date.toLowerCase().contains(query) ||
            it.procedure.toLowerCase().contains(query) ||
            it.cost.toLowerCase().contains(query) ||
            it.status.toLowerCase().contains(query))
        .toList()
        .obs;
  }

  @override
  void onInit() {
    super.onInit();
    items.assignAll([
      ReportDetailItem(date: 'Diş 27', procedure: 'Çekim', cost: '12.000', status: 'Yapıldı'),
      ReportDetailItem(date: 'Diş 17', procedure: 'Dolgu', cost: '12.000', status: 'Yapılmadı'),
      ReportDetailItem(date: 'Diş 14', procedure: 'Dolgu', cost: '12.000', status: 'Yapıldı'),
      ReportDetailItem(date: 'Diş 27', procedure: 'Çekim', cost: '12.000', status: 'Yapıldı'),
      ReportDetailItem(date: 'Diş 17', procedure: 'Dolgu', cost: '12.000', status: 'Yapılmadı'),
      ReportDetailItem(date: 'Diş 14', procedure: 'Dolgu', cost: '12.000', status: 'Yapıldı'),
      // …ممكن تضيف بيانات أكثر
    ]);
  }
}

class ReportDetailItem {
  final String date, procedure, cost, status;
  ReportDetailItem({
    required this.date,
    required this.procedure,
    required this.cost,
    required this.status,
  });
}
