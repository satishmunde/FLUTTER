import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:template/app/app.dart';

void main() {
  // Ensure Flutter engine and native bindings are fully initialized first
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    // ProviderScope stores the state of all Riverpod providers
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
