import 'package:template/core/network/api_result.dart';
import 'package:template/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository _repository;

  LogoutUseCase(this._repository);

  Future<ApiResult<void>> call() {
    return _repository.logout();
  }
}
