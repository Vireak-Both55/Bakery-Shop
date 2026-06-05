class Role {
  final int? roleId;
  final String? roleUuid;
  final String roleName;
  final String description;

  Role({
     this.roleId,
     this.roleUuid,
    required this.roleName,
    required this.description,
  });

  factory Role.fromJson(Map<String,dynamic>json){
    return Role(
      roleId: json["role_id"],
      roleUuid: json["role_uuid"],
      roleName: json["role_name"],
     description: json["description"] ?? ""
     );
  }

  Map<String,dynamic> toJson(){
    return {
      "role_name" : roleName,
      "description" : description
    };
  }
}
