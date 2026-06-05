// import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_brand_color.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/cores/utils/is_view_helper.dart';
import 'package:bakery_shop/feature/cores/validators/validator.dart';
import 'package:bakery_shop/feature/cores/validators/validator_builder.dart';
import 'package:bakery_shop/feature/modules/auth/controllers/auth_controller.dart';
import 'package:bakery_shop/feature/modules/auth/widgets/t_already_have_acc.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_input_form_field.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TSignUpForm extends StatefulWidget {
  const TSignUpForm({super.key});

  @override
  State<TSignUpForm> createState() => _TSignUpFormState();
}

class _TSignUpFormState extends State<TSignUpForm> {
  final _formKey = GlobalKey<FormState>();
  bool _obscure = true;
  final authController = Get.find<AuthController>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // SizedBox(height: TSpace.spaceHeader),
          Text(TText.username, style: Theme.of(context).textTheme.labelLarge),
          SizedBox(height: TSpace.spaceItem),
          TInputTextFormField(
            maxLines: 1,
            controller: authController.txtUsername,
            validate: (value) {
              return ValidatorBuilder.combine([
                () => Validator.requireds(value),
              ]);
            },
            hintText: TText.createUsername,
            preffixIcon: Icon(Icons.person),
          ),
    
          SizedBox(height: TSpace.spaceBetween),
    
          Text(TText.email, style: Theme.of(context).textTheme.labelLarge),
          SizedBox(height: TSpace.spaceItem),
          TInputTextFormField(
            maxLines: 1,
            // obscure: _obscure,
            controller: authController.txtEmail,
            validate: (value) {
              return ValidatorBuilder.combine([
                () => Validator.requireds(value),
                () => Validator.email(value),
              ]);
            },
            hintText: TText.createEmail,
            preffixIcon: Icon(Icons.email_outlined),
          ),
          SizedBox(height: TSpace.spaceBetween),
          Text(
            TText.password,
            style: TextStyle(color: TBrandColor.primary700, fontSize: 16),
          ),
          SizedBox(height: TSpace.spaceItem),
          TInputTextFormField(
            maxLines: 1,
            controller: authController.txtPassword,
            obscure: _obscure,
            validate: (value) {
              return ValidatorBuilder.combine([
                () => Validator.requireds(value),
                () => Validator.password(value),
              ]);
            },
            hintText: TText.createPassword,
            preffixIcon: Icon(Icons.password),
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _obscure = !_obscure;
                });
              },
              icon: Icon(IsViewHelper.getIcon(_obscure)),
            ),
          ),
  
          SizedBox(height: TSpace.spaceBetweenSection),
    
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  if (_formKey.currentState!.validate()) {
                    authController.signUp();
                    authController.clear();
                  }
                });
              },
              child: Text(
                TText.btnSignUp,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          SizedBox(height: TSpace.spaceBetweenSection),
          TAlreadyHaveAcc(
            textHaveAcc: TText.alreadyHaveAcc,
            textSignIn: TText.signInLink,
            navTo: () => Get.toNamed(AppPage.signIn),
          ),
        ],
      ),
    );
  }
}
