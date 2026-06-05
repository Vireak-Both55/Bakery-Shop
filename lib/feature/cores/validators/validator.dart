import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:flutter/widgets.dart';

class Validator {
  static String? requireds(
    String? value, {
    String message = "This field is required.",
  }) {
    if(value == null || value.trim().isEmpty){
      return message;
    }
    return null;
  }

  static String? password(String? value){
    if(value == null || value.isEmpty){
      return TText.passwordRequire;
    }
    if(value.length < 6){
      return TText.passwordMin;
    }
    return null;
  }

  static String? email(String? value){
    if(value == null || value.isEmpty){
      return TText.emailRequire;
    }
    if(!value.contains("@")){
      return TText.emailRegex;
    }
  }

  static String? userName(String? value){
    if(value == null || value.isEmpty){
      return TText.userNameRequire;
    }
  }
  static String? foodName(String? value){
    if(value == null || value.isEmpty){
      return TText.foodNameRequire;
    }
  }
  static String? amount(String? value){
    if(value == null || value.isEmpty){
      return TText.foodAmountValid;
    }
  }

  
  
}
