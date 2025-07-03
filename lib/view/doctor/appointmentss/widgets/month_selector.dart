import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class MonthSelector extends StatelessWidget {
  final List<Map<String, dynamic>> days;
  final int selectedIndex;
  final ValueChanged<int> onDaySelected;

  const MonthSelector({
    required this.days,
    required this.selectedIndex,
    required this.onDaySelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 0),
        itemCount: days.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, idx) {
          final day = days[idx];
          final bool isSelected = idx == selectedIndex;
          return GestureDetector(
            onTap: () => onDaySelected(idx),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 51,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Color(0xFFFFFFFF),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    day['label'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Nunito',
                      color:
                          isSelected ? AppColors.white : AppColors.textA6A3B8,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    '${day['number']}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Nunito',
                      color:
                          isSelected ? AppColors.white : AppColors.textA6A3B8,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
