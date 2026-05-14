import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../l10n/app_localizations.dart';
import '../utils/device_usage_service.dart';
import '../utils/notification_service.dart';
import 'dashboard_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  Future<void> _signInWithGoogle() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      if (!Supabase.instance.isInitialized) {
        throw Exception('Supabase bağlantısı kurulamadı');
      }

      // DİKKAT: Buraya Google Cloud'daki "Web client ID" numaranı yapıştıracaksın!
      const webClientId = '430776347857-r851q1irfb59sq22tsg8utenb0hcoc7p.apps.googleusercontent.com';

      final GoogleSignIn googleSignIn = GoogleSignIn(
        serverClientId: webClientId,
      );

      // 1. Google hesabı seçtir (uygulama içinden)
      final googleUser = await googleSignIn.signIn();

      // NULL KORUMASI: Kullanıcı vazgeçerse çökmeyi engelle
      if (googleUser == null) {
        debugPrint("Sign in aborted by user.");
        setState(() {
          _isLoading = false;
        });
        return;
      }

      // 2. idToken + accessToken al
      final googleAuth = await googleUser.authentication;
      final idToken = googleAuth.idToken;
      final accessToken = googleAuth.accessToken;

      if (idToken == null || accessToken == null) {
        debugPrint("Missing Google Auth Token.");
        setState(() {
          _isLoading = false;
        });
        return;
      }

      // 3. Supabase ile giriş yap
      final response = await Supabase.instance.client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );

      debugPrint("Login Successful Boss! Welcome: ${response.user?.email}");

      if (response.user != null) {
        // Kullanıcının DB'de olup olmadığını kontrol et
        final supabase = Supabase.instance.client;
        final existingUser = await supabase
            .from('users')
            .select('id')
            .eq('id', response.user!.id)
            .maybeSingle();

        if (existingUser == null) {
          // Kullanıcı DB'de yok, uyarı göster
          if (mounted) {
            setState(() {
              _isLoading = false;
            });
            final l10n = AppLocalizations.of(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  l10n?.accountNotFound ?? 'Hesabınız bulunamadı. Lütfen önce kayıt olun.',
                ),
                backgroundColor: Colors.orange,
                duration: const Duration(seconds: 4),
                action: SnackBarAction(
                  label: l10n?.registerLink ?? 'Kayıt Ol',
                  textColor: Colors.white,
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const RegisterScreen(),
                      ),
                    );
                  },
                ),
              ),
            );
            return;
          }
        }

        // Kullanıcı bilgilerini veritabanına kaydet/güncelle
        await _saveOrUpdateUser(response.user!, googleUser);
        
        // Cihaz bilgisini kaydet
        await DeviceUsageService.recordDeviceUsage();
        
        // OneSignal'a kullanıcı ID'sini tanıt
        NotificationService.loginToOneSignal();

        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const DashboardScreen(),
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('[Login] Google Sign-In error: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.errorGeneric(e.toString()) ?? 'Giriş yapılırken bir hata oluştu: $e',
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _saveOrUpdateUser(User user, GoogleSignInAccount googleUser) async {
    try {
      final supabase = Supabase.instance.client;

      // Kullanıcı bilgilerini hazırla
      final fullName = user.userMetadata?['full_name'] ?? 
                      user.userMetadata?['name'] ??
                      googleUser.displayName ?? 
                      user.email?.split('@')[0] ?? 
                      'Kullanıcı';
      
      final userData = {
        'id': user.id,
        'email': user.email ?? googleUser.email,
        'phone': user.phone, // Google Sign-In'de telefon yok, null gönder (nullable)
        'full_name': fullName,
        'updated_at': DateTime.now().toIso8601String(),
      };

      debugPrint('[Login] Attempting to save user: ${user.id}');
      debugPrint('[Login] User data: $userData');

      // Önce kullanıcının var olup olmadığını kontrol et
      final existingUser = await supabase
          .from('users')
          .select('id')
          .eq('id', user.id)
          .maybeSingle();

      if (existingUser == null) {
        // Kullanıcı yok, INSERT yap
        debugPrint('[Login] User does not exist, inserting...');
        await supabase.from('users').insert(userData);
        debugPrint('[Login] User inserted successfully!');
      } else {
        // Kullanıcı var, UPDATE yap
        debugPrint('[Login] User exists, updating...');
        await supabase
            .from('users')
            .update({
              'email': userData['email'],
              'phone': userData['phone'],
              'full_name': userData['full_name'],
              'updated_at': userData['updated_at'],
            })
            .eq('id', user.id);
        debugPrint('[Login] User updated successfully!');
      }

      // user_usage tablosunu kontrol et, yoksa oluştur
      final usageCheck = await supabase
          .from('user_usage')
          .select('user_id')
          .eq('user_id', user.id)
          .maybeSingle();

      if (usageCheck == null) {
        debugPrint('[Login] Creating user_usage record...');
        await supabase.from('user_usage').insert({
          'user_id': user.id,
          'credits': 0,
          'is_pro': false,
          'daily_limit': 2,
          'priority': false,
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });
        debugPrint('[Login] User usage created successfully!');
      }
    } catch (e, stackTrace) {
      debugPrint('[Login] ❌ User save error: $e');
      debugPrint('[Login] Stack trace: $stackTrace');
      debugPrint('[Login] User data that failed: ${user.id}, ${user.email}');
      // Hata olsa bile devam et, kullanıcı giriş yapmış olur
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              // Logo/Başlık
              Text(
                'Bahamut',
                style: TextStyle(
                  color: const Color(0xFFbf0000),
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              // Başlık
              Text(
                l10n.loginTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.loginSubtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 80),
              // Google ile Giriş Butonu
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _signInWithGoogle,
                icon: _isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.black87),
                        ),
                      )
                    : const Icon(Icons.login, size: 24, color: Colors.black87),
                label: Text(
                  _isLoading ? (l10n.loading) : l10n.signInWithGoogle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  disabledBackgroundColor: Colors.grey[300],
                ),
              ),
              const SizedBox(height: 30),
              // Bilgilendirme metni
              Text(
                'Google hesabınızla giriş yaparak devam edebilirsiniz.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Hesabınız yok mu? Kayıt Ol
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n.notRegistered,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: _isLoading ? null : () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const RegisterScreen(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      l10n.registerLink,
                      style: const TextStyle(
                        color: Color(0xFFbf0000),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
