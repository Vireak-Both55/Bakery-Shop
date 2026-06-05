import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:flutter/material.dart';

class TUnderLineInputBorder extends StatelessWidget {
  const TUnderLineInputBorder({
    this.hintText,
    super.key,
    this.controller,
    this.typekey,
    this.surfixIcon,
    this.prefixIcon,
    this.validator,
  });

  final TextEditingController? controller;
  final String? hintText;
  final TextInputType? typekey;
  final Icon? surfixIcon;
  final Icon? prefixIcon;
  final FormFieldValidator? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      keyboardType: typekey,
      decoration: InputDecoration(
        hintText: hintText,
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: TBrandColor.primary600, width: 2),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.orange, width: 2),
        ),
        suffixIcon: surfixIcon,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
