import 'package:template/core/network/api_result.dart';
import 'package:template/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  /// Sign in user using email and password.
  Future<ApiResult<UserEntity>> login(String email, String password);

  /// Terminate the user session and clear cache.
  Future<ApiResult<void>> logout();

  /// Retrieve the current cached authenticated user if active.
  Future<ApiResult<UserEntity?>> getCurrentUser();
}
