import 'package:flutter/material.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';



class RadioButtonGender extends StatelessWidget {
  const RadioButtonGender({
    super.key,
    this.activeColor,
    required this.selectedGender,
    required this.onChanged,
  });

  final Color? activeColor;
  final Gender? selectedGender;
  final Function(Gender) onChanged;

  @override
  Widget build(BuildContext context) {
    // 1. RadioGroup now manages the 'groupValue' for all children
    return RadioGroup<Gender>(
      groupValue: selectedGender, 
      onChanged: (value) {
        if (value != null) onChanged(value);
      },
      child: Row(
        children: [
          Expanded(child: _buildGenderCard(Gender.male, "Male")),
          const SizedBox(width: 12),
          Expanded(child: _buildGenderCard(Gender.female, "Female")),
        ],
      ),
    );
  }

  Widget _buildGenderCard(Gender gender, String label) {
    // We check selection manually only for the Card background color
    final bool isSelected = selectedGender == gender;

    return Material(
      color: isSelected ? const Color(0xFFE8F0FE) : const Color(0xFFF5F5F5),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => onChanged(gender),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF202020),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // 2. Note: No 'groupValue' or 'onChanged' needed here anymore!
              // The RadioGroup ancestor handles it.
              Radio<Gender>(
                value: gender,
                activeColor: activeColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}