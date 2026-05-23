import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:template/core/di/di.dart';
import 'package:template/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:template/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:template/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:template/features/auth/domain/repositories/auth_repository.dart';
import 'package:template/features/auth/domain/usecases/login_usecase.dart';
import 'package:template/features/auth/domain/usecases/logout_usecase.dart';
import 'package:template/features/auth/presentation/controllers/auth_controller.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AuthRemoteDataSourceImpl(dioClient);
});

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  final database = ref.watch(appDatabaseProvider);
  return AuthLocalDataSourceImpl(secureStorage, database);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final remote = ref.watch(authRemoteDataSourceProvider);
  final local = ref.watch(authLocalDataSourceProvider);
  return AuthRepositoryImpl(remoteDataSource: remote, localDataSource: local);
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginUseCase(repository);
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LogoutUseCase(repository);
});

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
