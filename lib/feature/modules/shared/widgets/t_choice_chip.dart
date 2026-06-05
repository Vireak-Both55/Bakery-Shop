import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TChoiceChip extends StatelessWidget {
  const TChoiceChip({
    super.key,
    required this.isSelected,
    required this.label,
    required this.onSelect,
  });

  final bool isSelected;
  final Widget label;
  final ValueChanged onSelect;
  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: label,
      selected: isSelected,
      onSelected: onSelect,
      checkmarkColor: Colors.white,
      elevation: 0,
      labelStyle: isSelected == false
          ? TextStyle(color: TBrandColor.primary600)
          : TextStyle(color: Colors.white),
      backgroundColor: TBrandColor.softWhite,
      selectedColor: TBrandColor.primary600,
      side: BorderSide(color: TBrandColor.primary600),
    );
  }
}
