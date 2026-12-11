// lib/core/storage/models/app_settings.dart
import 'package:hive/hive.dart';

part 'app_settings.g.dart';

@HiveType(typeId: 1)
class AppSettings extends HiveObject {
  @HiveField(2) String outputQuality;          // 'compact' | 'balanced' | 'best'

  AppSettings({
    this.outputQuality = 'balanced',
  });
}
