import 'package:bakery_shop/feature/cores/utils/is_view_helper.dart';
import 'package:flutter/material.dart';

class TInputTextFormField extends StatelessWidget {
  const TInputTextFormField({
    super.key,
    this.hintText,
    this.validate,
    this.controller,
    this.suffixIcon,
    this.preffixIcon,
    this.onpress,
    this.obscure,
    this.keyType,
    this.maxLines,
    this.minLines,
    this.maxLength,
    this.textInputAction,
    this.onChange,
  });

  final bool? obscure;
  final String? hintText;
  final FormFieldValidator? validate;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Icon? preffixIcon;
  final VoidCallback? onpress;
  final ValueChanged<String>? onChange;
  final TextInputType? keyType;
  final TextInputAction? textInputAction;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChange,
      maxLines: maxLines ?? 1,
      minLines: minLines,
      maxLength: maxLength,
      keyboardType: keyType,
      obscureText: obscure ?? false,
      validator: validate,
      controller: controller,
      textInputAction: textInputAction,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        hintText: hintText,
        suffixIcon: suffixIcon,
        prefixIcon: preffixIcon,
      ),
    );
  }
}
