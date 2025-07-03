import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SlotBox extends StatelessWidget {
  final List<String> slots;
  final String selected;
  final ValueChanged<String> onSelect;

  const SlotBox({
    required this.slots,
    required this.selected,
    required this.onSelect,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 15,
      runSpacing: 11,
      children:
          slots.map((slot) {
            final bool isSelected = slot == selected;
            return GestureDetector(
              onTap: () => onSelect(slot),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 102,
                height: 33,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                ),
                child: Text(
                  slot,
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'Nunito',
                    color:
                        isSelected
                            ? AppColors.whiteFFFFFF
                            : AppColors.textA6A3B8,
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }
}
