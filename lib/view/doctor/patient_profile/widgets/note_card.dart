import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class NoteCard extends StatelessWidget {
  final String text;
  const NoteCard({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text),
    );
  }
}
