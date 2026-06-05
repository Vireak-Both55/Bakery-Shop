// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class IsViewHelper {
//  static final bool obscure = true;
   static IconData getIcon(bool obscure) {
    return obscure ? Icons.visibility_off : Icons.visibility;
  }
   static bool toggle(bool obscure) {
    return !obscure;
  }
}