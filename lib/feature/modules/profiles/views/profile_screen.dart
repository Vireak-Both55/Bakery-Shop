import 'package:bakery_shop/feature/cores/utils/constants/t_space.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/modules/profiles/controllers/profile_controller.dart';
import 'package:bakery_shop/feature/modules/profiles/widgets/t_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final profileController = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text(
              TText.profile,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(TSpace.spacePadding),
                child: TProfile(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
