import 'package:permission_handler/permission_handler.dart' as ph;

class PermissionsService {
  static final PermissionsService instance = PermissionsService._();
  PermissionsService._();

  static Future<bool> requestAllPermissions() async {
    final permissions = [
      ph.Permission.storage,
      ph.Permission.microphone,
      ph.Permission.camera,
      ph.Permission.photos,
    ];

    final statuses = await permissions.request();
    final storageGranted = statuses[ph.Permission.storage]?.isGranted ?? false;
    final microphoneGranted = statuses[ph.Permission.microphone]?.isGranted ?? false;
    return storageGranted && microphoneGranted;
  }

  static Future<bool> requestStoragePermission() async {
    final status = await ph.Permission.storage.request();
    return status.isGranted;
  }

  static Future<bool> requestMicrophonePermission() async {
    final status = await ph.Permission.microphone.request();
    return status.isGranted;
  }

  static Future<bool> requestCameraPermission() async {
    final status = await ph.Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> requestPhotosPermission() async {
    final status = await ph.Permission.photos.request();
    return status.isGranted;
  }

  static Future<bool> hasStoragePermission() async {
    return await ph.Permission.storage.isGranted;
  }

  static Future<bool> hasMicrophonePermission() async {
    return await ph.Permission.microphone.isGranted;
  }

  static Future<void> openSettings() async {
    await ph.openAppSettings();
  }
}
