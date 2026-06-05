import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/profiles/widgets/t_edit_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(TText.profileEdit)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSpace.spacePadding),
          child: TEditProfile(),
        ),
      ),
    );
  }
}
