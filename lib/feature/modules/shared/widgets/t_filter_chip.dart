import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class TFilterChip extends StatelessWidget {
  const TFilterChip({
    super.key,
    required this.isSelected,
    this.controller,
    required this.label,
    this.onSelect,
  });

  final bool isSelected;
  final Widget? controller;
  final String label;
  final ValueChanged? onSelect;
  @override
  Widget build(BuildContext context) {
    return FilterChip(
      showCheckmark: false,
      label: Text(label),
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
