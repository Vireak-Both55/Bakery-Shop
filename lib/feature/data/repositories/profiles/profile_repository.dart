import 'dart:io';

import 'package:bakery_shop/feature/data/models/profiles/profile.dart';
import 'package:get/get.dart';

abstract class ProfileRepository {
  Stream<List<Profile>> fetchAllProfile();
  Stream<Profile> fetchProfile();
  Future<Profile> updateProfile(
    String? userName,
    String? profileImage,
    String? location,
    String? phoneNumber,
  );
  Future<void> updateAddress(String currentLocation);
  Future<void> updatePhoneNumber(String phoneNumber);
  Future<Profile> deleteProfile(String id);
  Future<void> uploadProfileImage(String fileName, File file);
}
