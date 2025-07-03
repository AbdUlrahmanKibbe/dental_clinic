import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

void showFilterSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder:
        (_) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Filtre Seçenekleri',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.filter_list),
                title: const Text('Durum: Yapıldı'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.filter_list),
                title: const Text('Durum: Yapılmadı'),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
  );
}
