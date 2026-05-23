class UserEntity {
  final String uid;
  final String email;
  final String? displayName;
  final String role;
  final String? token;

  const UserEntity({
    required this.uid,
    required this.email,
    this.displayName,
    required this.role,
    this.token,
  });

  UserEntity copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? role,
    String? token,
  }) {
    return UserEntity(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      token: token ?? this.token,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserEntity &&
          runtimeType == other.runtimeType &&
          uid == other.uid &&
          email == other.email &&
          displayName == other.displayName &&
          role == other.role &&
          token == other.token;

  @override
  int get hashCode =>
      uid.hashCode ^
      email.hashCode ^
      displayName.hashCode ^
      role.hashCode ^
      token.hashCode;

  @override
  String toString() {
    return 'UserEntity(uid: $uid, email: $email, displayName: $displayName, role: $role)';
  }
}
