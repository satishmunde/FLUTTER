import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:template/core/network/dio_client.dart';
import 'package:template/core/storage/app_database.dart';
import 'package:template/core/storage/secure_storage.dart';

/// Central provider for logging.
final loggerProvider = Provider<Logger>((ref) {
  return Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
    ),
  );
});

/// Provider for securely encrypted storage keys.
final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return SecureStorageService();
});

/// Provider for the local SQLite relational database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

/// Provider for the API network client.
final dioClientProvider = Provider<DioClient>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  final logger = ref.watch(loggerProvider);
  return DioClient(
    baseUrl: 'https://api.reqres.in', // A standard, public API for testing
    secureStorage: secureStorage,
    logger: logger,
  );
});
