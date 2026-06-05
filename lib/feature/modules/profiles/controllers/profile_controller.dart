import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:bakery_shop/feature/cores/services/profiles/profile_service.dart';
import 'package:bakery_shop/feature/cores/utils/Helpers/t_image_picker_ui_helper.dart';
import 'package:bakery_shop/feature/cores/utils/constants/t_text.dart';
import 'package:bakery_shop/feature/data/models/profiles/profile.dart';
import 'package:bakery_shop/feature/modules/shared/widgets/t_awesome_dialog.dart';
import 'package:bakery_shop/feature/routes/app_page.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final _profileService = Get.find<ProfileService>();
  final profile = Rxn<Profile>();
  final isLoading = true.obs;
  final isUpdating = false.obs;
  final txtUserName = TextEditingController();
  final txtPhoneNumber = TextEditingController();
  final txtEmail = TextEditingController();
  final txtLocation = TextEditingController();
  final profileImage = "".obs;
  StreamSubscription? _profileSub;
  final context = Get.context;
  @override
  void onInit() {
    super.onInit();
    _listenProfile();
  }

  @override
  void onReady() {
    super.onReady();
    refreshProfile();
  }

  @override
  void onClose() {
    _profileSub?.cancel();
    txtUserName.dispose();
    txtPhoneNumber.dispose();
    txtEmail.dispose();
    txtLocation.dispose();
    super.onClose();
  }

  void _listenProfile() {
    _profileSub?.cancel();
    isLoading.value = true;
    _profileSub = _profileService.fetchProfile().listen(
      (data) {
        profile.value = data;
        txtUserName.text = data.username ?? "";
        txtEmail.text = data.email?.toString() ?? "";
        txtPhoneNumber.text = data.phoneNumber ?? "";
        txtLocation.text = data.location?.toString() ?? "";
        if (profileImage.value.isEmpty) {
          profileImage.value = data.profileImage ?? "";
        }
        isLoading.value = false;
        log('Profile fetched: ${data.toJson()}');
      },
      onError: (e) {
        isLoading.value = false;
        log('Fetch Profile Error: $e');
      },
    );
  }

  void refreshProfile() {
    _listenProfile();
  }

  Future<Profile> changeProfile() async {
    try {
      final file = File(profileImage.value);
      final fileName = 'profile_${DateTime.now().millisecondsSinceEpoch}.jpg';
      _profileService.uploadProfileImage(fileName, file);
      final result = await _profileService.updateProfile(
        txtUserName.text,
        profileImage.value,
        txtLocation.text,
        txtPhoneNumber.text,
      );

      profile.value = result;
      await TAwesomeDialog.successfulDialog(
        title: TText.profileTitle,
        description: TText.profileUpdateSucess,
      );
      Get.offNamed(AppPage.menu);
      log("Profile updated successfully");
      return result;
    } catch (e) {
      log("ProfileController Error: $e");
      return Future.error(e);
    }
  }

  Future<void> uploadProfile() async {
    try {} catch (e) {
      Future.error(e);
    }
  }

  Future<void> editLocation() async {
    isLoading.value = true;
    try {
      await TAwesomeDialog.editLocationDialogForm(
        context: context!,
        controller: txtLocation,
        onpress: () async {
          final edit = await _profileService.updateAddress(txtLocation.text);
          refreshProfile();
          Get.back();
        },
      );
      isLoading.value = false;
      log("Controller user location update successful.");
    } catch (e) {
      log("Controller fail to user location update.");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> editPhoneNumber() async {
    isLoading.value = true;
    try {
      await TAwesomeDialog.editPhoneNumberDialogForm(
        context: context!,
        controller: txtPhoneNumber,
        onpress: () async {
          final edit = await _profileService.updatePhoneNumber(
            txtPhoneNumber.text,
          );
          refreshProfile();
          Get.back();
        },
      );
      isLoading.value = false;
      log("Controller user phone number update successful.");
    } catch (e) {
      log("Controller fail to user phone number update.");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickProfileImage() async {
    final file = await TImagePickerUiHelper.pickImage();
    if (file != null) {
      profileImage.value = file.path;
    }
  }
}
