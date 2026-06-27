// lib/core/storage/models/app_settings.dart
import 'package:hive/hive.dart';

part 'app_settings.g.dart';

@HiveType(typeId: 1)
class AppSettings extends HiveObject {
  @HiveField(0) int autoApproveDelaySeconds;   // 3, 4, or 5
  @HiveField(1) bool showEarnStripInCamera;
  @HiveField(2) String outputQuality;          // 'compact' | 'balanced' | 'best'

  AppSettings({
    this.autoApproveDelaySeconds = 3,
    this.showEarnStripInCamera = true,
    this.outputQuality = 'balanced',
  });
}
