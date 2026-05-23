import 'package:template/core/errors/failures.dart';
import 'package:template/core/network/api_result.dart';
import 'package:template/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:template/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:template/features/auth/domain/entities/user_entity.dart';
import 'package:template/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  @override
  Future<ApiResult<UserEntity>> login(String email, String password) async {
    final response = await _remoteDataSource.login(email, password);
    
    return response.when(
      success: (userModel) async {
        await _localDataSource.saveUserSession(userModel);
        return ApiResult.success(userModel.toEntity());
      },
      failure: (failure) {
        return ApiResult.failure(failure);
      },
    );
  }

  @override
  Future<ApiResult<void>> logout() async {
    try {
      await _localDataSource.clearUserSession();
      return ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(const CacheFailure('Failed to clear local session data.'));
    }
  }

  @override
  Future<ApiResult<UserEntity?>> getCurrentUser() async {
    try {
      final userModel = await _localDataSource.getUserSession();
      if (userModel != null) {
        return ApiResult.success(userModel.toEntity());
      }
      return ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(const CacheFailure('Failed to load local session.'));
    }
  }
}
