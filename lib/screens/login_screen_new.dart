import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../l10n/app_localizations.dart';
import 'dashboard_screen.dart';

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

      final supabase = Supabase.instance.client;

      // Google Sign-In başlat
      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
      );

      // Google hesabı seç
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        // Kullanıcı iptal etti
        setState(() {
          _isLoading = false;
        });
        return;
      }

      // Google authentication token'ları al
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Supabase ile Google Sign-In yap
      final AuthResponse response = await supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: googleAuth.idToken!,
        accessToken: googleAuth.accessToken,
      );

      if (response.user != null) {
        // Kullanıcı bilgilerini veritabanına kaydet/güncelle
        await _saveOrUpdateUser(response.user!, googleUser);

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
      final userData = {
        'id': user.id,
        'email': user.email ?? googleUser.email,
        'full_name': user.userMetadata?['full_name'] ?? 
                     googleUser.displayName ?? 
                     user.email?.split('@')[0] ?? 
                     'Kullanıcı',
        'avatar_url': user.userMetadata?['avatar_url'] ?? googleUser.photoUrl,
        'updated_at': DateTime.now().toIso8601String(),
      };

      // Kullanıcıyı veritabanına ekle veya güncelle
      await supabase.from('users').upsert(
        userData,
        onConflict: 'id',
      );

      // user_usage tablosunu kontrol et, yoksa oluştur
      final usageCheck = await supabase
          .from('user_usage')
          .select('user_id')
          .eq('user_id', user.id)
          .maybeSingle();

      if (usageCheck == null) {
        await supabase.from('user_usage').insert({
          'user_id': user.id,
          'credits': 0,
          'is_pro': false,
          'daily_limit': 2,
          'priority': false,
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });
      }
    } catch (e) {
      debugPrint('[Login] User save error: $e');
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
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Image.asset(
                        'assets/images/google_logo.png',
                        width: 24,
                        height: 24,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.login, size: 24);
                        },
                      ),
                label: Text(
                  _isLoading ? (l10n.loading) : 'Google ile Giriş Yap',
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
            ],
          ),
        ),
      ),
    );
  }
}

