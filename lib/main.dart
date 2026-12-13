// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'app/app_startup.dart';
import 'core/storage/app_paths.dart';

void main() async {
  final overrides = await initializeApp();
  await AppPaths.init();
  runApp(ProviderScope(overrides: overrides, child: const App()));
}
