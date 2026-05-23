import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/core/errors/failures.dart';
import 'package:template/core/network/api_result.dart';
import 'package:template/features/auth/domain/entities/user_entity.dart';
import 'package:template/features/auth/domain/repositories/auth_repository.dart';
import 'package:template/features/auth/domain/usecases/login_usecase.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockAuthRepository;
  late LoginUseCase loginUseCase;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    loginUseCase = LoginUseCase(mockAuthRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tUser = UserEntity(
    uid: '1',
    email: tEmail,
    displayName: 'Test User',
    role: 'user',
  );

  test('should return success and UserEntity when login is successful', () async {
    // Arrange
    when(() => mockAuthRepository.login(tEmail, tPassword))
        .thenAnswer((_) async => ApiResult.success(tUser));

    // Act
    final result = await loginUseCase(email: tEmail, password: tPassword);

    // Assert
    expect(result, isA<Success<UserEntity>>());
    final successData = (result as Success<UserEntity>).data;
    expect(successData, tUser);
    verify(() => mockAuthRepository.login(tEmail, tPassword)).called(1);
    verifyNoMoreInteractions(mockAuthRepository);
  });

  test('should return failure when email is invalid', () async {
    // Act
    final result = await loginUseCase(email: 'invalid-email', password: tPassword);

    // Assert
    expect(result, isA<FailureResult<UserEntity>>());
    final failure = (result as FailureResult<UserEntity>).failure;
    expect(failure, isA<ServerFailure>());
    expect(failure.message, 'Invalid email address format.');
    verifyZeroInteractions(mockAuthRepository);
  });

  test('should return failure when password is too short', () async {
    // Act
    final result = await loginUseCase(email: tEmail, password: '123');

    // Assert
    expect(result, isA<FailureResult<UserEntity>>());
    final failure = (result as FailureResult<UserEntity>).failure;
    expect(failure, isA<ServerFailure>());
    expect(failure.message, 'Password must be at least 6 characters long.');
    verifyZeroInteractions(mockAuthRepository);
  });
}
