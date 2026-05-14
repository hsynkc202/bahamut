import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../utils/notification_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _userData;
  Map<String, dynamic>? _usageData;
  Map<String, dynamic>? _userSettings;
  Map<String, dynamic>? _userXp;
  bool _isLoading = true;
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  List<PurchaseDetails> _purchases = [];
  bool _showSuccessMessage = false;
  String _successMessage = '';
  bool _isSupportTicketsExpanded = false; // Destek talepleri açılır kapanır durumu
  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadPurchaseHistory();
    // Admin yanıtlarını kontrol et
    NotificationService.checkAdminReplies();
    // OneSignal'a kullanıcı ID'sini tanıt (eğer giriş yapmışsa)
    NotificationService.loginToOneSignal();
  }

  Future<void> _loadUserData() async {
    try {
      if (!Supabase.instance.isInitialized) {
        throw Exception('Supabase bağlantısı kurulamadı');
      }

      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) {
        throw Exception('Kullanıcı oturumu bulunamadı');
      }

      // Kullanıcı bilgilerini yükle
      try {
        final userResponse = await supabase
            .from('users')
            .select('*, short_id')
            .eq('id', currentUser.id)
            .maybeSingle();

        if (userResponse != null) {
          _userData = userResponse;
        }
      } catch (e) {
      }

      // Kullanım bilgilerini yükle
      try {
        final usageResponse = await supabase
            .from('user_usage')
            .select('*')
            .eq('user_id', currentUser.id)
            .maybeSingle();

        if (usageResponse != null) {
          _usageData = usageResponse;
        }
      } catch (e) {
      }

      // Kullanıcı ayarlarını yükle
      try {
        final settingsResponse = await supabase
            .from('user_settings')
            .select('*')
            .eq('user_id', currentUser.id)
            .maybeSingle();

        if (settingsResponse != null) {
          _userSettings = settingsResponse;
        }
      } catch (e) {
      }

      // XP bilgilerini yükle
      try {
        final xpResponse = await supabase
            .from('user_xp')
            .select('*')
            .eq('user_id', currentUser.id)
            .maybeSingle();

        if (xpResponse != null) {
          _userXp = xpResponse;
        }
      } catch (e) {
      }

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadPurchaseHistory() async {
    // Google Play'den satın alma geçmişini yükle
    // Not: Bu gerçek uygulamada Supabase'den de çekilebilir
    setState(() {
      // Örnek veri - gerçek uygulamada Google Play'den gelecek
      _purchases = [];
    });
  }

  Future<void> _restorePurchases() async {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return;
    
    try {
      final bool available = await _inAppPurchase.isAvailable();
      if (!available) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.errorPurchaseUnavailable),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Loading göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
          ),
        ),
      );

      await _inAppPurchase.restorePurchases();

      if (mounted) {
        Navigator.of(context).pop();
        final l10n = AppLocalizations.of(context);
        if (l10n != null) {
          _showSuccessMessageWithAnimation(l10n.purchasesRestored);
        }
        _loadPurchaseHistory();
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.errorGeneric(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _logout() async {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return;
    
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Text(
          l10n.logout,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          l10n.logoutConfirm,
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.no),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.yes),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        final supabase = Supabase.instance.client;
        await supabase.auth.signOut();

        if (mounted) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
            (route) => false,
          );
        }
      } catch (e) {
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          if (l10n != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.errorLogoutFailed(e.toString())),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _showSuccessMessageWithAnimation(String message) {
    setState(() {
      _successMessage = message;
      _showSuccessMessage = true;
    });

    // 3 saniye sonra kaybol
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showSuccessMessage = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final userName = _userData?['full_name'] ?? 'Kullanıcı';
    final userShortId = _userData?['short_id'] as String?;
    final l10n = AppLocalizations.of(context);
    
    // Dil kodu (locale'den al)
    final locale = Localizations.localeOf(context);
    final languageCode = locale.languageCode.toUpperCase();
    final languageName = _getLanguageName(languageCode);

    return Scaffold(
      backgroundColor: const Color(0xFF212121),
      body: Stack(
        children: [
          _isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFbf0000)),
                  ),
                )
              : SafeArea(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        // Profil Başlığı
                        Text(
                          l10n?.profile ?? 'Profil',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Büyük Avatar
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF6B35), // Bahamut turuncu
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Ayarlar Listesi
                        _buildProfileSettingItem(
                          icon: Icons.person_outline,
                          title: userName,
                          subtitle: userShortId != null ? 'ID: $userShortId' : null,
                          subtitleColor: Colors.white.withOpacity(0.7),
                          onTap: () {
                            _showEditNameDialog();
                          },
                          showCopyButton: userShortId != null,
                          copyText: userShortId,
                        ),
                        _buildProfileSettingItem(
                          icon: Icons.language,
                          title: l10n?.language ?? 'Dil',
                          subtitle: languageName,
                          subtitleColor: const Color(0xFFFF6B35),
                          onTap: () {
                            _showLanguageDialog();
                          },
                        ),
                        _buildProfileSettingItem(
                          icon: Icons.dark_mode_outlined,
                          title: l10n?.theme ?? 'Tema',
                          onTap: () {
                            _showThemeDialog();
                          },
                        ),
                        _buildProfileSettingItem(
                          icon: Icons.verified_user,
                          title: l10n?.accountInfo ?? 'Hesap bilgileri',
                          subtitle: l10n?.accountInfoSubtitle ?? 'Telefon ve e-posta adresinizi doğrulayın',
                          subtitleColor: Colors.white.withOpacity(0.6),
                          onTap: () {
                            _showAccountInfoDialog();
                          },
                        ),
                        _buildProfileSettingItem(
                          icon: Icons.privacy_tip_outlined,
                          title: l10n?.privacy ?? 'Gizlilik',
                          onTap: () {
                            _showPrivacyPolicy();
                          },
                        ),
                        _buildProfileSettingItem(
                          icon: Icons.description_outlined,
                          title: l10n?.termsOfService ?? 'Kullanım Koşulları',
                          onTap: () {
                            _showTermsOfService();
                          },
                        ),
                        _buildProfileSettingItem(
                          icon: Icons.help_outline,
                          title: l10n?.support ?? 'Destek',
                          onTap: () {
                            _showSupportTabDialog();
                          },
                        ),
                        _buildProfileSettingItem(
                          icon: Icons.quiz_outlined,
                          title: l10n?.faq ?? 'Sıkça Sorulan Sorular',
                          onTap: () {
                            _showFAQDialog();
                          },
                        ),
                        _buildProfileSettingItem(
                          icon: Icons.logout,
                          title: l10n?.logout ?? 'Çıkış Yap',
                          onTap: _logout,
                          isDestructive: true,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
          // Floating Success Message
          if (_showSuccessMessage)
            Positioned(
              bottom: 100,
              left: 20,
              right: 20,
              child: _FloatingSuccessMessage(
                message: _successMessage,
                onAnimationComplete: () {
                  setState(() {
                    _showSuccessMessage = false;
                  });
                },
              ),
            ),
        ],
      ),
    );
  }
  
  String _getLanguageName(String code) {
    switch (code) {
      case 'TR': return 'TR';
      case 'EN': return 'EN';
      case 'DE': return 'DE';
      case 'ES': return 'ES';
      case 'FR': return 'FR';
      case 'ID': return 'ID';
      case 'RU': return 'RU';
      case 'ZH': return 'ZH';
      default: return code;
    }
  }
  
  Widget _buildProfileSettingItem({
    required IconData icon,
    required String title,
    String? subtitle,
    Color? subtitleColor,
    required VoidCallback onTap,
    bool isDestructive = false,
    bool showCopyButton = false,
    String? copyText,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isDestructive ? const Color(0xFFbf0000) : Colors.white.withOpacity(0.7),
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isDestructive ? const Color(0xFFbf0000) : Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            subtitle,
                            style: TextStyle(
                              color: subtitleColor ?? Colors.white.withOpacity(0.6),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        if (showCopyButton && copyText != null) ...[
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () async {
                              await Clipboard.setData(ClipboardData(text: copyText));
                              if (mounted) {
                                final l10n = AppLocalizations.of(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      l10n?.copiedToClipboard ?? 'Panoya kopyalandı',
                                    ),
                                    backgroundColor: Colors.green,
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF6B35).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: const Color(0xFFFF6B35).withOpacity(0.5),
                                  width: 1,
                                ),
                              ),
                              child: const Icon(
                                Icons.copy,
                                color: Color(0xFFFF6B35),
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white.withOpacity(0.3),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
  
  void _showSupportTabDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2D2D2D),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => _buildSupportTab(scrollController),
      ),
    );
  }
  
  void _showFAQDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF2D2D2D),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.95,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => _buildFAQContent(scrollController),
      ),
    );
  }
  
  Widget _buildFAQContent(ScrollController scrollController) {
    return SingleChildScrollView(
      controller: scrollController,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık
          Builder(
            builder: (context) {
              final l10n = AppLocalizations.of(context);
              return Row(
                children: [
                  Icon(
                    Icons.quiz,
                    color: const Color(0xFFFF6B35),
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    l10n?.faq ?? 'Sıkça Sorulan Sorular',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          
          // 🚀 Genel Kullanım
          _buildFAQSection(
            icon: '🚀',
            title: 'Genel Kullanım',
            items: [
              _buildFAQItem(
                question: 'Bahamut nedir ve nasıl çalışır?',
                answer: 'Bahamut, en karmaşık STEM (Matematik, Fizik, Kimya, Geometri) sorularını saniyeler içinde çözen ve çözümün doğruluğunu matematiksel olarak ispatlayan bir yapay zeka asistanıdır. Sadece fotoğrafını çek, gerisini Bahamut\'a bırak!',
              ),
              _buildFAQItem(
                question: 'Hangi derslerde yardımcı olabiliyor?',
                answer: 'Şu an için Matematik, Fizik, Kimya ve Geometri derslerinde uzmanım. Denklem çözmekten kimyasal tepkime denkleştirmeye kadar her alanda yanındayım.',
              ),
              _buildFAQItem(
                question: '"Verified ✅" rozeti ne anlama geliyor?',
                answer: 'Bu bizim imzamız! Bahamut, bir soruyu çözdükten sonra kendi çözümünü farklı matematiksel yöntemlerle test eder. Eğer çözüm %100 tutarlıysa "Verified" mührünü basar. Bu, "Bu cevap kesinlikle doğru" demektir.',
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // 💰 Abonelik ve Krediler
          _buildFAQSection(
            icon: '💰',
            title: 'Abonelik ve Krediler',
            items: [
              _buildFAQItem(
                question: 'Bahamut tamamen ücretsiz mi?',
                answer: 'Her kullanıcının günde 2 adet ücretsiz soru sorma hakkı vardır. Daha fazlası için market sayfamızdaki avantajlı paketlere göz atabilirsin.',
              ),
              _buildFAQItem(
                question: 'Günlük 50 ve 100 soru limitleri nasıl çalışır?',
                answer: 'Bu bir abonelik modelidir. Satın aldığın andan itibaren 30 gün boyunca her gün hakkın yenilenir. Günlük limitin gece yarısı sıfırlanır, yani her sabah taze haklarla uyanırsın!',
              ),
              _buildFAQItem(
                question: 'Hediye Kredisi (Gift Credit) nedir?',
                answer: 'Arkadaşın bir soruda takıldı mı? Ona 25 veya 50 adet "Altın Kredi" göndererek günü kurtarmasını sağlayabilirsin. Hediye kredilerinin son kullanma tarihi yoktur ve arkadaşın istediği zaman kullanabilir.',
              ),
              _buildFAQItem(
                question: 'Hediye kredileri neden abonelikten farklı fiyatlandırılıyor?',
                answer: 'Abonelikler kişisel kullanım içindir. Hediye kredileri ise transfer edilebilir, süresizdir ve Bahamut\'un "onaylı çözüm" gücünü başkalarıyla paylaşmana olanak tanıyan özel bir pakettir.',
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // 🛠️ Teknik Sorular & Gizlilik
          _buildFAQSection(
            icon: '🛠️',
            title: 'Teknik Sorular & Gizlilik',
            items: [
              _buildFAQItem(
                question: 'Fotoğrafım neden okunamıyor?',
                answer: 'Yazının net olduğundan, ışığın yeterli olduğundan ve sorunun kadraja tam girdiğinden emin ol. Bahamut çok zekidir ama bulanık fotoğrafları o bile sevmez!',
              ),
              _buildFAQItem(
                question: 'Verilerim ve fotoğraflarım güvende mi?',
                answer: 'Kesinlikle. Gönderdiğin görseller sadece soruyu çözmek için işlenir ve üçüncü taraflarla asla paylaşılmaz. Senin akademik başarından başka bir şeyle ilgilenmiyoruz.',
              ),
              _buildFAQItem(
                question: 'Hakkım bitince ne olur?',
                answer: 'Günlük limitin dolduğunda bir sonraki günü bekleyebilir veya marketten abonelik paketlerini alarak çözümlere devam edebilirsin.',
              ),
            ],
          ),
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }
  
  Widget _buildFAQSection({
    required String icon,
    required String title,
    required List<Widget> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              icon,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...items,
      ],
    );
  }
  
  Widget _buildFAQItem({
    required String question,
    required String answer,
  }) {
    return _ExpandableFAQItemWidget(
      question: question,
      answer: answer,
    );
  }
  
  // Kullanıcı Adı Değiştirme
  Future<void> _showEditNameDialog() async {
    final l10n = AppLocalizations.of(context);
    final nameController = TextEditingController(
      text: _userData?['full_name'] ?? '',
    );
    
    if (!mounted) return;
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Text(
          l10n?.changeName ?? 'İsmini Değiştir',
          style: const TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: nameController,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: l10n?.newName ?? 'Yeni isim',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
            ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFFF6B35)),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.cancel ?? 'İptal', style: const TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, nameController.text.trim()),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
            ),
            child: Text(l10n?.save ?? 'Kaydet'),
          ),
        ],
      ),
    );
    
    if (result != null && result.isNotEmpty) {
      await _updateUserName(result);
    }
  }
  
  Future<void> _updateUserName(String newName) async {
    try {
      if (!Supabase.instance.isInitialized) return;
      
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null) return;
      
      await supabase
          .from('users')
          .update({'full_name': newName, 'updated_at': DateTime.now().toIso8601String()})
          .eq('id', currentUser.id);
      
      await _loadUserData();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('İsim başarıyla güncellendi'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Hata: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  
  // Dil Değiştirme
  Future<void> _showLanguageDialog() async {
    final l10n = AppLocalizations.of(context);
    final languages = [
      {'code': 'tr', 'name': 'Türkçe', 'flag': '🇹🇷'},
      {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
      {'code': 'de', 'name': 'Deutsch', 'flag': '🇩🇪'},
      {'code': 'es', 'name': 'Español', 'flag': '🇪🇸'},
      {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
      {'code': 'id', 'name': 'Bahasa Indonesia', 'flag': '🇮🇩'},
      {'code': 'ru', 'name': 'Русский', 'flag': '🇷🇺'},
      {'code': 'zh', 'name': '中文', 'flag': '🇨🇳'},
      {'code': 'it', 'name': 'Italiano', 'flag': '🇮🇹'},
      {'code': 'pt', 'name': 'Português', 'flag': '🇵🇹'},
      {'code': 'ja', 'name': '日本語', 'flag': '🇯🇵'},
      {'code': 'ko', 'name': '한국어', 'flag': '🇰🇷'},
      {'code': 'ar', 'name': 'العربية', 'flag': '🇸🇦'},
      {'code': 'nl', 'name': 'Nederlands', 'flag': '🇳🇱'},
      {'code': 'pl', 'name': 'Polski', 'flag': '🇵🇱'},
    ];
    
    final currentLocale = Localizations.localeOf(context);
    
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Text(
          l10n?.selectLanguage ?? 'Dil Seç',
          style: const TextStyle(color: Colors.white),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: languages.length,
            itemBuilder: (context, index) {
              final lang = languages[index];
              final isSelected = lang['code'] == currentLocale.languageCode;
              
              return ListTile(
                leading: Text(
                  lang['flag'] as String,
                  style: const TextStyle(fontSize: 24),
                ),
                title: Text(
                  lang['name'] as String,
                  style: TextStyle(
                    color: isSelected ? const Color(0xFFFF6B35) : Colors.white,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                trailing: isSelected
                    ? const Icon(Icons.check, color: Color(0xFFFF6B35))
                    : null,
                onTap: () async {
                  Navigator.pop(context);
                  await _changeLanguage(lang['code'] as String);
                },
              );
            },
          ),
        ),
      ),
    );
  }
  
  Future<void> _changeLanguage(String languageCode) async {
    try {
      // Supabase'de kaydet
      if (Supabase.instance.isInitialized) {
        final supabase = Supabase.instance.client;
        final currentUser = supabase.auth.currentUser;
        
        if (currentUser != null) {
          await supabase
              .from('user_settings')
              .upsert({
                'user_id': currentUser.id,
                'locale': languageCode,
                'updated_at': DateTime.now().toIso8601String(),
              });
        }
      }
      
      // MaterialApp'in locale'ini güncelle
      final myAppState = MyApp.of(context);
      if (myAppState != null) {
        myAppState.setLocale(Locale(languageCode));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Dil değiştirilirken hata oluştu: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  
  // Hesap Bilgileri
  Future<void> _showAccountInfoDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final email = _userData?['email'] ?? '';
    final phone = _userData?['phone'] ?? _usageData?['phone_number'] ?? '';
    final currentUser = Supabase.instance.client.auth.currentUser;
    final emailVerified = currentUser?.emailConfirmedAt != null;
    
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Text(
          l10n?.accountInformation ?? 'Hesap Bilgileri',
          style: const TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInfoRow(l10n?.email ?? 'E-posta', email, emailVerified),
              const SizedBox(height: 16),
              _buildInfoRow(l10n?.phone ?? 'Telefon', phone.isNotEmpty ? phone : (l10n?.notSpecified ?? 'Belirtilmemiş'), false),
              const SizedBox(height: 16),
              if (!emailVerified)
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n?.emailVerificationComingSoon ?? 'E-posta doğrulama özelliği yakında eklenecek'),
                        backgroundColor: const Color(0xFFbf0000),
                      ),
                    );
                  },
                  icon: const Icon(Icons.verified_user),
                  label: Text(l10n?.verifyEmail ?? 'E-postayı Doğrula'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6B35),
                  ),
                ),
              const SizedBox(height: 24),
              // Hesabımı Sil butonu
              Divider(color: Colors.white.withOpacity(0.2)),
              const SizedBox(height: 16),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  _confirmDeleteAccount();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.red.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.delete_forever_outlined,
                        color: Colors.red,
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n?.deleteAccount ?? 'Hesabımı Sil',
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.deleteAccountWarning,
                              style: TextStyle(
                                color: Colors.red.withOpacity(0.7),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: Colors.red,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n?.close ?? 'Kapat', style: const TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value, bool isVerified) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
            if (isVerified)
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 20,
              ),
          ],
        ),
      ],
    );
  }

  // Tema Seçimi
  Future<void> _showThemeDialog() async {
    final l10n = AppLocalizations.of(context)!;
    String? selectedTheme = _userSettings?['theme'] ?? 'dark';
    
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF2D2D2D),
          title: Text(
            l10n.theme,
            style: const TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildThemeOption(
                context: context,
                title: l10n.themeDark,
                icon: Icons.dark_mode,
                value: 'dark',
                selectedValue: selectedTheme,
                onTap: () {
                  setDialogState(() {
                    selectedTheme = 'dark';
                  });
                },
              ),
              const SizedBox(height: 12),
              _buildThemeOption(
                context: context,
                title: l10n?.themeLight ?? 'Açık',
                icon: Icons.light_mode,
                value: 'light',
                selectedValue: selectedTheme,
                onTap: () {
                  setDialogState(() {
                    selectedTheme = 'light';
                  });
                },
              ),
              const SizedBox(height: 12),
              _buildThemeOption(
                context: context,
                title: l10n?.themeSystem ?? 'Sistem',
                icon: Icons.brightness_auto,
                value: 'system',
                selectedValue: selectedTheme,
                onTap: () {
                  setDialogState(() {
                    selectedTheme = 'system';
                  });
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel, style: const TextStyle(color: Colors.white70)),
            ),
            TextButton(
              onPressed: () async {
                await _updateTheme(selectedTheme!);
                if (mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.themeUpdated ?? 'Tema güncellendi'),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              child: Text(l10n?.save ?? 'Kaydet', style: const TextStyle(color: Color(0xFFbf0000))),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required String title,
    required IconData icon,
    required String value,
    required String? selectedValue,
    required VoidCallback onTap,
  }) {
    final isSelected = selectedValue == value;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFbf0000).withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFFbf0000) : Colors.white.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFFbf0000) : Colors.white.withOpacity(0.7),
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white.withOpacity(0.8),
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Color(0xFFbf0000),
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateTheme(String theme) async {
    try {
      if (!Supabase.instance.isInitialized) return;
      
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null) return;

      await supabase
          .from('user_settings')
          .upsert({
            'user_id': currentUser.id,
            'theme': theme,
            'updated_at': DateTime.now().toIso8601String(),
          });

      // Tema değişikliğini anında uygula
      final myAppState = MyApp.of(context);
      if (myAppState != null) {
        myAppState.updateTheme(theme);
      }

      await _loadUserData();
    } catch (e) {
      debugPrint('[Profile] Theme update error: $e');
    }
  }
  
  // Gizlilik Politikası
  void _showPrivacyPolicy() {
    final l10n = AppLocalizations.of(context);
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
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n?.privacyPolicy ?? 'Gizlilik Politikası',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                _getPrivacyPolicyFullText(l10n),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  // Kullanım Koşulları
  void _showTermsOfService() {
    final l10n = AppLocalizations.of(context);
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
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n?.termsOfService ?? 'Kullanım Koşulları',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                _getTermsOfServiceFullText(l10n),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getPrivacyPolicyFullText(AppLocalizations? l10n) {
    if (l10n == null) {
      return '''Bahamut gizliliğinize önem verir. Gönderdiğiniz görseller sadece soru çözümü için işlenir ve üçüncü taraflarla paylaşılmaz. Tüm verileriniz güvenli bir şekilde saklanır.

1. VERİ TOPLAMA
- Google hesabınızla giriş yaparken e-posta adresiniz ve adınız toplanır.
- Gönderdiğiniz soru görselleri sadece AI analizi için kullanılır.
- Kullanım istatistikleri ve tercihleriniz saklanır.

2. VERİ KULLANIMI
- Verileriniz sadece hizmet kalitesini artırmak için kullanılır.
- Üçüncü taraflarla paylaşılmaz.
- Reklam amaçlı kullanılmaz.

3. VERİ GÜVENLİĞİ
- Tüm veriler şifrelenmiş olarak saklanır.
- Supabase güvenlik standartlarına uygun olarak korunur.

4. HAKLARINIZ
- Verilerinize erişim talep edebilirsiniz.
- Hesabınızı istediğiniz zaman silebilirsiniz.
- Verilerinizin silinmesini talep edebilirsiniz.

Son güncelleme: ${DateTime.now().year}''';
    }
    
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'tr') {
      return '''Bahamut gizliliğinize önem verir. Gönderdiğiniz görseller sadece soru çözümü için işlenir ve üçüncü taraflarla paylaşılmaz. Tüm verileriniz güvenli bir şekilde saklanır.

1. VERİ TOPLAMA
- Google hesabınızla giriş yaparken e-posta adresiniz ve adınız toplanır.
- Gönderdiğiniz soru görselleri sadece AI analizi için kullanılır.
- Kullanım istatistikleri ve tercihleriniz saklanır.

2. VERİ KULLANIMI
- Verileriniz sadece hizmet kalitesini artırmak için kullanılır.
- Üçüncü taraflarla paylaşılmaz.
- Reklam amaçlı kullanılmaz.

3. VERİ GÜVENLİĞİ
- Tüm veriler şifrelenmiş olarak saklanır.
- Supabase güvenlik standartlarına uygun olarak korunur.

4. HAKLARINIZ
- Verilerinize erişim talep edebilirsiniz.
- Hesabınızı istediğiniz zaman silebilirsiniz.
- Verilerinizin silinmesini talep edebilirsiniz.

Son güncelleme: ${DateTime.now().year}''';
    } else {
      return '''Bahamut values your privacy. Images you send are processed only for question solving and are not shared with third parties. All your data is stored securely.

1. DATA COLLECTION
- When you sign in with Google, your email address and name are collected.
- Question images you send are used only for AI analysis.
- Usage statistics and preferences are stored.

2. DATA USAGE
- Your data is used only to improve service quality.
- Not shared with third parties.
- Not used for advertising purposes.

3. DATA SECURITY
- All data is stored encrypted.
- Protected in accordance with Supabase security standards.

4. YOUR RIGHTS
- You can request access to your data.
- You can delete your account at any time.
- You can request deletion of your data.

Last updated: ${DateTime.now().year}''';
    }
  }

  String _getTermsOfServiceFullText(AppLocalizations? l10n) {
    if (l10n == null) {
      return '''Bahamut'u kullanarak bu koşulları kabul etmiş olursunuz. Uygulama eğitim amaçlıdır ve akademik çalışmalarınızda yardımcı olmak için tasarlanmıştır.

1. HİZMET KULLANIMI
- Uygulama eğitim ve öğrenme amaçlıdır.
- Ticari kullanım yasaktır.
- Hizmeti kötüye kullanmak yasaktır.

2. KULLANICI SORUMLULUKLARI
- Doğru bilgiler vermekle yükümlüsünüz.
- Başkalarının haklarına saygı göstermelisiniz.
- Yasadışı içerik paylaşamazsınız.

3. HİZMET DEĞİŞİKLİKLERİ
- Hizmetler önceden haber verilmeksizin değiştirilebilir.
- Hizmet kesintileri olabilir.
- Özellikler güncellenebilir veya kaldırılabilir.

4. FİKRİ MÜLKİYET
- Uygulama içeriği telif hakkı koruması altındadır.
- İçerikleri kopyalayamaz veya dağıtamazsınız.

5. SINIRLAMA
- Hizmet "olduğu gibi" sunulur.
- Hizmet kesintilerinden sorumlu değiliz.
- Veri kaybından sorumlu değiliz.

Son güncelleme: ${DateTime.now().year}''';
    }
    
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'tr') {
      return '''Bahamut'u kullanarak bu koşulları kabul etmiş olursunuz. Uygulama eğitim amaçlıdır ve akademik çalışmalarınızda yardımcı olmak için tasarlanmıştır.

1. HİZMET KULLANIMI
- Uygulama eğitim ve öğrenme amaçlıdır.
- Ticari kullanım yasaktır.
- Hizmeti kötüye kullanmak yasaktır.

2. KULLANICI SORUMLULUKLARI
- Doğru bilgiler vermekle yükümlüsünüz.
- Başkalarının haklarına saygı göstermelisiniz.
- Yasadışı içerik paylaşamazsınız.

3. HİZMET DEĞİŞİKLİKLERİ
- Hizmetler önceden haber verilmeksizin değiştirilebilir.
- Hizmet kesintileri olabilir.
- Özellikler güncellenebilir veya kaldırılabilir.

4. FİKRİ MÜLKİYET
- Uygulama içeriği telif hakkı koruması altındadır.
- İçerikleri kopyalayamaz veya dağıtamazsınız.

5. SINIRLAMA
- Hizmet "olduğu gibi" sunulur.
- Hizmet kesintilerinden sorumlu değiliz.
- Veri kaybından sorumlu değiliz.

Son güncelleme: ${DateTime.now().year}''';
    } else {
      return '''By using Bahamut, you agree to these terms. The application is for educational purposes and is designed to help with your academic studies.

1. SERVICE USE
- The application is for educational and learning purposes.
- Commercial use is prohibited.
- Misuse of the service is prohibited.

2. USER RESPONSIBILITIES
- You are responsible for providing accurate information.
- You must respect the rights of others.
- You cannot share illegal content.

3. SERVICE CHANGES
- Services may be changed without prior notice.
- Service interruptions may occur.
- Features may be updated or removed.

4. INTELLECTUAL PROPERTY
- Application content is protected by copyright.
- You cannot copy or distribute content.

5. LIMITATION
- Service is provided "as is".
- We are not responsible for service interruptions.
- We are not responsible for data loss.

Last updated: ${DateTime.now().year}''';
    }
  }

  Future<void> _confirmDeleteAccount() async {
    if (!mounted) return;

    final l10n = AppLocalizations.of(context);
    
    showDialog(
      context: context,
      builder: (context) {
        int countdown = 10;
        bool isButtonEnabled = false;
        Timer? countdownTimer;
        
        return StatefulBuilder(
          builder: (context, setDialogState) {
            // Geri sayımı başlat
            if (countdownTimer == null) {
              countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
                if (countdown > 0) {
                  setDialogState(() {
                    countdown--;
                  });
                } else {
                  timer.cancel();
                  setDialogState(() {
                    isButtonEnabled = true;
                  });
                }
              });
            }
            
            return PopScope(
              canPop: false,
              onPopInvoked: (didPop) {
                if (didPop) {
                  countdownTimer?.cancel();
                }
              },
              child: Dialog(
              backgroundColor: Colors.transparent,
              child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF2D2D2D),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.red.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon ve başlık bölümü
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.delete_forever_outlined,
                          color: Colors.redAccent,
                          size: 48,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n?.deleteAccountTitle ?? 'Umarım hesabını silmek için burada değilsindir 😔',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                // İçerik bölümü
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.blue.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.info_outline,
                                color: Colors.blueAccent,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  l10n?.deleteAccountMessage ?? 'Eğer bir sorun varsa uygulama içinden destek talebi gönderebilir veya huseyinnkc@gmail.com adresine e-posta atabilirsin.',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 14,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.orange.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.warning_amber_rounded,
                                color: Colors.orangeAccent,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  l10n?.deleteAccountConfirm ?? 'Hesabını silmek istediğine emin misin?',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Butonlar bölümü
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: BorderSide(
                              color: Colors.white.withOpacity(0.3),
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            l10n?.deleteAccountCancel ?? 'Vazgeç',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: isButtonEnabled ? () async {
                            countdownTimer?.cancel();
                            Navigator.of(context).pop();
                            await _deleteAccount();
                          } : null,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: isButtonEnabled ? Colors.redAccent : Colors.grey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            isButtonEnabled 
                              ? (l10n?.deleteAccountConfirmButton ?? 'Evet, hesabımı sil')
                              : 'Bekle ($countdown)',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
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
    ).then((_) {
      // Dialog kapatıldığında timer'ı temizle
      // Timer zaten StatefulBuilder içinde yönetiliyor
    });
  }

  Future<void> _deleteAccount() async {
    final supabase = Supabase.instance.client;
    final currentUser = supabase.auth.currentUser;

    final l10n = AppLocalizations.of(context);
    
    if (currentUser == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n?.deleteAccountNoSession ?? 'Kullanıcı oturumu bulunamadı. Lütfen tekrar giriş yapın.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Supabase'deki RPC (Remote Procedure Call) fonksiyonunu tetikle
      // Bu fonksiyon veritabanında tüm ilişkili verileri temizleyecek
      await supabase.rpc('delete_user');

      // Cihazdaki oturumu kapat ve token'ları temizle
      await supabase.auth.signOut();

      if (!mounted) return;

      debugPrint('[Profile] ✅ Account deleted successfully via RPC');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n?.deleteAccountSuccess ?? 'Hesabın silindi. Seni tekrar görmek isteriz.'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );

      // Kullanıcıyı Giriş (Login) ekranına yönlendir
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    } catch (e, stack) {
      debugPrint('[Profile] ❌ Account delete error: $e');
      debugPrint('[Profile] Stack: $stack');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n?.deleteAccountError ?? 'Hesap silinirken bir hata oluştu'}: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  Widget _buildPurchaseHistoryTab() {
    final l10n = AppLocalizations.of(context);
    // Örnek satın alma geçmişi - gerçek uygulamada Google Play'den gelecek
    final List<Map<String, dynamic>> examplePurchases = [
      {
        'product': '50 Kredi Paketi',
        'price': '149,99 TL',
        'date': '04.03.2026',
      },
      // Daha fazla örnek eklenebilir
    ];

    if (_purchases.isEmpty && examplePurchases.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 64,
              color: Colors.white.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              l10n?.noPurchasesYet ?? 'Henüz satın almanız yok',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          ...examplePurchases.map((purchase) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF2D2D2D),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF3A3A3A)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          purchase['product'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          purchase['date'],
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    purchase['price'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )),
        ],
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : Colors.white.withOpacity(0.7),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? Colors.red : Colors.white,
          fontSize: 16,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: Colors.white.withOpacity(0.5),
        size: 16,
      ),
      onTap: onTap,
    );
  }

  Future<void> _showNotificationSettings() async {
    final l10n = AppLocalizations.of(context);
    final notificationsEnabled = _userSettings?['notifications_enabled'] ?? true;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Text(
          l10n?.notifications ?? 'Bildirimler',
          style: const TextStyle(color: Colors.white),
        ),
        content: StatefulBuilder(
          builder: (context, setDialogState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: const Text(
                    'Bildirimleri Aç',
                    style: TextStyle(color: Colors.white),
                  ),
                  value: notificationsEnabled,
                  onChanged: (value) async {
                    setDialogState(() {});
                    await _updateNotificationSettings(value);
                    if (mounted) {
                      Navigator.pop(context);
                    }
                  },
                  activeThumbColor: Colors.red,
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }

  Future<void> _updateNotificationSettings(bool enabled) async {
    try {
      if (!Supabase.instance.isInitialized) return;
      
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null) return;

      await supabase
          .from('user_settings')
          .upsert({
            'user_id': currentUser.id,
            'notifications_enabled': enabled,
            'updated_at': DateTime.now().toIso8601String(),
          });

      await _loadUserData();
    } catch (e) {
      debugPrint('[Profile] Settings update error: $e');
    }
  }

  Widget _buildSupportTab([ScrollController? scrollController]) {
    return SingleChildScrollView(
      controller: scrollController,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // XP Kartı
          if (_userXp != null) ...[
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2D2D2D),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF3A3A3A)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.stars, color: Colors.amber, size: 32),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Level ${_calculateLevel(_userXp!['total_xp'] ?? 0)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${_userXp!['total_xp'] ?? 0} XP',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
          // Hata Raporla
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF2D2D2D),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF3A3A3A)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hata Raporla',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Sorun yaşıyorsanız bize bildirin',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _showReportErrorDialog(),
                    icon: const Icon(Icons.bug_report),
                    label: const Text('Hata Bildir'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Destek Talebi
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF2D2D2D),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF3A3A3A)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Destek Talebi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Yardıma mı ihtiyacınız var?',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _showSupportTicketDialog(),
                    icon: const Icon(Icons.support_agent),
                    label: const Text('Destek Talebi Oluştur'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Destek Talepleri Geçmişi
          FutureBuilder<List<Map<String, dynamic>>>(
            future: _loadSupportTickets(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                  ),
                );
              }

              final tickets = snapshot.data ?? [];
              if (tickets.isEmpty) {
                return const SizedBox.shrink();
              }

              return StatefulBuilder(
                builder: (context, setLocalState) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Açılır kapanır başlık
                      InkWell(
                        onTap: () {
                          setState(() {
                            _isSupportTicketsExpanded = !_isSupportTicketsExpanded;
                          });
                          setLocalState(() {}); // Local state'i de güncelle
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Destek Taleplerim',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Icon(
                                _isSupportTicketsExpanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: Colors.white,
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Açılır kapanır içerik
                      if (_isSupportTicketsExpanded) ...[
                        const SizedBox(height: 12),
                        ...tickets.map((ticket) => _buildSupportTicketCard(ticket)),
                      ],
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _showReportErrorDialog() async {
    final questionController = TextEditingController();
    final solutionController = TextEditingController();
    final noteController = TextEditingController();
    final subjectController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: const Text(
          'Hata Bildir',
          style: TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: subjectController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Konu',
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white30),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: questionController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Soru Metni (opsiyonel)',
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white30),
                  ),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: solutionController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'AI Çözümü (opsiyonel)',
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white30),
                  ),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: noteController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Notunuz',
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white30),
                  ),
                ),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () async {
              await _submitErrorReport(
                subjectController.text,
                questionController.text,
                solutionController.text,
                noteController.text,
              );
              if (mounted) {
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Gönder'),
          ),
        ],
      ),
    );
  }

  Future<void> _submitErrorReport(
    String subject,
    String questionText,
    String aiSolution,
    String userNote,
  ) async {
    try {
      if (!Supabase.instance.isInitialized) return;
      
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null) return;

      await supabase.from('reported_errors').insert({
        'user_id': currentUser.id,
        'subject': subject.isNotEmpty ? subject : 'Hata Raporu',
        'question_text': questionText.isNotEmpty ? questionText : null,
        'ai_solution': aiSolution.isNotEmpty ? aiSolution : null,
        'user_note': userNote.isNotEmpty ? userNote : null,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Hata raporu gönderildi. Teşekkürler!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      debugPrint('[Profile] Error report error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Hata raporu gönderilemedi'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _showSupportTicketDialog() async {
    final messageController = TextEditingController();
    String selectedCategory = 'genel';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: const Text(
          'Destek Talebi Oluştur',
          style: TextStyle(color: Colors.white),
        ),
        content: SingleChildScrollView(
          child: StatefulBuilder(
            builder: (context, setDialogState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: selectedCategory,
                    decoration: const InputDecoration(
                      labelText: 'Kategori',
                      labelStyle: TextStyle(color: Colors.white70),
                    ),
                    dropdownColor: const Color(0xFF2D2D2D),
                    style: const TextStyle(color: Colors.white),
                    items: const [
                      DropdownMenuItem(value: 'genel', child: Text('Genel')),
                      DropdownMenuItem(value: 'teknik', child: Text('Teknik')),
                      DropdownMenuItem(value: 'odeme', child: Text('Ödeme')),
                      DropdownMenuItem(value: 'diger', child: Text('Diğer')),
                    ],
                    onChanged: (value) {
                      setDialogState(() {
                        selectedCategory = value ?? 'genel';
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: messageController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Mesajınız',
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white30),
                      ),
                    ),
                    maxLines: 5,
                  ),
                ],
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () async {
              await _submitSupportTicket(selectedCategory, messageController.text);
              if (mounted) {
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            child: const Text('Gönder'),
          ),
        ],
      ),
    );
  }

  Future<void> _submitSupportTicket(String category, String message) async {
    try {
      if (!Supabase.instance.isInitialized) return;
      
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null) return;

      await supabase.from('support_tickets').insert({
        'user_id': currentUser.id,
        'category': category,
        'message': message,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Destek talebi oluşturuldu. En kısa sürede yanıtlanacaktır.'),
            backgroundColor: Colors.green,
          ),
        );
        setState(() {}); // Listeyi yenile
      }
    } catch (e) {
      debugPrint('[Profile] Support ticket error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Destek talebi oluşturulamadı'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Widget _buildSupportTicketCard(Map<String, dynamic> ticket) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF3A3A3A)),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                ticket['category'] ?? 'Genel',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: (ticket['is_resolved'] ?? false)
                    ? Colors.green.withOpacity(0.2)
                    : Colors.orange.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                (ticket['is_resolved'] ?? false) ? 'Çözüldü' : 'Açık',
                style: TextStyle(
                  color: (ticket['is_resolved'] ?? false) ? Colors.green : Colors.orange,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ticket['message'] ?? '',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                _formatDate(ticket['created_at']),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        iconColor: Colors.white,
        collapsedIconColor: Colors.white70,
        children: [
          // Kullanıcı mesajı (tam metin)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF2D2D2D),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.person, color: Colors.blue, size: 16),
                    const SizedBox(width: 8),
                    Text(
                      'Mesajınız',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  ticket['message'] ?? '',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatDate(ticket['created_at']),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          // Admin yanıtı (eğer varsa)
          if (ticket['admin_reply'] != null && (ticket['admin_reply'] as String).isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A1E),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.admin_panel_settings, color: Colors.green, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        'Admin Yanıtı',
                        style: TextStyle(
                          color: Colors.green[300],
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ticket['admin_reply'] as String,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  if (ticket['admin_reply_at'] != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _formatDate(ticket['admin_reply_at']),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ] else ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF2D2D2D),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.orange[300], size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Henüz yanıtlanmadı',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<List<Map<String, dynamic>>> _loadSupportTickets() async {
    try {
      if (!Supabase.instance.isInitialized) return [];
      
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null) return [];

      final response = await supabase
          .from('support_tickets')
          .select('*')
          .eq('user_id', currentUser.id)
          .order('created_at', ascending: false)
          .limit(10);

      return (response as List<dynamic>)
          .map((ticket) => ticket as Map<String, dynamic>)
          .toList();
    } catch (e) {
      debugPrint('[Profile] Load tickets error: $e');
      return [];
    }
  }

  String _formatDate(dynamic date) {
    if (date == null) return '';
    try {
      final dt = date is String ? DateTime.parse(date) : date as DateTime;
      return '${dt.day}.${dt.month}.${dt.year}';
    } catch (e) {
      return date.toString();
    }
  }

  // XP'den level hesapla (her 100 XP = 1 level)
  int _calculateLevel(int totalXp) {
    if (totalXp <= 0) return 1;
    // Her 100 XP = 1 level, minimum level 1
    return ((totalXp / 100).floor() + 1).clamp(1, 999);
  }
}

// Expandable FAQ Item Widget
class _ExpandableFAQItemWidget extends StatefulWidget {
  final String question;
  final String answer;
  
  const _ExpandableFAQItemWidget({
    required this.question,
    required this.answer,
  });
  
  @override
  State<_ExpandableFAQItemWidget> createState() => _ExpandableFAQItemWidgetState();
}

class _ExpandableFAQItemWidgetState extends State<_ExpandableFAQItemWidget> {
  bool _isExpanded = false;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _isExpanded ? const Color(0xFFFF6B35) : const Color(0xFF3A3A3A),
          width: _isExpanded ? 1.5 : 1,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.question,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: _isExpanded ? const Color(0xFFFF6B35) : Colors.white.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded) ...[
            Divider(
              color: Colors.white.withOpacity(0.1),
              height: 1,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                widget.answer,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Floating Success Message Widget
class _FloatingSuccessMessage extends StatefulWidget {
  final String message;
  final VoidCallback onAnimationComplete;

  const _FloatingSuccessMessage({
    required this.message,
    required this.onAnimationComplete,
  });

  @override
  State<_FloatingSuccessMessage> createState() => _FloatingSuccessMessageState();
}

class _FloatingSuccessMessageState extends State<_FloatingSuccessMessage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1), // Alttan başla
      end: Offset.zero, // Normal pozisyona gel
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    // Animasyonu başlat
    _controller.forward();

    // 3 saniye sonra kaybol
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _controller.reverse().then((_) {
          widget.onAnimationComplete();
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.amber, // Yükselt butonu ile aynı sarı
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: Color(0xFF1A1A1A), // Koyu gri metin
                size: 20,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  widget.message,
                  style: const TextStyle(
                    color: Color(0xFF1A1A1A), // Koyu gri metin (okunabilir)
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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
