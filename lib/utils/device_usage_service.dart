import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'device_info_helper.dart';

class DeviceUsageService {
  /// Cihaz bilgisini device_usage tablosuna kaydet veya güncelle
  /// Her giriş/kayıt işleminde account_count'u artırır
  /// NOT: Aynı cihazdan farklı Gmail hesaplarıyla giriş yapıldığında sayı artar
  /// Aynı kullanıcı aynı cihazdan tekrar giriş yaptığında da sayı artar (her giriş sayılır)
  static Future<void> recordDeviceUsage() async {
    try {
      if (!Supabase.instance.isInitialized) {
        debugPrint('[DeviceUsage] Supabase not initialized');
        return;
      }

      final supabase = Supabase.instance.client;
      final deviceHash = await DeviceInfoHelper.getDeviceHash();

      debugPrint('[DeviceUsage] Device hash: $deviceHash');

      // Mevcut kaydı kontrol et
      final existingRecord = await supabase
          .from('device_usage')
          .select('device_hash, account_count')
          .eq('device_hash', deviceHash)
          .maybeSingle();

      if (existingRecord != null) {
        // Kayıt varsa account_count'u artır
        // Bu, aynı cihazdan farklı hesaplarla giriş yapıldığını gösterir
        final currentCount = (existingRecord['account_count'] as num?)?.toInt() ?? 0;
        await supabase
            .from('device_usage')
            .update({
              'account_count': currentCount + 1,
              'updated_at': DateTime.now().toIso8601String(),
            })
            .eq('device_hash', deviceHash);

        debugPrint('[DeviceUsage] ✅ Updated device usage: ${currentCount + 1} accounts');
      } else {
        // Kayıt yoksa yeni kayıt oluştur
        await supabase.from('device_usage').insert({
          'device_hash': deviceHash,
          'account_count': 1,
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });

        debugPrint('[DeviceUsage] ✅ Created new device usage record');
      }
    } catch (e, stackTrace) {
      debugPrint('[DeviceUsage] ❌ Error recording device usage: $e');
      debugPrint('[DeviceUsage] Stack trace: $stackTrace');
      // Hata olsa bile uygulama çalışmaya devam eder
    }
  }
}

