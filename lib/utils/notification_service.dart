import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  /// Kullanıcı ID'sini OneSignal'a tanıtır
  /// Supabase oturumunu kontrol eder ve giriş yapmışsa OneSignal'a ID'yi gönderir
  static void loginToOneSignal() {
    try {
      if (!Supabase.instance.isInitialized) {
        debugPrint('[Notification] Supabase not initialized');
        return;
      }

      // Supabase oturumunu kontrol edelim
      final session = Supabase.instance.client.auth.currentSession;

      if (session != null) {
        // Kullanıcı giriş yapmış, ID'sini alalım
        final String userId = session.user.id;
        
        // OneSignal'a "Bu adamın kimliği budur" diye mühürü basalım
        OneSignal.login(userId);
        
        // Konsolda kendi gözümüzle görelim!
        debugPrint("🔥 BAŞARILI: OneSignal'a kimlik basıldı -> $userId");
      } else {
        debugPrint("🛑 KONTROL: Kullanıcı giriş yapmamış, OneSignal'a ID gönderilmedi.");
      }
    } catch (e) {
      debugPrint('[Notification] Error logging to OneSignal: $e');
    }
  }

  /// Yeni admin yanıtlarını kontrol eder
  /// Not: Asıl push notification backend'den (Supabase trigger/edge function) gönderilmeli
  /// Bu fonksiyon sadece kontrol amaçlıdır ve last_notification_check zamanını günceller
  static Future<void> checkAdminReplies() async {
    try {
      if (!Supabase.instance.isInitialized) {
        return;
      }

      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      
      if (currentUser == null) {
        return;
      }

      // Son kontrol zamanını user_settings'ten al
      final settingsResponse = await supabase
          .from('user_settings')
          .select('last_notification_check')
          .eq('user_id', currentUser.id)
          .maybeSingle();

      DateTime? lastCheck;
      if (settingsResponse != null && settingsResponse['last_notification_check'] != null) {
        try {
          lastCheck = DateTime.parse(settingsResponse['last_notification_check']);
        } catch (e) {
          // Parse hatası varsa null bırak
        }
      }

      // Admin yanıtı olan ticket'ları bul
      var query = supabase
          .from('support_tickets')
          .select('id, category, admin_reply, admin_reply_at')
          .eq('user_id', currentUser.id)
          .not('admin_reply', 'is', null);

      // Eğer son kontrol zamanı varsa, sadece o zamandan sonraki yanıtları al
      if (lastCheck != null) {
        query = query.gte('admin_reply_at', lastCheck.toIso8601String());
      }

      final response = await query
          .order('admin_reply_at', ascending: false)
          .limit(10);

      if (response.isEmpty) {
        // Son kontrol zamanını güncelle
        await supabase.from('user_settings').upsert({
          'user_id': currentUser.id,
          'last_notification_check': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        }, onConflict: 'user_id');
        return;
      }

      // Yeni yanıtlar var
      debugPrint('[Notification] Found ${response.length} new admin replies');
      
      // Son kontrol zamanını güncelle
      await supabase.from('user_settings').upsert({
        'user_id': currentUser.id,
        'last_notification_check': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      }, onConflict: 'user_id');

      // Not: Asıl push notification backend'den gönderilmeli
      // Backend'de support_tickets tablosuna bir trigger eklenmeli:
      // - admin_reply güncellendiğinde
      // - OneSignal API'sini kullanarak push notification gönder (user_id ile)
    } catch (e) {
      debugPrint('[Notification] Error checking admin replies: $e');
    }
  }
}
