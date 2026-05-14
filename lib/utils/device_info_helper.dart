import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

class DeviceInfoHelper {
  static Future<String> getDeviceHash() async {
    try {
      final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      String deviceId = '';

      if (Platform.isAndroid) {
        final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        // Android için benzersiz bir ID oluştur
        deviceId = '${androidInfo.id}_${androidInfo.model}_${androidInfo.brand}_${androidInfo.device}';
      } else if (Platform.isIOS) {
        final IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        // iOS için benzersiz bir ID oluştur
        deviceId = '${iosInfo.identifierForVendor}_${iosInfo.model}_${iosInfo.name}';
      } else if (Platform.isWindows) {
        final WindowsDeviceInfo windowsInfo = await deviceInfo.windowsInfo;
        deviceId = '${windowsInfo.computerName}_${windowsInfo.userName}_${windowsInfo.productName}';
      } else if (Platform.isMacOS) {
        final MacOsDeviceInfo macInfo = await deviceInfo.macOsInfo;
        deviceId = '${macInfo.computerName}_${macInfo.hostName}_${macInfo.model}';
      } else if (Platform.isLinux) {
        final LinuxDeviceInfo linuxInfo = await deviceInfo.linuxInfo;
        deviceId = '${linuxInfo.machineId}_${linuxInfo.prettyName}_${linuxInfo.name}';
      }

      // Device ID'yi hash'le (SHA-256)
      final bytes = utf8.encode(deviceId);
      final digest = sha256.convert(bytes);
      return digest.toString();
    } catch (e) {
      // Hata durumunda fallback hash
      return sha256.convert(utf8.encode('unknown_device_${DateTime.now().millisecondsSinceEpoch}')).toString();
    }
  }

  static Future<Map<String, dynamic>> getDeviceInfo() async {
    try {
      final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      Map<String, dynamic> info = {};

      if (Platform.isAndroid) {
        final AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        info = {
          'platform': 'Android',
          'model': androidInfo.model,
          'brand': androidInfo.brand,
          'manufacturer': androidInfo.manufacturer,
          'device': androidInfo.device,
          'product': androidInfo.product,
          'id': androidInfo.id,
          'version': androidInfo.version.release,
        };
      } else if (Platform.isIOS) {
        final IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        info = {
          'platform': 'iOS',
          'model': iosInfo.model,
          'name': iosInfo.name,
          'systemName': iosInfo.systemName,
          'systemVersion': iosInfo.systemVersion,
          'identifierForVendor': iosInfo.identifierForVendor,
        };
      } else if (Platform.isWindows) {
        final WindowsDeviceInfo windowsInfo = await deviceInfo.windowsInfo;
        info = {
          'platform': 'Windows',
          'computerName': windowsInfo.computerName,
          'userName': windowsInfo.userName,
          'productName': windowsInfo.productName,
        };
      } else if (Platform.isMacOS) {
        final MacOsDeviceInfo macInfo = await deviceInfo.macOsInfo;
        info = {
          'platform': 'macOS',
          'computerName': macInfo.computerName,
          'hostName': macInfo.hostName,
          'model': macInfo.model,
        };
      } else if (Platform.isLinux) {
        final LinuxDeviceInfo linuxInfo = await deviceInfo.linuxInfo;
        info = {
          'platform': 'Linux',
          'machineId': linuxInfo.machineId,
          'prettyName': linuxInfo.prettyName,
          'name': linuxInfo.name,
        };
      }

      return info;
    } catch (e) {
      return {'platform': 'Unknown', 'error': e.toString()};
    }
  }
}

