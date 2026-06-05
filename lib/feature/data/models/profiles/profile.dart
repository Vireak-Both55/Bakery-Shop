import 'package:bakery_shop/feature/data/models/roles/role.dart';

class Profile {
  final String? id; // = auth.users.id
  final int? roleId;
  final Role? roles;
  final String username;
  final String phoneNumber;
  final String? profileImage;
  final String? location;
  final DateTime? createdAt;
  final String? email; // from auth.users via RPC only
  final DateTime? lastSignInAt; // from auth.users via RPC only

  Profile({
    this.id,
    this.roleId,
    this.roles,
    required this.username,
    required this.phoneNumber,
    this.profileImage,
    this.location,
    this.createdAt,
    this.email,
    this.lastSignInAt,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json["id"],
      roleId: json["role_id"],
      roles: json["roles"] != null
          ? Role.fromJson(json["roles"] as Map<String, dynamic>)
          : null,
      username: json["username"] ?? "",
      phoneNumber: json["phone_number"] ?? "",
      profileImage: json["profile_image"],
      location: json["location"] ?? "",
      createdAt: json["created_at"] != null
          ? DateTime.parse(json["created_at"])
          : null,
      email: json["email"],
      lastSignInAt: json["last_sign_in_at"] != null
          ? DateTime.parse(json["last_sign_in_at"])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "role_id": roleId,
      "username": username,
      "phone_number": phoneNumber,
      "profile_image": profileImage,
      "location": location,
      // "created_at": createdAt?.toIso8601String(),
      "email": email,
      // "last_sign_in_at": lastSignInAt?.toIso8601String(),
      "roles": roles != null
          ? {
              "role_id": roles!.roleId,
              "role_name": roles!.roleName,
              "description": roles!.description,
            }
          : null,
    };
  }
}
