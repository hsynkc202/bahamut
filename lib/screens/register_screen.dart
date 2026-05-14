import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:confetti/confetti.dart';
import 'package:http/http.dart' as http;
import '../l10n/app_localizations.dart';
import '../utils/device_info_helper.dart';
import '../utils/notification_service.dart';
import 'dashboard_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _isLoading = false;
  bool _termsAccepted = false;
  final TextEditingController _referralIdController = TextEditingController();
  late ConfettiController _confettiController;

  Future<void> _signUpWithGoogle() async {
    if (_isLoading || !_termsAccepted) return;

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
        debugPrint("Sign up aborted by user.");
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

      // 3. Supabase ile giriş yap (kayıt veya giriş)
      final response = await Supabase.instance.client.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );

      debugPrint("Registration Successful Boss! Welcome: ${response.user?.email}");

      if (response.user != null) {
        try {
          // Önce kullanıcıyı users tablosuna kaydet (temel bilgiler)
          final isNewUser = await _saveOrUpdateUser(response.user!, googleUser);
          
          if (isNewUser) {
            // Yeni kullanıcıysa RPC fonksiyonunu çağır
            final referralCode = _referralIdController.text.trim();
            final deviceHash = await DeviceInfoHelper.getDeviceHash();
            
            debugPrint('[Register] Calling register_user_with_referral RPC...');
            debugPrint('[Register] User ID: ${response.user!.id}');
            debugPrint('[Register] Device Hash: $deviceHash');
            debugPrint('[Register] Referral Code: ${referralCode.isNotEmpty ? referralCode : 'NULL'}');
            
            final supabase = Supabase.instance.client;
            final rpcResponse = await supabase.rpc(
              'register_user_with_referral',
              params: {
                'p_user_id': response.user!.id,
                'p_device_hash': deviceHash,
                'p_referral_code': referralCode.isNotEmpty ? referralCode : null,
              },
            );
            
            debugPrint('[Register] RPC Response: $rpcResponse');
            
            // OneSignal'a kullanıcı ID'sini tanıt
            NotificationService.loginToOneSignal();
            
            if (mounted) {
              // Yeni kullanıcıysa konfeti patlat ve hoşgeldin mesajı göster
              _showWelcomeDialog(response.user!, googleUser);
            }
          } else {
            // Mevcut kullanıcıysa direkt dashboard'a git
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
        } catch (saveError) {
          debugPrint('[Register] User save error: $saveError');
          if (mounted) {
            setState(() {
              _isLoading = false;
            });
            final l10n = AppLocalizations.of(context)!;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  l10n.errorGeneric(saveError.toString()),
                ),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 4),
              ),
            );
          }
        }
      }
    } catch (e) {
      debugPrint('[Register] Google Sign-Up error: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.errorGeneric(e.toString()),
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

  Future<bool> _saveOrUpdateUser(User user, GoogleSignInAccount googleUser) async {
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

      debugPrint('[Register] Attempting to save user: ${user.id}');
      debugPrint('[Register] User data: $userData');

      // Önce kullanıcının var olup olmadığını kontrol et
      final existingUser = await supabase
          .from('users')
          .select('id')
          .eq('id', user.id)
          .maybeSingle();

      final isNewUser = existingUser == null;

      if (isNewUser) {
        // Kullanıcı yok, INSERT yap
        debugPrint('[Register] User does not exist, inserting...');
        await supabase.from('users').insert(userData);
        debugPrint('[Register] User inserted successfully!');
      } else {
        // Kullanıcı var, UPDATE yap
        debugPrint('[Register] User exists, updating...');
        await supabase
            .from('users')
            .update({
              'email': userData['email'],
              'phone': userData['phone'],
              'full_name': userData['full_name'],
              'updated_at': userData['updated_at'],
            })
            .eq('id', user.id);
        debugPrint('[Register] User updated successfully!');
      }

      // user_usage ve referral işlemleri RPC fonksiyonu tarafından yapılacak
      return isNewUser;
    } catch (e, stackTrace) {
      debugPrint('[Register] ❌ User save error: $e');
      debugPrint('[Register] Stack trace: $stackTrace');
      debugPrint('[Register] User data that failed: ${user.id}, ${user.email}');
      // Hata olsa bile devam et, kullanıcı kayıt olmuş olur
      return false;
    }
  }

  void _showWelcomeDialog(User user, GoogleSignInAccount googleUser) {
    final l10n = AppLocalizations.of(context)!;
    final userName = user.userMetadata?['full_name'] ?? 
                    user.userMetadata?['name'] ??
                    googleUser.displayName ?? 
                    user.email?.split('@')[0] ?? 
                    'Kullanıcı';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        bool hasPlayed = false;
        
        return StatefulBuilder(
          builder: (context, setState) {
            // Dialog açıldıktan sonra konfeti patlat (sadece bir kez)
            if (!hasPlayed) {
              hasPlayed = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Future.delayed(const Duration(milliseconds: 300), () {
                  _confettiController.play();
                });
              });
            }
            
            return PopScope(
              canPop: false,
              child: Dialog(
      backgroundColor: Colors.transparent,
                insetPadding: EdgeInsets.zero,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: Stack(
                    children: [
                      // Konfeti efekti - tüm ekranı kapla
                      Positioned.fill(
                        child: ConfettiWidget(
                          confettiController: _confettiController,
                          blastDirection: 3.14 / 2,
                          maxBlastForce: 10,
                          minBlastForce: 5,
                          emissionFrequency: 0.03,
                          numberOfParticles: 100,
                          gravity: 0.1,
                          shouldLoop: false,
                          colors: const [
                            Colors.red,
                            Colors.orange,
                            Colors.yellow,
                            Colors.green,
                            Colors.blue,
                            Colors.purple,
                          ],
                        ),
                      ),
                  // Hoşgeldin mesajı - ortada
                  Center(
      child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
                        color: const Color(0xFF2D2D2D),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
                          color: const Color(0xFFbf0000).withOpacity(0.5),
                          width: 2,
          ),
        ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                    // İkon
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFbf0000).withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.celebration,
                        color: Color(0xFFbf0000),
                        size: 64,
                      ),
                    ),
                    const SizedBox(height: 24),
                // Başlık
                    Text(
                      l10n.welcomeTitle,
                        style: const TextStyle(
                          color: Colors.white,
                        fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    // Kullanıcı adı
                Text(
                      userName,
                  style: TextStyle(
                        color: const Color(0xFFbf0000),
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    // Mesaj
                    Text(
                      l10n.welcomeMessage,
                          style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                            fontSize: 16,
                  ),
                      textAlign: TextAlign.center,
                    ),
                        ],
                              ),
                      ),
                    ),
                  ],
          ),
        ),
      ),
    );
          },
        );
      },
    );

    // 5 saniye sonra dialog'u kapat ve dashboard'a git
    Future.delayed(const Duration(seconds: 5), () {
                if (mounted) {
        Navigator.of(context).pop(); // Dialog'u kapat
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const DashboardScreen(),
                    ),
                  );
                }
    });
  }


  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 5));
  }

  @override
  void dispose() {
    _referralIdController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          l10n.registerAppBarTitle,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: Stack(
        children: [
          SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              const SizedBox(height: 40),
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
              const SizedBox(height: 40),
                // Başlık
                Text(
                  l10n.registerTitle,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.registerSubtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
              // Referans ID Input (Opsiyonel)
              TextField(
                controller: _referralIdController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                  labelText: '${l10n.referralId} (${l10n.optional})',
                    labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                  hintText: l10n.referralIdHint,
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
                  prefixIcon: const Icon(Icons.person_add_alt_1, color: Colors.white70),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFbf0000), width: 2),
                  ),
                    filled: true,
                  fillColor: const Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 8),
              // Referans ID bilgilendirme
              Text(
                l10n.referralIdInfo,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              // Gizlilik Politikası ve Kullanım Koşulları Onay Kutusu
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: _termsAccepted,
                    onChanged: (value) {
                          setState(() {
                        _termsAccepted = value ?? false;
                          });
                        },
                    activeColor: const Color(0xFFbf0000),
                    checkColor: Colors.white,
                    fillColor: WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
                      if (states.contains(WidgetState.selected)) {
                        return const Color(0xFFbf0000);
                      }
                      return Colors.transparent;
                    }),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _showTermsAndPrivacyDialog(),
                      child: Text.rich(
                        TextSpan(
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: l10n.termsAcceptanceForRegister,
                            ),
                            TextSpan(
                              text: l10n.privacyPolicyAndTerms,
                              style: const TextStyle(
                                color: Color(0xFFbf0000),
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              // Google ile Kayıt Butonu
              ElevatedButton.icon(
                onPressed: (_isLoading || !_termsAccepted) ? null : _signUpWithGoogle,
                icon: _isLoading
                      ? const SizedBox(
                        width: 24,
                        height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.black87),
                          ),
                        )
                    : const Icon(Icons.person_add, size: 24, color: Colors.black87),
                label: Text(
                  _isLoading ? (l10n.loading) : l10n.signUpWithGoogle,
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
                ],
              ),
            ),
          ),
          // Konfeti efekti (arka planda)
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: 3.14 / 2,
              maxBlastForce: 5,
              minBlastForce: 2,
              emissionFrequency: 0.05,
              numberOfParticles: 50,
              gravity: 0.1,
              colors: const [
                Colors.red,
                Colors.orange,
                Colors.yellow,
                Colors.green,
                Colors.blue,
                Colors.purple,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showTermsAndPrivacyDialog() async {
    final l10n = AppLocalizations.of(context)!;
    
    // GitHub raw URL'den içeriği çek
    const githubRawUrl = 'https://raw.githubusercontent.com/hsynkc202/bahamut-privacy-policy/main/README.md';
    
    String content = l10n.loading;
    bool isLoading = true;
    
    try {
      final response = await http.get(Uri.parse(githubRawUrl));
      if (response.statusCode == 200) {
        content = response.body;
        isLoading = false;
      } else {
        content = 'İçerik yüklenemedi. Lütfen daha sonra tekrar deneyin.';
        isLoading = false;
          }
        } catch (e) {
      content = 'İçerik yüklenirken bir hata oluştu: $e';
      isLoading = false;
    }
    
    if (!mounted) return;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2D2D2D),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                      l10n.privacyPolicyAndTerms,
                                style: const TextStyle(
                                  color: Colors.white,
                        fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
              const SizedBox(height: 20),
                            Expanded(
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFbf0000)),
                        ),
                      )
                    : SingleChildScrollView(
                        controller: scrollController,
                  child: Text(
                          content,
                                  style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                            height: 1.6,
                                        ),
                                      ),
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
            );
  }
}
