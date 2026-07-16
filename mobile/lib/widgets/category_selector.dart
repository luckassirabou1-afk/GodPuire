import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../theme/app_colors.dart';

class CategorySelector extends StatelessWidget {
  final List<DonationCategoryModel> categories;
  final DonationCategoryModel? selected;
  final ValueChanged<DonationCategoryModel> onSelected;

  const CategorySelector({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: categories.map((category) {
        final isSelected = selected?.id == category.id;
        return ChoiceChip(
          label: Text(category.name),
          selected: isSelected,
          onSelected: (_) => onSelected(category),
          selectedColor: AppColors.brandGreen,
          backgroundColor: Colors.white,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
          side: BorderSide(
              color: isSelected ? AppColors.brandGreen : Colors.grey.shade300),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        );
      }).toList(),
    );
  }
}
