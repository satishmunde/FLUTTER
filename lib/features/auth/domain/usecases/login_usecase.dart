import 'package:template/core/errors/failures.dart';
import 'package:template/core/network/api_result.dart';
import 'package:template/features/auth/domain/entities/user_entity.dart';
import 'package:template/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<ApiResult<UserEntity>> call({
    required String email,
    required String password,
  }) {
    // Add simple validation before calling repository
    if (email.isEmpty || !email.contains('@')) {
      return Future.value(
        ApiResult.failure(
          ServerFailure('Invalid email address format.'),
        ),
      );
    }
    if (password.length < 6) {
      return Future.value(
        ApiResult.failure(
          ServerFailure('Password must be at least 6 characters long.'),
        ),
      );
    }
    
    return _repository.login(email, password);
  }
}
