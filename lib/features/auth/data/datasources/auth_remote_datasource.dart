import 'package:template/core/network/api_result.dart';
import 'package:template/core/network/dio_client.dart';
import 'package:template/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<ApiResult<UserModel>> login(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSourceImpl(this._dioClient);

  @override
  Future<ApiResult<UserModel>> login(String email, String password) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      '/api/login',
      data: {
        'email': email,
        'password': password,
      },
    );

    return response.mapSuccess((data) {
      final token = data['token'] as String;
      // Reqres returns token only. We mock user metadata details for showcasing the CRM/Admin flow.
      return UserModel(
        id: '2',
        email: email,
        firstName: 'Satish',
        lastName: 'User',
        token: token,
        role: 'admin',
      );
    });
  }
}
