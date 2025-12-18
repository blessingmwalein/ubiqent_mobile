import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

class DeviceInfoUtils {
  static final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  static Future<Map<String, dynamic>> getDeviceInfo() async {
    try {
      if (kIsWeb) {
        final webInfo = await _deviceInfo.webBrowserInfo;
        return {
          'device_name': '${webInfo.browserName} on ${webInfo.platform}',
          'device_type': 'web',
          'os_name': webInfo.platform ?? 'Unknown',
          'os_version': webInfo.appVersion ?? 'Unknown',
          'browser_name': webInfo.browserName.name,
          'device_id': _generateDeviceId(webInfo.userAgent ?? ''),
        };
      } else if (Platform.isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;
        return {
          'device_name': '${androidInfo.brand} ${androidInfo.model}',
          'device_type': _getAndroidDeviceType(androidInfo),
          'os_name': 'Android',
          'os_version': androidInfo.version.release,
          'browser_name': null,
          'device_id': androidInfo.id,
        };
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;
        return {
          'device_name': '${iosInfo.name}',
          'device_type': _getIOSDeviceType(iosInfo),
          'os_name': 'iOS',
          'os_version': iosInfo.systemVersion,
          'browser_name': null,
          'device_id': iosInfo.identifierForVendor ?? _generateDeviceId(iosInfo.name),
        };
      } else if (Platform.isWindows) {
        final windowsInfo = await _deviceInfo.windowsInfo;
        return {
          'device_name': windowsInfo.computerName,
          'device_type': 'desktop',
          'os_name': 'Windows',
          'os_version': windowsInfo.majorVersion.toString(),
          'browser_name': null,
          'device_id': _generateDeviceId(windowsInfo.computerName),
        };
      } else if (Platform.isMacOS) {
        final macInfo = await _deviceInfo.macOsInfo;
        return {
          'device_name': macInfo.computerName,
          'device_type': 'desktop',
          'os_name': 'macOS',
          'os_version': macInfo.osRelease,
          'browser_name': null,
          'device_id': _generateDeviceId(macInfo.computerName),
        };
      } else if (Platform.isLinux) {
        final linuxInfo = await _deviceInfo.linuxInfo;
        return {
          'device_name': linuxInfo.name,
          'device_type': 'desktop',
          'os_name': 'Linux',
          'os_version': linuxInfo.version ?? 'Unknown',
          'browser_name': null,
          'device_id': linuxInfo.machineId ?? _generateDeviceId(linuxInfo.name),
        };
      }
    } catch (e) {
      debugPrint('Error getting device info: $e');
    }

    // Fallback
    return {
      'device_name': 'Unknown Device',
      'device_type': 'unknown',
      'os_name': 'Unknown',
      'os_version': 'Unknown',
      'browser_name': null,
      'device_id': _generateDeviceId('fallback'),
    };
  }

  static String _getAndroidDeviceType(AndroidDeviceInfo info) {
    // Check if it's a tablet based on screen size
    // This is a simplified check - you might want to use screen metrics
    final model = info.model.toLowerCase();
    if (model.contains('tab') || model.contains('pad')) {
      return 'tablet';
    }
    return 'mobile';
  }

  static String _getIOSDeviceType(IosDeviceInfo info) {
    final model = info.model.toLowerCase();
    if (model.contains('ipad')) {
      return 'tablet';
    }
    return 'mobile';
  }

  static String _generateDeviceId(String seed) {
    // Generate a simple hash-based ID
    return seed.hashCode.abs().toString();
  }

  static String getDeviceIcon(String deviceType) {
    switch (deviceType.toLowerCase()) {
      case 'mobile':
      case 'phone':
        return 'phone';
      case 'tablet':
      case 'pad':
        return 'tablet';
      case 'desktop':
      case 'web':
        return 'desktop';
      default:
        return 'device';
    }
  }
}
