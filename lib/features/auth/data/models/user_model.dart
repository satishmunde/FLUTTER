import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/features/auth/domain/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    String? token,
    String? role,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  const UserModel._();

  /// Converts the DTO into a pure Domain UserEntity.
  UserEntity toEntity() {
    return UserEntity(
      uid: id,
      email: email,
      displayName: firstName != null ? '$firstName ${lastName ?? ""}'.trim() : null,
      role: role ?? 'user',
      token: token,
    );
  }

  /// Factory helper to build DTO from a pure Domain UserEntity.
  factory UserModel.fromEntity(UserEntity entity) {
    final names = entity.displayName?.split(' ') ?? [];
    return UserModel(
      id: entity.uid,
      email: entity.email,
      firstName: names.isNotEmpty ? names.first : null,
      lastName: names.length > 1 ? names.sublist(1).join(' ') : null,
      role: entity.role,
      token: entity.token,
    );
  }
}
