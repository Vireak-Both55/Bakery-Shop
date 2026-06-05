import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:bakery_shop/feature/cores/services/auth/auth_service.dart';
import 'package:bakery_shop/feature/data/models/profiles/profile.dart';
import 'package:bakery_shop/feature/data/repositories/profiles/profile_repository.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService implements ProfileRepository {
  final _client = Supabase.instance.client;
  final _storage = Supabase.instance.client.storage;
  final _authServie = Get.find<AuthService>();
  final _tblProfile = "profiles";
  final _profileImage = "profile_image";

  @override
  Future<Profile> deleteProfile(String id) {
    throw UnimplementedError();
  }

  @override
  Stream<List<Profile>> fetchAllProfile() {
    return _client.from(_tblProfile).stream(primaryKey: ["id"]).asyncMap((
      _,
    ) async {
      final response = await _client.rpc('get_all_profiles');
      final List<dynamic> data = response is String
          ? jsonDecode(response)
          : response;
      final profiles = data
          .map((row) => Profile.fromJson(row as Map<String, dynamic>))
          .toList();
      log("Profiles: ${jsonEncode(profiles.map((p) => p.toJson()).toList())}");
      return profiles;
    });
  }

  @override
  Stream<Profile> fetchProfile() {
    final userId = _client.auth.currentUser?.id;
    final currentUser = _authServie.currentUser;
    // final profile = _client
    //     .from(_tblProfile)
    //     .stream(primaryKey: ['id'])
    //     .eq('id', userId!)
    //     .asyncMap((data) async {
    //       log("Service fetch single profile : ${data.first.entries}");
    //       return Profile.fromJson(data.first);
    //     });
    // return profile;
    if (userId == null) {
      return Stream.error('User not authenticated');
    }
    final profile = _client
        .from(_tblProfile)
        .stream(primaryKey: ["id"])
        .eq("id", userId)
        .asyncMap((data) async {
          log("Service fetch single profile : ${data.first.entries} ");
          final profilePayload = data.first;
          profilePayload["email"] = currentUser?.email;
          return Profile.fromJson(profilePayload);
        });
    return profile;
  }

  @override
  Future<Profile> updateProfile(
    String? userName,
    String? profileImage,
    String? location,
    String? phoneNumber,
  ) async {
    final userId = _authServie.currentUser?.id;
    final Map<String, dynamic> data = {"id": userId};
    if (userName != null) data["username"] = userName;
    if (profileImage != null) data["profile_image"] = profileImage;
    if (location != null) data["location"] = location;
    if (phoneNumber != null) data["phone_number"] = phoneNumber;

    final response = await _client
        .from(_tblProfile)
        .upsert(data, onConflict: "id")
        .select()
        .single();
    log("Service Profile update: $response");
    return Profile.fromJson(response);
  }

  @override
  Future<void> uploadProfileImage(String fileName, File file) async {
    await _storage
        .from(_profileImage)
        .upload(fileName, file, fileOptions: const FileOptions(upsert: true));
  }

  @override
  Future<void> updateAddress(String currentLocation) async {
    final userId = _authServie.currentUser!.id;
    final newLocation = await _client
        .from(_tblProfile)
        .update({"location": currentLocation})
        .eq("id", userId)
        .select();
    log("Service user location update successful : $newLocation");
  }

  @override
  Future<void> updatePhoneNumber(String phoneNumber) async {
    final userId = _authServie.currentUser!.id;
    final newPhoneNumber = await _client
        .from(_tblProfile)
        .update({"phone_number": phoneNumber})
        .eq("id", userId)
        .select();
    log("Service user phone number update successful : $newPhoneNumber");
  }
}
