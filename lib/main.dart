import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'l10n/app_localizations.dart';
import 'utils/notification_service.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // .env dosyasından Supabase ayarlarını yükle
  try {
  await dotenv.load(fileName: '.env');
  } catch (e) {
    // .env dosyası bulunamazsa veya yüklenemezse devam et
    // Supabase bağlantısı yapılandırılmamış olabilir
  }

  // Supabase'i yalnızca geçerli URL ve key varsa başlat
  final supabaseUrl = dotenv.env['SUPABASE_URL'] ?? '';
  final supabaseKey = dotenv.env['SUPABASE_PUBLISHABLE_KEY'] ?? '';
  
  if (supabaseUrl.isNotEmpty && supabaseKey.isNotEmpty && 
      supabaseUrl != 'your_supabase_url_here' && 
      supabaseKey != 'your_supabase_anon_key_here') {
    try {
  await Supabase.initialize(
        url: supabaseUrl,
        anonKey: supabaseKey,
        authOptions: const FlutterAuthClientOptions(
          // Oturum kalıcılığı için localStorage kullan (varsayılan: FlutterSecureStorage)
          // Token'ı otomatik yenile (varsayılan: true)
          autoRefreshToken: true,
        ),
  );
    } catch (e) {
      // Supabase başlatma hatası
    }
  }

  // OneSignal Başlatma Kodu
  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  OneSignal.initialize("6299e345-98af-40fd-b7bc-4695f65aa9a2");
  OneSignal.Notifications.requestPermission(true); // Kullanıcıdan bildirim izni ister

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
  
  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;
  ThemeMode _themeMode = ThemeMode.dark; // Varsayılan dark
  
  @override
  void initState() {
    super.initState();
    _loadSavedSettings();
    // Uygulama açıldığında OneSignal'a kullanıcı ID'sini tanıt (eğer giriş yapmışsa)
    _checkAndLoginToOneSignal();
  }
  
  void _checkAndLoginToOneSignal() {
    // Supabase oturumunu kontrol edelim
    if (Supabase.instance.isInitialized) {
      final session = Supabase.instance.client.auth.currentSession;
      
      if (session != null) {
        // Kullanıcı giriş yapmış, OneSignal'a ID'yi tanıt
        NotificationService.loginToOneSignal();
      } else {
        debugPrint("🛑 KONTROL: Kullanıcı giriş yapmamış, OneSignal'a ID gönderilmedi.");
      }
    }
  }
  
  Future<void> _loadSavedSettings() async {
    if (!Supabase.instance.isInitialized) {
      // Supabase başlatılmamışsa varsayılan ayarları kullan
      return;
    }
    
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      
      if (currentUser != null) {
        final settingsResponse = await supabase
            .from('user_settings')
            .select('locale, theme')
            .eq('user_id', currentUser.id)
            .maybeSingle();
        
        if (settingsResponse != null) {
          // Locale yükle
          if (settingsResponse['locale'] != null) {
            final localeCode = settingsResponse['locale'] as String;
            if (mounted) {
              setState(() {
                _locale = Locale(localeCode);
              });
            }
          }
          
          // Tema yükle
          if (settingsResponse['theme'] != null) {
            final themeString = settingsResponse['theme'] as String;
            if (mounted) {
              setState(() {
                _themeMode = _parseThemeMode(themeString);
              });
            }
          }
        }
      }
    } catch (e) {
      // Hata durumunda varsayılan ayarlar kullanılacak
    }
  }
  
  ThemeMode _parseThemeMode(String theme) {
    switch (theme) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.dark;
    }
  }
  
  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }
  
  void setThemeMode(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }
  
  void updateTheme(String theme) {
    setState(() {
      _themeMode = _parseThemeMode(theme);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      locale: _locale,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('tr'),
        Locale('en'),
        Locale('zh'),
        Locale('id'),
        Locale('es'),
        Locale('de'),
        Locale('ru'),
        Locale('fr'),
        Locale('it'),
        Locale('pt'),
        Locale('ja'),
        Locale('ko'),
        Locale('ar'),
        Locale('nl'),
        Locale('pl'),
      ],
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        // Eğer kullanıcı bir dil seçtiyse onu kullan
        if (_locale != null) {
          return _locale;
        }
        
        // 1) Telefon dilini algıla: supportedLocales içinde aynı languageCode varsa onu kullan
        if (deviceLocale != null) {
          for (final supported in supportedLocales) {
            if (supported.languageCode == deviceLocale.languageCode) {
              return supported;
            }
          }
        }

        // 2) Eğer seçenekler arasında yoksa global varsayılan: EN
        return const Locale('en');
      },
      themeMode: _themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black87),
          titleTextStyle: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF212121), // Dark background
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF212121),
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000), // 2 saniye fade-in
    );

    // Sadece fade-in animasyonu (fade-out yok)
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    // Animasyon bitince oturum kontrolü yap ve uygun ekrana yönlendir
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        // Animasyon tamamlandıktan sonra kısa bir gecikme ile dashboard'a geç
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            _checkAuthAndNavigate();
          }
        });
      }
    });

    // İlk frame render edildikten hemen sonra animasyonu başlat
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  Future<void> _checkAuthAndNavigate() async {
    // Supabase oturum kontrolü
    if (Supabase.instance.isInitialized) {
      final supabase = Supabase.instance.client;
      
      try {
        // ÖNCE: auth.users'da kullanıcı var mı kontrol et (en güvenli yöntem)
        final authUserResponse = await supabase.auth.getUser();
        
        if (authUserResponse.user == null) {
          // auth.users'da kullanıcı yok → token "zombi" → signOut + Login
          try {
            await supabase.auth.signOut();
          } catch (e) {
            // Session temizleme hatası
          }
          if (mounted) {
            _navigateToScreen(const LoginScreen());
          }
          return;
        }
        
        // auth.users'da kullanıcı var
        final authUser = authUserResponse.user;
        if (authUser == null) {
          // Bu durum teorik olarak olmamalı ama güvenlik için kontrol ediyoruz
          try {
            await supabase.auth.signOut();
          } catch (e) {
            // Session temizleme hatası
          }
          if (mounted) {
            _navigateToScreen(const LoginScreen());
          }
          return;
        }
        
        // İSTEĞE BAĞLI: public.users profil kaydı var mı kontrol et
        try {
          await supabase
              .from('users')
              .select('id')
              .eq('id', authUser.id)
              .maybeSingle();
        } catch (e) {
          // Profil kontrolü başarısız olsa bile devam et
        }
        
        // auth.users'da kullanıcı var → Dashboard'a git
        if (mounted) {
          _navigateToScreen(const DashboardScreen());
        }
      } catch (e) {
        // getUser() hatası → token geçersiz → signOut + Login
        try {
          await supabase.auth.signOut();
        } catch (signOutError) {
          // Session temizleme hatası
        }
        if (mounted) {
          _navigateToScreen(const LoginScreen());
        }
      }
    } else {
      // Supabase başlatılmamışsa Login'e yönlendir
      if (mounted) {
        _navigateToScreen(const LoginScreen());
      }
    }
  }

  void _navigateToScreen(Widget targetScreen) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => targetScreen,
            transitionDuration: const Duration(milliseconds: 1200),
            reverseTransitionDuration: const Duration(milliseconds: 1200),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              // Fade + Slide kombinasyonu - daha yumuşak
              final fadeAnimation = Tween<double>(
                begin: 0.0,
                end: 1.0,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOut,
              ));

              final slideAnimation = Tween<Offset>(
                begin: const Offset(0.0, 0.05),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ));

              return FadeTransition(
                opacity: fadeAnimation,
                child: SlideTransition(
                  position: slideAnimation,
                  child: child,
                ),
              );
            },
          ),
        );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Center(
          child: Text(
                'Bahamut',
            style: GoogleFonts.poppins(
              color: const Color(0xFFbf0000),
              fontSize: 64,
                  fontWeight: FontWeight.bold,
              letterSpacing: 2.0,
              ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}