class UserModel {
  final String idUsers;
  final String? nama;
  final String email;
  final String? fotoProfil;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserModel({
    required this.idUsers,
    this.nama,
    required this.email,
    this.fotoProfil,
    this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      idUsers: json['id_users'] as String,
      nama: json['nama'] as String?,
      email: json['email'] as String,
      fotoProfil: json['foto_profil'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_users': idUsers,
      'nama': nama,
      'email': email,
      'foto_profil': fotoProfil,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? idUsers,
    String? nama,
    String? email,
    String? fotoProfil,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      idUsers: idUsers ?? this.idUsers,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      fotoProfil: fotoProfil ?? this.fotoProfil,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
