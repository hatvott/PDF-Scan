import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'app/app_startup.dart';

void main() async {
  await initializeApp();
  runApp(const ProviderScope(child: App()));
}
