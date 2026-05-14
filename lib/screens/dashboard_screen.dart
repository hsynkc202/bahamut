import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:io';
import '../l10n/app_localizations.dart';
import '../utils/dark_route.dart';
import '../utils/notification_service.dart';
import '../widgets/bottom_navigation_bar.dart';
import 'login_screen.dart';
import 'market_screen.dart';
import 'profile_screen.dart';
import 'ask_question_screen.dart';

// Dashboard renk paleti - #212121
const Color _dashboardBackground = Color(0xFF212121); // Ana arka plan
const Color _cardBackground = Color(0xFF2D2D2D); // Kart arka planı
const Color _borderColor = Color(0xFF3A3A3A); // Kenarlık rengi
const Color _progressBackground = Color(0xFF424242); // Progress bar arka planı
const Color _orangeAccent = Color(0xFFFF6B35); // Turuncu vurgu rengi (görsellerdeki turuncu)

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with WidgetsBindingObserver {
  bool _isLoading = true;
  Map<String, dynamic>? _userData;
  Map<String, dynamic>? _usageData;
  Map<String, dynamic>? _dailyUsage;
  Map<String, dynamic>? _userSubscription;
  final List<Map<String, dynamic>> _recentActivities = [];
  String? _errorMessage;
  int _selectedIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0; // Dashboard açıkken Ana Sayfa aktif
    _pageController = PageController(initialPage: 0);
    WidgetsBinding.instance.addObserver(this);
    _logAccessToken();
    _loadUserData();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // Uygulama resumed (görünür) olduğunda verileri yenile
    if (state == AppLifecycleState.resumed && mounted) {
      _loadUserData();
      // Admin yanıtlarını kontrol et
      NotificationService.checkAdminReplies();
    }
  }

  void _logAccessToken() {
    try {
      if (Supabase.instance.isInitialized) {
        final supabase = Supabase.instance.client;
        final session = supabase.auth.currentSession;
        if (session != null) {
          final accessToken = session.accessToken;
          debugPrint('═══════════════════════════════════════════════════════════');
          debugPrint('🔑 ACCESS TOKEN (TAM) - LOGIN SONRASI');
          debugPrint('═══════════════════════════════════════════════════════════');
          debugPrint('Access Token: $accessToken');
          debugPrint('Access Token Uzunluğu: ${accessToken.length} karakter');
          debugPrint('Token Expires At: ${session.expiresAt}');
          debugPrint('Token Is Expired: ${session.isExpired}');
          debugPrint('User ID: ${session.user.id}');
          debugPrint('User Email: ${session.user.email ?? 'N/A'}');
          debugPrint('User Phone: ${session.user.phone ?? 'N/A'}');
          debugPrint('═══════════════════════════════════════════════════════════');
        } else {
          debugPrint('⚠️ [Dashboard] Session bulunamadı - Access Token loglanamadı');
        }
      } else {
        debugPrint('⚠️ [Dashboard] Supabase başlatılmamış - Access Token loglanamadı');
      }
    } catch (e) {
      debugPrint('❌ [Dashboard] Access Token loglama hatası: $e');
    }
  }

  Future<void> _loadUserData() async {
    if (!mounted) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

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
            .select('*')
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
          debugPrint('[Dashboard] user_usage loaded: personal_credits=${usageResponse['personal_credits']}, gift_credits=${usageResponse['gift_credits']}');
        } else {
          debugPrint('[Dashboard] user_usage not found for user_id: ${currentUser.id}, creating...');
          // user_usage kaydı yoksa oluştur
          try {
            await supabase.from('user_usage').insert({
              'user_id': currentUser.id,
              'credits': 0,
              'is_pro': false,
              'daily_limit': 2,
              'priority': false,
              'created_at': DateTime.now().toIso8601String(),
              'updated_at': DateTime.now().toIso8601String(),
            });
            debugPrint('[Dashboard] user_usage created successfully!');
            // Tekrar yükle
            final newUsageResponse = await supabase
                .from('user_usage')
                .select('*')
                .eq('user_id', currentUser.id)
                .maybeSingle();
            if (newUsageResponse != null) {
              _usageData = newUsageResponse;
            }
          } catch (createError) {
            debugPrint('[Dashboard] Error creating user_usage: $createError');
          }
        }
      } catch (e) {
        debugPrint('[Dashboard] Error loading user_usage: $e');
      }


      // Günlük kullanım bilgilerini yükle
      try {
        final today = DateTime.now().toIso8601String().split('T')[0];
        final dailyUsageResponse = await supabase
            .from('daily_usage')
            .select('*')
            .eq('user_id', currentUser.id)
            .eq('usage_date', today)
            .maybeSingle();

        if (dailyUsageResponse != null) {
          _dailyUsage = dailyUsageResponse;
        }
      } catch (e) {
      }

      // Kullanıcı abonelik bilgilerini yükle (günlük limit için)
      try {
        final subscriptionResponse = await supabase
            .from('user_subscriptions')
            .select('*, products(*)')
            .eq('user_id', currentUser.id)
            .eq('is_active', true)
            .maybeSingle();

        if (subscriptionResponse != null) {
          _userSubscription = subscriptionResponse;
        }
      } catch (e) {
        debugPrint('[Dashboard] Error loading subscription: $e');
      }

      // Admin yanıtlarını kontrol et
      await NotificationService.checkAdminReplies();
      
      // OneSignal'a kullanıcı ID'sini tanıt (eğer giriş yapmışsa)
      NotificationService.loginToOneSignal();

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString();
        });
      }
    }
  }

  Future<void> _logout() async {
    final l10n = AppLocalizations.of(context)!;
    
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _cardBackground,
        title: Text(
          l10n.logout,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          l10n.logoutConfirm,
          style: TextStyle(color: Colors.white.withOpacity(0.8)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              l10n.no,
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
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
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Çıkış yapılırken bir hata oluştu: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      backgroundColor: _dashboardBackground,
      body: SafeArea(
        child: _isLoading
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.loading,
                      style: TextStyle(color: Colors.white.withOpacity(0.7)),
                    ),
                  ],
                ),
              )
            : _errorMessage != null
                ? SingleChildScrollView(
                    padding: const EdgeInsets.all(24.0),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red.withOpacity(0.7),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            l10n.errorLoadingData,
                            style: TextStyle(color: Colors.white.withOpacity(0.7)),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _errorMessage!,
                            style: TextStyle(
                              color: Colors.red.withOpacity(0.7),
                              fontSize: 12,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 5,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: _loadUserData,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Tekrar Dene'),
                          ),
                        ],
                      ),
                    ),
                  )
                : Column(
                    children: [
                      // Üst Bar - Saat ve Kullanıcı Bilgisi
                      _buildTopBar(l10n),
                      
                      // Ana İçerik - PageView ile swipe desteği
                      Expanded(
                        child: PageView(
                          controller: _pageController,
                          onPageChanged: (index) {
                            setState(() {
                              _selectedIndex = index;
                            });
                            // Dashboard sayfasına (index 0) geçildiğinde verileri yenile
                            if (index == 0) {
                              _loadUserData();
                            }
                          },
                          physics: const ClampingScrollPhysics(), // Swipe animasyonu - TabBarView ile çakışmayı önlemek için
                          children: [
                            // Ana Sayfa (Dashboard) - Yeni Tasarım
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final width = constraints.maxWidth;
                                final height = constraints.maxHeight;
                                return SingleChildScrollView(
                                  padding: EdgeInsets.all(width * 0.055),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Bahamut Dünyası Başlığı ve Sorusu
                                      _buildMainTitle(l10n),
                                      SizedBox(height: height * 0.03),
                                      
                                      // Günlük Gelişim Kartı
                                      _buildDailyProgressCard(l10n),
                                      SizedBox(height: height * 0.03),
                                      
                                      // En Ucuz Krediler - Yana Kaydırmalı
                                      _buildCheapestCreditsSection(l10n),
                                      SizedBox(height: height * 0.03),
                                      
                                      // Son Aktivitelerin Bölümü
                                      _buildRecentActivitiesSection(l10n),
                                    ],
                                  ),
                                );
                              },
                            ),
                            // Kulüpler - Body içeriği
                            _buildClubsContent(),
                            // Market - Body içeriği
                            _buildMarketContent(),
                            // Profil - Body içeriği
                            _buildProfileContent(),
                          ],
                        ),
                      ),
                      
                      // Alt Navigasyon
                      AppBottomNavigationBar(
                        currentIndex: _selectedIndex,
                        onTap: (index) {
                          // Soru Çöz butonu (index 4) için özel navigasyon
                          if (index == 4) {
                            // Pro ve kredi kontrolü
                            if (!_canAskQuestion()) {
                              _showNoCreditsDialog(l10n);
                              return;
                            }
                            Navigator.push(
                              context,
                              DarkPageRoute(
                                builder: (context) => const AskQuestionScreen(),
                              ),
                            );
                            return;
                          }
                          
                          setState(() {
                            _selectedIndex = index;
                          });
                          // Dashboard sayfasına (index 0) tıklandığında verileri yenile
                          if (index == 0) {
                            _loadUserData();
                          }
                          // PageView'i ilgili sayfaya kaydır
                          _pageController.animateToPage(
                            index,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ],
                  ),
      ),
    );
  }

  bool _canAskQuestion() {
    // Pro kontrolü
    final isPro = (_usageData?['is_pro'] as bool?) ?? false;
    if (isPro) {
      return true; // Pro kullanıcılar her zaman soru sorabilir
    }
    
    // Kredi kontrolü
    final personalCredits = (_usageData?['personal_credits'] as num?)?.toInt() ?? 0;
    final giftCredits = (_usageData?['gift_credits'] as num?)?.toInt() ?? 0;
    final totalCredits = personalCredits + giftCredits;
    
    // Günlük limit kontrolü
    final dailyLimitFromUsage = (_usageData?['daily_limit'] as num?)?.toInt();
    int effectiveDailyLimit;
    
    if (_userSubscription != null) {
      effectiveDailyLimit = _getDailyLimit();
    } else {
      // Abonelik yoksa, daily_limit değerini kullan (null ise 0 kabul et)
      effectiveDailyLimit = dailyLimitFromUsage ?? 0;
    }
    
    // Günlük limit kontrolü: sadece effectiveDailyLimit > 0 ise soru sorabilir
    // questionsCount kontrolü yapılmıyor, sadece limit 0'dan büyükse izin ver
    final hasDailyLimit = effectiveDailyLimit > 0;
    
    debugPrint('[Dashboard] _canAskQuestion - totalCredits: $totalCredits, effectiveDailyLimit: $effectiveDailyLimit, hasDailyLimit: $hasDailyLimit');
    
    // Kredi varsa veya günlük limiti varsa soru sorabilir
    return totalCredits > 0 || hasDailyLimit;
  }
  
  void _showNoCreditsDialog(AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.noCreditsTitle),
        content: Text(l10n.noCreditsMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Market sayfasına git
              setState(() {
                _selectedIndex = 2; // Market index
              });
              _pageController.animateToPage(
                2,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFbf0000),
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.goToMarket),
          ),
        ],
      ),
    );
  }

  int _getDailyLimit() {
    // Önce user_usage tablosundan daily_limit'i kontrol et
    final usageDailyLimit = (_usageData?['daily_limit'] as num?)?.toInt();
    // 0 değeri de geçerli bir değerdir, bu yüzden sadece null kontrolü yapıyoruz
    if (usageDailyLimit != null) {
      return usageDailyLimit;
    }
    
    final isPro = _usageData?['is_pro'] as bool? ?? false;
    int dailyLimit = 2; // Varsayılan ücretsiz limit
    
    if (isPro || _userSubscription != null) {
      // Pro veya abonelik varsa, entitlements'tan daily_limit al
      try {
        if (_userSubscription != null) {
          // Önce user_subscriptions tablosundaki entitlements'ı kontrol et
          final subEntitlements = _userSubscription!['entitlements'] as Map<String, dynamic>?;
          if (subEntitlements != null) {
            final limit = subEntitlements['daily_limit'] as num?;
            if (limit != null) {
              dailyLimit = limit.toInt();
              return dailyLimit;
            }
          }
          
          // Eğer bulunamadıysa, products tablosundaki entitlements'ı kontrol et
          if (dailyLimit == 2) {
            final products = _userSubscription!['products'];
            if (products != null) {
              Map<String, dynamic>? productData;
              if (products is List && products.isNotEmpty) {
                final firstProduct = products[0];
                if (firstProduct is Map) {
                  productData = Map<String, dynamic>.from(firstProduct);
                }
              } else if (products is Map) {
                productData = Map<String, dynamic>.from(products);
              }
              
              if (productData != null) {
                final entitlements = productData['entitlements'];
                if (entitlements is Map) {
                  final entitlementsMap = Map<String, dynamic>.from(entitlements);
                  final limit = entitlementsMap['daily_limit'] as num?;
                  if (limit != null) {
                    dailyLimit = limit.toInt();
                    return dailyLimit;
                  }
                }
              }
            }
          }
        }
      } catch (e) {
        debugPrint('[Dashboard] Error reading daily_limit in TopBar: $e');
      }
      
      // Pro ise ve limit bulunamadıysa, varsayılan olarak 100
      if (isPro && dailyLimit == 2) {
        dailyLimit = 100; // Varsayılan pro limit
      }
    }
    
    return dailyLimit;
  }

  Widget _buildTopBar(AppLocalizations l10n) {
    final userName = _userData?['full_name'] ?? 'Kullanıcı';
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    // Kredi bilgileri - user_usage tablosundan çek
    final personalCredits = (_usageData?['personal_credits'] as num?)?.toInt() ?? 0;
    final giftCredits = (_usageData?['gift_credits'] as num?)?.toInt() ?? 0;
    final isPro = _usageData?['is_pro'] as bool? ?? false;
    
    // Günlük limit hesaplama: Eğer abonelik varsa abonelikten, yoksa user_usage.daily_limit kullan
    final dailyLimitFromUsage = (_usageData?['daily_limit'] as num?)?.toInt();
    int dailyLimit;
    
    // Abonelik kontrolü
    if (_userSubscription != null) {
      // Abonelik varsa, abonelikten gelen limiti kullan
      dailyLimit = _getDailyLimit();
    } else {
      // Abonelik yoksa, user_usage.daily_limit değerini kullan
      // Eğer daily_limit null ise, varsayılan 2 kullan
      dailyLimit = dailyLimitFromUsage ?? 2;
    }
    
    // Toplam kredi = personal_credits + gift_credits
    final totalCredits = personalCredits + giftCredits;
    
    // Kullanmalık kredi (pro ise null, değilse daily_limit veya totalCredits)
    final usableCredits = isPro ? null : (dailyLimit > 0 ? dailyLimit : totalCredits);
    
    debugPrint('[Dashboard] TopBar - personalCredits: $personalCredits, giftCredits: $giftCredits, totalCredits: $totalCredits, dailyLimit: $dailyLimit, usableCredits: $usableCredits');
    
    return Container(
      padding: EdgeInsets.only(
        left: width * 0.055,
        right: width * 0.022,
        top: height * 0.01,
        bottom: height * 0.015,
      ),
      decoration: BoxDecoration(
        color: _dashboardBackground,
        border: Border(
          bottom: BorderSide(color: _borderColor, width: 1),
        ),
      ),
      child: Row(
        children: [
          // Sol: Hoş Geldin Mesajı ve Avatar (Tıklanabilir)
          Expanded(
            flex: isPro ? 2 : 2,
            child: GestureDetector(
              onTap: () => _showUserProfileMenu(l10n),
              child: Row(
                children: [
                  // Avatar (Turuncu Daire)
                  Container(
                    width: width * 0.11,
                    height: width * 0.11,
                    decoration: BoxDecoration(
                      color: _orangeAccent,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.022),
                  // Hoş Geldin Mesajı ve Level
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.welcomeGreeting,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: width * 0.033,
                            fontWeight: FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: height * 0.002),
                        Text(
                          userName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.039,
                            fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Orta: Kredi Sayısı (Tam Ortada, Zil Hizasında)
          Expanded(
            flex: isPro ? 2 : 1,
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.account_balance_wallet,
                    color: isPro ? _orangeAccent : Colors.blue[300],
                    size: width * 0.056,
                  ),
                  SizedBox(width: width * 0.011),
                  if (isPro)
                    Flexible(
                      child: Text(
                        l10n.premium,
                        style: TextStyle(
                          color: _orangeAccent,
                          fontSize: width * 0.044,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.visible,
                      ),
                    )
                  else
                    Flexible(
                      child: Text(
                        usableCredits != null ? '$usableCredits' : (totalCredits > 0 ? '$totalCredits' : '0'),
                        style: TextStyle(
                          color: Colors.blue[300],
                          fontSize: width * 0.044,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            ),
          ),
          
          // Sağ: Bildirim ve Ayarlar
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: width * 0.067,
                ),
                onPressed: () => _showNotificationsDialog(l10n),
              ),
              SizedBox(width: width * 0.011),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.settings_outlined,
                  color: Colors.white,
                  size: width * 0.067,
                ),
                onPressed: () => _showSettingsMenu(l10n),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Büyük ve Gradyanlı Kalan Kredi Kartı
  Widget _buildRemainingCreditsCard(AppLocalizations l10n) {
    final dailyCount = (_usageData?['daily_count'] as num?)?.toInt() ?? 2;
    final isPro = _usageData?['is_pro'] as bool? ?? false;
    final personalCredits = (_usageData?['personal_credits'] as num?)?.toInt() ?? 0;
    final giftCredits = (_usageData?['gift_credits'] as num?)?.toInt() ?? 0;
    final totalCredits = personalCredits + giftCredits;
    final remainingCredits = isPro ? null : (dailyCount > 0 ? dailyCount : totalCredits);
    final totalFreeAsked = (_usageData?['total_free_asked'] as num?)?.toInt() ?? 0;
    
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF7B2CBF), // Mor
            const Color(0xFF4361EE), // Mavi
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7B2CBF).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.remainingCredits,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isPro)
                      const Text(
                        '∞',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    else ...[
                      Text(
                        '$remainingCredits',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (totalCredits > 0 && dailyCount == 0) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            if (personalCredits > 0)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '${l10n.personal} $personalCredits',
                                  style: TextStyle(
                                    color: Colors.blue[200],
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            if (giftCredits > 0)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.purple.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '${l10n.giftLabel} $giftCredits',
                                  style: TextStyle(
                                    color: Colors.purple[200],
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.help_outline,
                      color: Colors.white.withOpacity(0.8),
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.totalQuestions(totalFreeAsked),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.account_balance_wallet,
              color: Colors.white,
              size: 40,
            ),
          ),
        ],
      ),
    );
  }

  // "Hemen bir soru tara" Empty State
  Widget _buildAskQuestionEmptyState(AppLocalizations l10n) {
    return GestureDetector(
      onTap: () {
        // Pro ve kredi kontrolü
        if (!_canAskQuestion()) {
          _showNoCreditsDialog(l10n);
          return;
        }
        Navigator.push(
          context,
          DarkPageRoute(
            builder: (context) => const AskQuestionScreen(),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: _cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _borderColor),
        ),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.camera_alt,
                color: Colors.red,
                size: 40,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.scanQuestionNow,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.openCameraAndScan,
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildScheduleCard(AppLocalizations l10n) {
    final dailyCount = _usageData?['daily_count'] ?? 2;
    final isPro = _usageData?['is_pro'] ?? false;
    final maxQuota = isPro ? double.infinity : 2;
    // Kalan kredi = dailyCount, kullanılan = maxQuota - dailyCount
    // Negatif değerleri önlemek için clamp kullan
    final used = isPro 
        ? 0 
        : (maxQuota - dailyCount).clamp(0.0, maxQuota.toDouble()).toInt();
    final percentage = isPro || maxQuota == 0 
        ? 0.0 
        : (used / maxQuota).clamp(0.0, 1.0);
    final remaining = isPro ? double.infinity : (maxQuota - used);
    
    return GestureDetector(
      onTap: () {
        // Detay sayfasına yönlendirme
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Detaylı kullanım istatistikleri yakında eklenecek'),
            backgroundColor: Colors.blue,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Günlük Hedef",
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                // Dairesel Progress Indicator
                if (!isPro)
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: CircularProgressIndicator(
                            value: percentage.clamp(0.0, 1.0),
                            strokeWidth: 12,
                            backgroundColor: _progressBackground,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$used',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '/ $maxQuota',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.6),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                else
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: CircularProgressIndicator(
                            value: 1.0,
                            strokeWidth: 12,
                            backgroundColor: _progressBackground,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                          ),
                        ),
                        const Icon(
                          Icons.all_inclusive,
                          color: Colors.white,
                          size: 40,
                        ),
                      ],
                    ),
                  ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isPro ? 'Sınırsız Soru' : 'Soru Soruldu',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isPro 
                          ? l10n.unlimitedQuestionsPro
                          : remaining > 0
                            ? l10n.todayQuestionsProgress(used.toInt(), remaining.toInt())
                            : l10n.todayGoalReached(used.toInt()),
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (dailyCount == 0 && !isPro) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.orange.withOpacity(0.9),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.quotaFullPro,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 13,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Pro üyelik yakında eklenecek'),
                            backgroundColor: Colors.orange,
                          ),
                        );
                      },
                      child: const Text(
                        'Ücretsiz Deneme',
                        style: TextStyle(color: Colors.orange),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceMetrics(AppLocalizations l10n) {
    // Retention hesaplama (örnek: son ay)
    final retention = 13; // Örnek değer
    final productivity = 45; // Örnek değer
    
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Retention detayları yakında eklenecek'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
            child: _buildMetricCard(
              title: 'Retention',
              subtitle: 'Son Ay',
              value: '$retention%',
              color: _cardBackground,
              sparklineData: [10, 12, 11, 13, 12, 13], // Örnek bar chart verisi
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Productivity detayları yakında eklenecek'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
            child: _buildMetricCard(
              title: 'Productivity',
              subtitle: 'Son Ay',
              value: '$productivity%',
              color: _cardBackground,
              sparklineData: [40, 42, 43, 44, 45, 45], // Örnek bar chart verisi
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String subtitle,
    required String value,
    double? percentage,
    required Color color,
    List<int>? sparklineData,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (percentage != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: percentage,
                backgroundColor: _progressBackground,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                minHeight: 6,
              ),
            ),
          ],
          if (sparklineData != null && sparklineData.isNotEmpty) ...[
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: CustomPaint(
                painter: BarChartPainter(sparklineData),
                child: Container(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // Kulüpler sayfası içeriği
  Widget _buildClubsContent() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildClubCard(
          'Matematik Odası',
          'Matematik sorularınızı paylaşın ve yardımlaşın',
          Icons.calculate,
          Colors.blue,
        ),
        const SizedBox(height: 16),
        _buildClubCard(
          'YKS Tayfa',
          'YKS hazırlık için birlikte çalışalım',
          Icons.school,
          Colors.red,
        ),
        const SizedBox(height: 16),
        _buildClubCard(
          'Fizik Kulübü',
          'Fizik soruları ve tartışmalar',
          Icons.science,
          Colors.orange,
        ),
        const SizedBox(height: 16),
        _buildClubCard(
          'Kimya Laboratuvarı',
          'Kimya sorularınızı burada paylaşın',
          Icons.biotech,
          Colors.green,
        ),
      ],
    );
  }

  Widget _buildClubCard(
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title açılıyor...'),
            backgroundColor: color,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _borderColor),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  // Market sayfası içeriği - Sadece body (AppBar yok)
  Widget _buildMarketContent() {
    return const MarketScreen();
  }

  // Profil sayfası içeriği - Sadece body (AppBar yok)
  Widget _buildProfileContent() {
    return const ProfileScreen();
  }

  // Ana Başlık - Bahamut Dünyası
  Widget _buildMainTitle(AppLocalizations? l10n) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n?.bahamutWorld ?? 'Bahamut Dünyası',
          style: TextStyle(
            color: Colors.white,
            fontSize: width * 0.078,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: height * 0.01),
        Text(
          l10n?.todayWhichLesson ?? 'Bugün hangi dersi hallediyoruz?',
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: width * 0.044,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // En Ucuz Krediler Bölümü
  Widget _buildCheapestCreditsSection(AppLocalizations l10n) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _loadCheapestProducts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(
            height: height * 0.25,
            child: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(_orangeAccent),
              ),
            ),
          );
        }
        
        if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox.shrink();
        }
        
        final products = snapshot.data!;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
                Icon(Icons.local_offer, color: _orangeAccent, size: width * 0.067),
                SizedBox(width: width * 0.022),
                Text(
                  l10n.creditPackages,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.056,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.02),
                SizedBox(
              height: height * 0.25,
              child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  final price = (product['reference_price_try'] as num).toDouble();
                  final entitlements = product['entitlements'] as Map<String, dynamic>? ?? {};
                  final creditAmount = entitlements['credit_amount'] as int? ?? 0;
    
    return Container(
      width: width * 0.44,
                    margin: EdgeInsets.only(right: width * 0.033),
      padding: EdgeInsets.all(width * 0.044),
      decoration: BoxDecoration(
        color: _cardBackground,
        borderRadius: BorderRadius.circular(width * 0.044),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: width * 0.089,
                height: width * 0.089,
                decoration: BoxDecoration(
                  color: _orangeAccent,
                  borderRadius: BorderRadius.circular(width * 0.022),
                ),
                child: Center(
                  child: Text(
                                  '${index + 1}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: width * 0.044,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
                            if (index == 0 && products.length > 1)
                Flexible(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.022,
                      vertical: height * 0.005,
                    ),
                    decoration: BoxDecoration(
                      color: _orangeAccent,
                      borderRadius: BorderRadius.circular(width * 0.033),
                    ),
                    child: Text(
                                    (l10n.mostPopular ?? 'POPÜLER').toUpperCase(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.028,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Flexible(
            child: Text(
                            '$creditAmount ${l10n.credits ?? 'Kredi'}',
              style: TextStyle(
                color: Colors.white,
                fontSize: width * 0.05,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: height * 0.005),
          Text(
                          '₺${price.toStringAsFixed(2)}',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: width * 0.044,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: height * 0.015),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                              // Market ekranına git
                              setState(() {
                                _selectedIndex = 2; // Market
                              });
                              _pageController.animateToPage(
                                2,
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _orangeAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(width * 0.033),
                ),
                padding: EdgeInsets.symmetric(vertical: height * 0.015),
              ),
              child: Text(
                              l10n.buy ?? 'Satın Al',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: width * 0.039,
                ),
              ),
            ),
          ),
        ],
      ),
    );
                },
                    ),
                  ),
                ],
        );
      },
    );
  }
  
  Future<List<Map<String, dynamic>>> _loadCheapestProducts() async {
    try {
      if (!Supabase.instance.isInitialized) {
        return [];
      }
      
      final supabase = Supabase.instance.client;
      final platform = Platform.isAndroid ? 'android' : (Platform.isIOS ? 'ios' : 'web');
      
      // En ucuz 3 ürünü çek
      final response = await supabase
          .from('products')
          .select('*')
          .eq('is_active', true)
          .eq('platform', platform)
          .order('reference_price_try', ascending: true)
          .limit(3);
      
      // Flutter tarafında giftOnly olmayanları filtrele
      final products = (response as List<dynamic>)
          .map((json) => json as Map<String, dynamic>)
          .where((product) => (product['gift_only'] as bool? ?? false) == false)
          .toList();
      
      return products;
    } catch (e) {
      debugPrint('[Dashboard] Error loading cheapest products: $e');
      return [];
    }
  }

  // Son Aktivitelerin Bölümü
  Widget _buildRecentActivitiesSection(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.history, color: _orangeAccent, size: 24),
            const SizedBox(width: 8),
            Text(
              l10n.recentActivities,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_recentActivities.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: _cardBackground,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _borderColor),
            ),
            child: Center(
              child: Text(
                l10n.noActivitiesYet,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 14,
                ),
              ),
            ),
          )
        else
          ..._recentActivities.asMap().entries.map((entry) {
            final index = entry.key;
            final activity = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: index < _recentActivities.length - 1 ? 12 : 0),
              child: _buildActivityCard(
                icon: activity['icon'] as IconData,
                iconColor: activity['iconColor'] as Color,
                title: activity['title'] as String,
                subtitle: _formatActivitySubtitle(activity),
                rightText: activity['rightText'] as String,
              ),
            );
          }),
      ],
    );
  }

  String _formatActivitySubtitle(Map<String, dynamic> activity) {
    final timestamp = activity['timestamp'] as String?;
    if (timestamp == null) {
      return activity['subtitle'] as String? ?? '';
    }

    try {
      final dateTime = DateTime.parse(timestamp);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inDays > 0) {
        return '${difference.inDays} gün önce • ${activity['subtitle']}';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} saat önce • ${activity['subtitle']}';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes} dakika önce • ${activity['subtitle']}';
      } else {
        return 'Az önce • ${activity['subtitle']}';
      }
    } catch (e) {
      return activity['subtitle'] as String? ?? '';
    }
  }

  // Aktivite Kartı
  Widget _buildActivityCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String rightText,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            rightText,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Günlük Kullanım Kartı
  Widget _buildDailyProgressCard(AppLocalizations l10n) {
    // Günlük soru sayısı
    final questionsCount = (_dailyUsage?['questions_count'] as num?)?.toInt() ?? 0;
    
    // Günlük limit hesaplama: Eğer abonelik varsa abonelikten, yoksa user_usage.daily_limit kullan
    final dailyLimitFromUsage = (_usageData?['daily_limit'] as num?)?.toInt();
    
    int effectiveDailyLimit;
    
    // Abonelik kontrolü
        if (_userSubscription != null) {
      // Abonelik varsa, abonelikten gelen limiti kullan
      effectiveDailyLimit = _getDailyLimit();
    } else {
      // Abonelik yoksa, user_usage.daily_limit değerini kullan
      // Eğer daily_limit null ise, varsayılan 2 kullan
      effectiveDailyLimit = dailyLimitFromUsage ?? 2;
    }
    
    debugPrint('[Dashboard] DailyProgressCard - dailyLimitFromUsage: $dailyLimitFromUsage, effectiveDailyLimit: $effectiveDailyLimit, questionsCount: $questionsCount');
    
    // Kalan soru sayısı gösterimi: her zaman daily_limit değerini göster
    final remaining = effectiveDailyLimit;
    
    debugPrint('[Dashboard] DailyProgressCard - remaining (display): $remaining (effectiveDailyLimit: $effectiveDailyLimit)');
    
    // Progress yüzdesi: çözülen / (çözülen + daily_limit)
    final total = questionsCount + effectiveDailyLimit;
    final progress = total > 0 ? (questionsCount / total).clamp(0.0, 1.0) : 0.0;
    final progressPercent = (progress * 100).toInt();
    
    debugPrint('[Dashboard] DailyProgressCard - Progress Calculation: questionsCount=$questionsCount, effectiveDailyLimit=$effectiveDailyLimit, total=$total, progress=$progress, progressPercent=$progressPercent%');
    
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return Container(
      padding: EdgeInsets.all(width * 0.056),
      decoration: BoxDecoration(
        color: _cardBackground,
        borderRadius: BorderRadius.circular(width * 0.056),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık ve "Bugün" yazısı
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.trending_up,
                    color: _orangeAccent,
                    size: width * 0.067,
                  ),
                  SizedBox(width: width * 0.022),
                  Text(
                    l10n.dailyProgress,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: width * 0.05,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                l10n.today,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: width * 0.039,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.03),
          
          // Dairesel Progress ve Bilgiler
          Row(
            children: [
              // Dairesel Progress Indicator
              SizedBox(
                width: width * 0.33,
                height: width * 0.33,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: width * 0.33,
                      height: width * 0.33,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: width * 0.033,
                        backgroundColor: _progressBackground,
                        valueColor: AlwaysStoppedAnimation<Color>(_orangeAccent),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$progressPercent%',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.067,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.002),
                        Text(
                          l10n.goal,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: width * 0.033,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: width * 0.067),
              
              // Çözülen ve Kalan Soru Bilgileri
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Çözülen Soru
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.solved,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: width * 0.033,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        Text(
                          '$questionsCount ${l10n.questions}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.056,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.025),
                    // Kalan Soru Sayısı
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.remaining,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: width * 0.033,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: height * 0.005),
                        Text(
                          '$remaining ${l10n.questions}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.056,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Kaldırıldı: Hediye özelliği daha sonra eklenecek

  // Bildirimler Dialog
  Future<void> _showNotificationsDialog(AppLocalizations l10n) async {
    // Bildirimleri yükle (gelecekte veritabanından)
    List<Map<String, dynamic>> notifications = [];
    
    try {
      if (Supabase.instance.isInitialized) {
        final supabase = Supabase.instance.client;
        final currentUser = supabase.auth.currentUser;
        
        if (currentUser != null) {
          // Bekleyen hediyeler bildirimi
          final pendingGifts = await supabase
              .from('pending_gifts')
              .select('*, products(name)')
              .eq('receiver_id', currentUser.id)
              .eq('status', 'pending')
              .order('created_at', ascending: false)
              .limit(10);

          for (final gift in pendingGifts) {
            final product = gift['products'] as Map<String, dynamic>?;
            final productName = product?['name'] as String? ?? 'Hediye';
            notifications.add({
              'type': 'gift',
              'title': 'Yeni Hediye!',
              'message': '$productName paketi size hediye edildi',
              'timestamp': gift['created_at'],
              'icon': Icons.card_giftcard,
              'color': Colors.purple,
            });
          }

        }
      }
    } catch (e) {
      debugPrint('[Dashboard] Error loading notifications: $e');
    }

    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      backgroundColor: _cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Bildirimler',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (notifications.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32.0),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.notifications_none,
                        size: 64,
                        color: Colors.white.withOpacity(0.3),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Henüz bildirim yok',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _dashboardBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _borderColor),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: (notification['color'] as Color).withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              notification['icon'] as IconData,
                              color: notification['color'] as Color,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notification['title'] as String,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  notification['message'] as String,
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
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Ayarlar Menüsü
  Future<void> _showSettingsMenu(AppLocalizations l10n) async {
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      backgroundColor: _cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Ayarlar',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.white),
              title: const Text(
                'Profil',
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.white70),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _selectedIndex = 3; // Profil
                });
                _pageController.animateToPage(
                  3,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications, color: Colors.white),
              title: const Text(
                'Bildirim Ayarları',
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.white70),
              onTap: () {
                Navigator.pop(context);
                // Profil ekranındaki bildirim ayarlarına git
                setState(() {
                  _selectedIndex = 3; // Profil
                });
                _pageController.animateToPage(
                  3,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.language, color: Colors.white),
              title: const Text(
                'Dil',
                style: TextStyle(color: Colors.white),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.white70),
              onTap: () {
                Navigator.pop(context);
                // Dil ayarları (gelecekte eklenebilir)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Dil ayarları yakında eklenecek'),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Çıkış Yap',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pop(context);
                _logout();
              },
            ),
          ],
        ),
      ),
    );
  }

  // Kullanıcı Profil Menüsü (Üstten Açılır)
  Future<void> _showUserProfileMenu(AppLocalizations l10n) async {
    final userName = _userData?['full_name'] ?? 'Kullanıcı';
    final shortId = _userData?['short_id'] as String?;
    
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.4,
        minChildSize: 0.3,
        maxChildSize: 0.7,
        builder: (context, scrollController) => Container(
          decoration: BoxDecoration(
            color: _cardBackground,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Üst çubuk (sürüklenebilir)
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Kullanıcı Bilgileri
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  userName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (shortId != null) ...[
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.red.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: Colors.red.withOpacity(0.5),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      'ID: $shortId',
                                      style: TextStyle(
                                        color: Colors.red[300],
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // Hızlı Erişim Butonları
                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickActionButton(
                              icon: Icons.person,
                              label: 'Profil',
                              onTap: () {
                                Navigator.pop(context);
                                setState(() {
                                  _selectedIndex = 3;
                                });
                                _pageController.animateToPage(
                                  3,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildQuickActionButton(
                              icon: Icons.settings,
                              label: 'Ayarlar',
                              onTap: () {
                                Navigator.pop(context);
                                _showSettingsMenu(l10n);
                              },
                            ),
                          ),
                        ],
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
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _dashboardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _borderColor),
        ),
        child: Column(
          children: [
            Icon(icon, color: _orangeAccent, size: 24),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Bar Chart grafik çizimi için CustomPainter
class BarChartPainter extends CustomPainter {
  final List<int> data;
  
  BarChartPainter(this.data);
  
  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;
    
    final minValue = data.reduce((a, b) => a < b ? a : b).toDouble();
    final maxValue = data.reduce((a, b) => a > b ? a : b).toDouble();
    final range = maxValue - minValue;
    
    if (range == 0) return;
    
    final barWidth = (size.width - (data.length - 1) * 4) / data.length;
    final barSpacing = 4.0;
    
    for (int i = 0; i < data.length; i++) {
      final normalizedValue = (data[i] - minValue) / range;
      final barHeight = normalizedValue * size.height;
      final x = i * (barWidth + barSpacing);
      final y = size.height - barHeight;
      
      final paint = Paint()
        ..color = Colors.blue.withOpacity(0.7)
        ..style = PaintingStyle.fill;
      
      // Bar'ı yuvarlatılmış köşelerle çiz
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, y, barWidth, barHeight),
        const Radius.circular(2),
      );
      
      canvas.drawRRect(rect, paint);
    }
  }
  
  @override
  bool shouldRepaint(BarChartPainter oldDelegate) {
    return oldDelegate.data != data;
  }
}
