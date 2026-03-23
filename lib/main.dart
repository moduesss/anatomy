import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/services/local_storage_service.dart';

Future<void> main() async {
  // Инициализируем Flutter до запуска async-кода и локального хранилища.
  WidgetsFlutterBinding.ensureInitialized();

  final localStorageService = LocalStorageService();
  await localStorageService.initialize();

  runApp(
    ProviderScope(
      overrides: [
        // Передаём уже готовый storage service в Riverpod, чтобы репозитории
        // могли сразу работать с открытыми Hive-box.
        localStorageServiceProvider.overrideWithValue(localStorageService),
      ],
      child: const App(),
    ),
  );
}
