import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import 'package:vhelp_vendor_mobile_app_flutter/domain/core/di/injection.dart';

Future<String> getDeviceId() async {
  final prefs = sl<SharedPreferences>();
  final cached = prefs.getString('device_id');
  if (cached != null && cached.isNotEmpty) return cached;

  final plugin = DeviceInfoPlugin();
  String id = '';

  try {
    if (Platform.isAndroid) {
      final info = await plugin.androidInfo;
      // androidId is available on newer versions; id fallback for older
      id = (info.id ?? '').toString();
    } else if (Platform.isIOS) {
      final info = await plugin.iosInfo;
      id = (info.identifierForVendor ?? '').toString();
    } else if (Platform.isLinux) {
      final info = await plugin.linuxInfo;
      id = (info.machineId ?? '').toString();
    } else if (Platform.isWindows) {
      final info = await plugin.windowsInfo;
      id = (info.deviceId ?? '').toString();
    } else if (Platform.isMacOS) {
      final info = await plugin.macOsInfo;
      id = (info.systemGUID ?? '').toString();
    }
  } catch (_) {
    // Ignore and fallback to UUID
  }

  if (id.isEmpty) {
    id = const Uuid().v4();
  }

  await prefs.setString('device_id', id);
  return id;
}
