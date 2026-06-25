import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<bool> requestCamera() async {
    final status = await Permission.camera.request();
    return status == PermissionStatus.granted;
  }

  static Future<bool> requestPhotos() async {
    final status = await Permission.photos.request();
    return status == PermissionStatus.granted;
  }

  static Future<bool> isCameraGranted() => Permission.camera.isGranted;

  static Future<void> openSettings() => openAppSettings();
}
