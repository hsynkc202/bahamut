import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import '../l10n/app_localizations.dart';
import '../utils/image_metadata_remover.dart';

// Beyin ikonu için CustomPainter
class BrainIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFbf0000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    final glowPaint = Paint()
      ..color = const Color(0xFFbf0000).withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    // Dış glow
    canvas.drawCircle(center, radius + 5, glowPaint);

    // Beyin şekli (basitleştirilmiş)
    final path = Path();
    path.moveTo(center.dx, center.dy - radius * 0.8);
    path.quadraticBezierTo(
      center.dx - radius * 0.6,
      center.dy - radius * 0.4,
      center.dx - radius * 0.7,
      center.dy,
    );
    path.quadraticBezierTo(
      center.dx - radius * 0.5,
      center.dy + radius * 0.3,
      center.dx - radius * 0.3,
      center.dy + radius * 0.5,
    );
    path.quadraticBezierTo(
      center.dx,
      center.dy + radius * 0.6,
      center.dx + radius * 0.3,
      center.dy + radius * 0.5,
    );
    path.quadraticBezierTo(
      center.dx + radius * 0.5,
      center.dy + radius * 0.3,
      center.dx + radius * 0.7,
      center.dy,
    );
    path.quadraticBezierTo(
      center.dx + radius * 0.6,
      center.dy - radius * 0.4,
      center.dx,
      center.dy - radius * 0.8,
    );
    path.close();

    canvas.drawPath(path, paint);

    // İç detaylar (beyin kıvrımları)
    final innerPaint = Paint()
      ..color = const Color(0xFFbf0000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Sol kıvrım
    final leftPath = Path();
    leftPath.moveTo(center.dx - radius * 0.4, center.dy - radius * 0.2);
    leftPath.quadraticBezierTo(
      center.dx - radius * 0.5,
      center.dy,
      center.dx - radius * 0.3,
      center.dy + radius * 0.2,
    );
    canvas.drawPath(leftPath, innerPaint);

    // Sağ kıvrım
    final rightPath = Path();
    rightPath.moveTo(center.dx + radius * 0.4, center.dy - radius * 0.2);
    rightPath.quadraticBezierTo(
      center.dx + radius * 0.5,
      center.dy,
      center.dx + radius * 0.3,
      center.dy + radius * 0.2,
    );
    canvas.drawPath(rightPath, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ChatMessage {
  final String id;
  final bool isUser;
  final String? text;
  final XFile? image;
  final DateTime timestamp;
  final bool isLoading;

  ChatMessage({
    required this.id,
    required this.isUser,
    this.text,
    this.image,
    required this.timestamp,
    this.isLoading = false,
  });
}

class AskQuestionScreen extends StatefulWidget {
  const AskQuestionScreen({super.key});

  @override
  State<AskQuestionScreen> createState() => _AskQuestionScreenState();
}

class _AskQuestionScreenState extends State<AskQuestionScreen> {
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _textController = TextEditingController();
  bool _isProcessing = false;
  XFile? _selectedImageForSend;
  
  // Polling için state değişkenleri
  Timer? _solvePollTimer;
  bool _isPollingSolve = false;
  String? _activeSolveJobId;

  @override
  void dispose() {
    _solvePollTimer?.cancel();
    _scrollController.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<int?> _checkDailyLimit() async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      
      if (currentUser == null) {
        return null;
      }

      int? dailyLimit;

      // 1. ÖNCE user_usage tablosundan çek (en güncel değer burada olmalı)
      try {
        debugPrint('[AskQuestion] Checking user_usage table first...');
        final usageResponse = await supabase
            .from('user_usage')
            .select('daily_limit, is_pro')
            .eq('user_id', currentUser.id)
            .maybeSingle();

        debugPrint('[AskQuestion] user_usage response: $usageResponse');
        
        if (usageResponse != null) {
          final usageDailyLimit = usageResponse['daily_limit'];
          final isPro = usageResponse['is_pro'] as bool? ?? false;
          
          debugPrint('[AskQuestion] usageDailyLimit: $usageDailyLimit (type: ${usageDailyLimit.runtimeType})');
          debugPrint('[AskQuestion] isPro: $isPro');
          
          // 0 değeri de geçerli bir değer, null kontrolü yaparken dikkatli olmalıyız
          if (usageDailyLimit != null) {
            if (usageDailyLimit is int) {
              dailyLimit = usageDailyLimit; // 0 değeri de dahil
              debugPrint('[AskQuestion] ✅ Found daily_limit from user_usage: $dailyLimit');
            } else if (usageDailyLimit is num) {
              dailyLimit = usageDailyLimit.toInt(); // 0 değeri de dahil
              debugPrint('[AskQuestion] ✅ Found daily_limit from user_usage (converted): $dailyLimit');
            }
          }
          
          // Eğer dailyLimit hala null ise ve pro ise, varsayılan olarak 100
          if (isPro && dailyLimit == null) {
            dailyLimit = 100;
            debugPrint('[AskQuestion] Using default pro limit: $dailyLimit');
          }
        } else {
          debugPrint('[AskQuestion] No user_usage record found');
        }
      } catch (e, stackTrace) {
        debugPrint('[AskQuestion] Error reading user_usage daily_limit: $e');
        debugPrint('[AskQuestion] Stack trace: $stackTrace');
      }

      // 2. Eğer user_usage'tan bulunamadıysa, user_subscriptions tablosundaki entitlements'ı kontrol et
      if (dailyLimit == null) {
        try {
          debugPrint('[AskQuestion] Checking user_subscriptions for user_id: ${currentUser.id}');
          final subscriptionResponse = await supabase
              .from('user_subscriptions')
              .select('*, products(*)')
              .eq('user_id', currentUser.id)
              .eq('is_active', true)
              .maybeSingle();

          debugPrint('[AskQuestion] Subscription response: ${subscriptionResponse != null ? "found" : "not found"}');
          
          if (subscriptionResponse != null) {
            debugPrint('[AskQuestion] Full subscription response: $subscriptionResponse');
            
            // Önce user_subscriptions tablosundaki entitlements'ı kontrol et
            final subEntitlements = subscriptionResponse['entitlements'] as Map<String, dynamic>?;
            debugPrint('[AskQuestion] subEntitlements: $subEntitlements');
            
            if (subEntitlements != null) {
              final limit = subEntitlements['daily_limit'] as num?;
              debugPrint('[AskQuestion] daily_limit from subEntitlements: $limit');
              if (limit != null) {
                dailyLimit = limit.toInt();
                debugPrint('[AskQuestion] ✅ Found daily_limit from user_subscriptions.entitlements: $dailyLimit');
              }
            }
            
            // Eğer bulunamadıysa, products tablosundaki entitlements'ı kontrol et
            if (dailyLimit == null) {
              final products = subscriptionResponse['products'];
              debugPrint('[AskQuestion] products: $products');
              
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
                
                debugPrint('[AskQuestion] productData: $productData');
                
                if (productData != null) {
                  final entitlements = productData['entitlements'];
                  debugPrint('[AskQuestion] product entitlements: $entitlements');
                  
                  if (entitlements is Map) {
                    final entitlementsMap = Map<String, dynamic>.from(entitlements);
                    final limit = entitlementsMap['daily_limit'] as num?;
                    debugPrint('[AskQuestion] daily_limit from product entitlements: $limit');
                    if (limit != null) {
                      dailyLimit = limit.toInt();
                      debugPrint('[AskQuestion] ✅ Found daily_limit from products.entitlements: $dailyLimit');
                    }
                  }
                }
              }
            }
          } else {
            debugPrint('[AskQuestion] No active subscription found');
          }
        } catch (e, stackTrace) {
          debugPrint('[AskQuestion] Error reading subscription daily_limit: $e');
          debugPrint('[AskQuestion] Stack trace: $stackTrace');
        }
      }

      // 3. Varsayılan değer (sadece hiçbir yerden değer bulunamazsa)
      // NOT: 0 değeri geçerli bir değerdir, sadece null ise varsayılan değer atanır
      if (dailyLimit == null) {
        dailyLimit = 2; // Varsayılan ücretsiz limit (sadece null ise)
        debugPrint('[AskQuestion] Using default free limit: $dailyLimit (because dailyLimit was null)');
      } else {
        debugPrint('[AskQuestion] Using daily_limit from database: $dailyLimit (including 0)');
      }

      debugPrint('[AskQuestion] ==========================================');
      debugPrint('[AskQuestion] FINAL Daily limit: $dailyLimit');
      debugPrint('[AskQuestion] ==========================================');
      return dailyLimit;
    } catch (e) {
      debugPrint('[AskQuestion] Error checking daily_limit: $e');
      return null;
    }
  }

  /// Kullanıcının soru sorup soramayacağını kontrol eder
  Future<bool> _canAskQuestion() async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      
      if (currentUser == null) {
        return false;
      }

      // Kullanım bilgilerini yükle
      final usageResponse = await supabase
          .from('user_usage')
          .select('is_pro, personal_credits, gift_credits, daily_limit')
          .eq('user_id', currentUser.id)
          .maybeSingle();

      if (usageResponse == null) {
        return false;
      }

      // Pro kontrolü
      final isPro = (usageResponse['is_pro'] as bool?) ?? false;
      if (isPro) {
        return true; // Pro kullanıcılar her zaman soru sorabilir
      }

      // Kredi kontrolü
      final personalCredits = (usageResponse['personal_credits'] as num?)?.toInt() ?? 0;
      final giftCredits = (usageResponse['gift_credits'] as num?)?.toInt() ?? 0;
      final totalCredits = personalCredits + giftCredits;

      // Günlük limit kontrolü
      final dailyLimitFromUsage = (usageResponse['daily_limit'] as num?)?.toInt();
      int effectiveDailyLimit = dailyLimitFromUsage ?? 0;

      // Abonelik kontrolü
      final subscriptionResponse = await supabase
          .from('user_subscriptions')
          .select('*, products(*)')
          .eq('user_id', currentUser.id)
          .eq('is_active', true)
          .maybeSingle();

      if (subscriptionResponse != null) {
        // Abonelik varsa, abonelikten gelen limiti kullan
        final subEntitlements = subscriptionResponse['entitlements'] as Map<String, dynamic>?;
        if (subEntitlements != null) {
          final limit = subEntitlements['daily_limit'] as num?;
          if (limit != null) {
            effectiveDailyLimit = limit.toInt();
          }
        }
      }

      // Günlük limit kontrolü: sadece effectiveDailyLimit > 0 ise soru sorabilir
      // questionsCount kontrolü yapılmıyor, sadece limit 0'dan büyükse izin ver
      final hasDailyLimit = effectiveDailyLimit > 0;

      debugPrint('[AskQuestion] _canAskQuestion - totalCredits: $totalCredits, effectiveDailyLimit: $effectiveDailyLimit, hasDailyLimit: $hasDailyLimit');

      // Kredi varsa VEYA günlük limiti varsa soru sorabilir
      // Kredi kontrolü: totalCredits > 0 ise soru sorabilir
      // Günlük limit kontrolü: effectiveDailyLimit > 0 ise soru sorabilir
      final canAsk = totalCredits > 0 || hasDailyLimit;
      
      debugPrint('[AskQuestion] _canAskQuestion - RESULT: canAsk = $canAsk (totalCredits > 0: ${totalCredits > 0}, hasDailyLimit: $hasDailyLimit)');
      
      return canAsk;
    } catch (e) {
      debugPrint('[AskQuestion] Error in _canAskQuestion: $e');
      return false;
    }
  }

  void _showNoCreditsDialog(AppLocalizations? l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Text(l10n?.noCreditsTitle ?? 'Soru Sorma Hakkın Kalmadı'),
        content: Text(l10n?.noCreditsMessage ?? 'Soru sorma hakkın kalmadı, istersen marketten avantajlı paketlerimize bakabilirsin.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n?.cancel ?? 'İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Dashboard'a dön ve market sayfasına git
              Navigator.of(context).pop(); // AskQuestionScreen'i kapat
              // Market sayfasına gitmek için parent'a sinyal gönder
              // Bu durumda kullanıcı manuel olarak market sayfasına gitmeli
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFbf0000),
              foregroundColor: Colors.white,
            ),
            child: Text(l10n?.goToMarket ?? 'Markete Git'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    // Sadece kamera için daily_limit kontrolü yap
    if (source == ImageSource.camera) {
      final dailyLimit = await _checkDailyLimit();
      debugPrint('[AskQuestion] _pickImage (camera): dailyLimit = $dailyLimit');
      
      if (dailyLimit != null) {
        // daily_usage tablosundan bugünkü soru sayısını çek
        int questionsCountToday = 0;
        try {
          final supabase = Supabase.instance.client;
          final currentUser = supabase.auth.currentUser;
          
          if (currentUser != null) {
            final today = DateTime.now().toIso8601String().split('T')[0];
            final dailyUsageResponse = await supabase
                .from('daily_usage')
                .select('questions_count')
                .eq('user_id', currentUser.id)
                .eq('usage_date', today)
                .maybeSingle();
            
            if (dailyUsageResponse != null) {
              questionsCountToday = (dailyUsageResponse['questions_count'] as num?)?.toInt() ?? 0;
            }
          }
        } catch (e) {
          debugPrint('[AskQuestion] Error reading daily_usage: $e');
        }
        
        debugPrint('[AskQuestion] questionsCountToday = $questionsCountToday');
        final remainingQuestions = dailyLimit - questionsCountToday;
        debugPrint('[AskQuestion] remainingQuestions = $remainingQuestions');
        
        if (remainingQuestions <= 0) {
          if (mounted) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: const Color(0xFF212121),
                  title: const Text(
                    'Soru Sorma Hakkı Kalmadı',
                    style: TextStyle(color: Colors.white),
                  ),
                  content: const Text(
                    'Soru sorma hakkınız kalmadı, daha sonra deneyebilir veya hemen paketlerimize bakabilirsiniz',
                    style: TextStyle(color: Colors.white70),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text(
                        'Tamam',
                        style: TextStyle(color: Color(0xFFbf0000)),
                      ),
                    ),
                  ],
                );
              },
            );
          }
          return;
        }
      }
    }

    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        maxWidth: 1200, // Çözünürlüğü düşür ki 2 centlik maliyetimiz artmasın!
        imageQuality: 80, // %80 kalite hem AI için yeterli hem de dosya boyutunu küçültür.
      );
      
      if (image != null) {
        // Kırpma fonksiyonunu çağırıyoruz
        final XFile? processedFile = await _cropImage(image);
        
        // processedFile asla null gelmeyecek (yukarıdaki değişiklikle)
        // ama yine de garantiye alalım:
        if (processedFile != null && mounted) {
          setState(() {
            _selectedImageForSend = processedFile;
          });
        }
      }
    } catch (e) {
      debugPrint('[AskQuestion] Image pick error: $e');
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n?.errorPhotoSelectionFailed(e.toString()) ?? 'Fotoğraf seçilemedi'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<XFile?> _cropImage(XFile imageFile) async {
    try {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Fotoğrafı Kırp',
            toolbarColor: const Color(0xFF212121),
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
          ),
          IOSUiSettings(
            title: 'Fotoğrafı Kırp',
            aspectRatioPresets: [
              CropAspectRatioPreset.original,
            ],
          ),
        ],
      );

      // Eğer kullanıcı kırpmadan vazgeçerse (null dönerse) 
      // uygulamayı kilitlemek yerine orijinal resmi gönderelim.
      if (croppedFile == null) {
        print("[Bahamut] Kullanıcı kırpmayı iptal etti, orijinal resimle devam ediliyor.");
        return imageFile; 
      }

      return XFile(croppedFile.path);
    } catch (e) {
      debugPrint('[AskQuestion] Image crop error: $e');
      return imageFile; // Hata durumunda da akışı bozma, orijinali gönder.
    }
  }

  Future<void> _sendImage() async {
    if (_selectedImageForSend == null || _isProcessing) return;

    // Kredi ve günlük limit kontrolü
    final canAsk = await _canAskQuestion();
    if (!canAsk) {
      final l10n = AppLocalizations.of(context);
      _showNoCreditsDialog(l10n);
      return;
    }

    // Null yapmadan önce değeri kaydet
    final imageToSend = _selectedImageForSend!;

    setState(() {
      _isProcessing = true;
      _messages.add(ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        isUser: true,
        image: imageToSend,
        timestamp: DateTime.now(),
      ));
      final l10n = AppLocalizations.of(context);
      _messages.add(ChatMessage(
        id: '${DateTime.now().millisecondsSinceEpoch}_loading',
        isUser: false,
        text: l10n?.receivingQuestion ?? 'Sorunuz alınıyor...',
        timestamp: DateTime.now(),
        isLoading: true,
      ));
      _selectedImageForSend = null;
    });

    _scrollToBottom();
    await _processImage(imageToSend);
  }

  Future<void> _processImage(XFile imageFile) async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) {
        throw Exception('Kullanıcı oturumu bulunamadı');
      }

      // Session refresh
      try {
        await supabase.auth.refreshSession().timeout(
          const Duration(seconds: 10),
          onTimeout: () {
            throw Exception('Session refresh timeout');
          },
        );
      } catch (e) {
        debugPrint('[AskQuestion] Session refresh error: $e');
      }

      // Metadata'yı temizle
      debugPrint('[AskQuestion] Metadata temizleniyor...');
      final File cleanImageFile = await ImageMetadataRemover.removeMetadataFromXFile(imageFile);
      debugPrint('[AskQuestion] Metadata temizlendi: ${cleanImageFile.path}');

      final imageBytes = await cleanImageFile.readAsBytes().timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Image read timeout');
        },
      );
      final base64Image = base64Encode(imageBytes);
      
      // MIME type'ı dosya uzantısından belirle
      String mimeType = 'image/jpeg'; // Varsayılan
      final filePath = cleanImageFile.path.toLowerCase();
      if (filePath.endsWith('.png')) {
        mimeType = 'image/png';
      } else if (filePath.endsWith('.webp')) {
        mimeType = 'image/webp';
      } else if (filePath.endsWith('.jpg') || filePath.endsWith('.jpeg')) {
        mimeType = 'image/jpeg';
      }
      
      // Backend'in beklediği format: data:image/jpeg;base64,<base64>
      final imageBase64WithPrefix = 'data:$mimeType;base64,$base64Image';
      
      print("═══════════════════════════════════════════════════════");
      print("📸 RESİM HAZIR");
      print("═══════════════════════════════════════════════════════");
      print("MIME Type: $mimeType");
      print("Base64 Uzunluğu: ${base64Image.length}");
      print("Data URL Uzunluğu: ${imageBase64WithPrefix.length}");
      print("═══════════════════════════════════════════════════════");

      // SAF HTTP İSTEĞİ
      print("═══════════════════════════════════════════════════════");
      print("🚀 1. SAF HTTP İSTEĞİ BAŞLIYOR...");
      print("═══════════════════════════════════════════════════════");
      
      // Supabase URL'ni ve Key'ini alıyoruz
      final url = Uri.parse('https://wmveofwqiulkxqfctoco.supabase.co/functions/v1/bahamut-submit');
      
      // Supabase Auth Token'ı alıyoruz
      final session = supabase.auth.currentSession;
      final accessToken = session?.accessToken ?? '';
      final supabaseKey = dotenv.env['SUPABASE_PUBLISHABLE_KEY'] ?? '';
      
      print("URL: $url");
      print("Access Token uzunluğu: ${accessToken.length}");
      print("Supabase Key uzunluğu: ${supabaseKey.length}");
      
      HttpClient? client;
      try {
        final sw = Stopwatch()..start();
        print("A - solve başladı (HttpClient)");

        client = HttpClient();
        client.connectionTimeout = const Duration(seconds: 315);
        client.idleTimeout = const Duration(seconds: 315);

        final uri = Uri.parse(url.toString());
        final request = await client.postUrl(uri);

        request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
        request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $accessToken');
        request.headers.set('apikey', supabaseKey);

        request.persistentConnection = false;

        final requestBody = jsonEncode({
          'imageBase64': imageBase64WithPrefix,
        });

        request.add(utf8.encode(requestBody));
        print("B - request yazıldı after ${sw.elapsedMilliseconds} ms");

        final response = await request.close().timeout(const Duration(seconds: 315));
        print("C - response close geldi after ${sw.elapsedMilliseconds} ms");
        print("C2 - status: ${response.statusCode}");

        if (response.statusCode == 200) {
          final rawBody = await response.transform(utf8.decoder).join();
          print("D - raw body geldi after ${sw.elapsedMilliseconds} ms");
          print("D2 - raw body: $rawBody");

          final responseData = jsonDecode(rawBody) as Map<String, dynamic>;
          print("E - json parse tamam");
          
          final jobId = responseData['job_id']?.toString();
          final status = responseData['status']?.toString();
          
          print('🆔 JOB ID: $jobId');
          print('📌 STATUS: $status');

          if (jobId == null || jobId.isEmpty) {
            if (mounted) {
              setState(() {
                _isProcessing = false;
              });
              _updateLoadingMessage(
                "İş başlatıldı ama job_id alınamadı.",
                isError: true,
              );
            }
            return;
          }

          // Polling başlat
          if (mounted) {
            setState(() {
              _isProcessing = false;
            });
            _updateLoadingMessage("Sorun alındı. Çözüm hazırlanıyor...");
            _startPollingSolveResult(jobId);
          }

          print("G - Polling başlatıldı");
        } else {
          final errorBody = await response.transform(utf8.decoder).join();
          print("H - HATA: Sunucu ${response.statusCode} döndü. Mesaj: $errorBody");
          if (mounted) {
            setState(() {
              _isProcessing = false;
            });
            _updateLoadingMessage(
              'Sunucu hatası: ${response.statusCode}',
              isError: true,
            );
          }
        }
      } catch (e, st) {
        print("I - HATA: $e");
        print(st);
        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
          _updateLoadingMessage(
            'Cevap işlenirken hata oluştu: ${e.toString()}',
            isError: true,
          );
        }
      } finally {
        client?.close(force: true);
      }
    } catch (e) {
      // BURASI KATİLİN SAKLANDIĞI YER!
      print("═══════════════════════════════════════════════════════");
      print("🚨 5. HTTP ÇÖKTÜ VEYA ZAMAN AŞIMI: $e");
      print("═══════════════════════════════════════════════════════");
      print("🚨 Stack trace: ${StackTrace.current}");
      print("═══════════════════════════════════════════════════════");
      
      final l10n = AppLocalizations.of(context);
      String errorMessage = l10n?.errorSolvingQuestion ?? 'Soru çözülürken hata oluştu';
      final errorString = e.toString().toLowerCase();
      
      if (errorString.contains('network') || errorString.contains('connection')) {
        errorMessage = l10n?.errorConnectionFailed ?? 'Bağlantı hatası. İnternet bağlantınızı kontrol edin.';
      } else if (errorString.contains('timeout')) {
        errorMessage = l10n?.errorTimeout ?? 'Zaman aşımı. Lütfen tekrar deneyin.';
      } else if (errorString.contains('function') || errorString.contains('404')) {
        errorMessage = l10n?.errorFunctionNotFound ?? 'Fonksiyon bulunamadı. Lütfen daha sonra tekrar deneyin.';
      }
      
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        _updateLoadingMessage(errorMessage, isError: true);
      }
    }
  }

  void _updateLoadingMessage(String text, {bool isError = false, bool isLoading = false}) {
    print("═══════════════════════════════════════════════════════");
    print("🔄 _updateLoadingMessage ÇAĞRILDI");
    print("═══════════════════════════════════════════════════════");
    print("Text: $text");
    print("isError: $isError");
    print("isLoading: $isLoading");
    print("Mesaj sayısı: ${_messages.length}");
    
    setState(() {
      final loadingIndex = _messages.indexWhere((msg) => msg.isLoading);
      print("Loading index: $loadingIndex");
      
      if (loadingIndex != -1) {
        print("✅ Loading mesajı bulundu, güncelleniyor...");
        _messages[loadingIndex] = ChatMessage(
          id: _messages[loadingIndex].id,
          isUser: false,
          text: text,
          timestamp: DateTime.now(),
          isLoading: isLoading,
        );
        print("✅ Mesaj güncellendi, isLoading: $isLoading");
      } else {
        print("⚠️ Loading mesajı bulunamadı! Yeni mesaj ekleniyor...");
        // Loading mesajı yoksa yeni mesaj ekle
        _messages.add(ChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          isUser: false,
          text: text,
          timestamp: DateTime.now(),
          isLoading: isLoading,
        ));
        print("✅ Yeni mesaj eklendi, isLoading: $isLoading");
      }
    });
    
    print("🔄 _scrollToBottom çağrılıyor...");
    _scrollToBottom();
    print("✅ _updateLoadingMessage tamamlandı");
    print("═══════════════════════════════════════════════════════");
  }

  void _showErrorMessage(String message) {
    if (!mounted) return;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 5),
      ),
    );
  }

  void _stopPollingSolve() {
    _isPollingSolve = false;
    _activeSolveJobId = null;
    _solvePollTimer?.cancel();
    _solvePollTimer = null;
  }

  Future<void> _startPollingSolveResult(String jobId) async {
    _solvePollTimer?.cancel();
    _isPollingSolve = true;
    _activeSolveJobId = jobId;

    int attempt = 0;
    const int maxAttempts = 90; // 90 * 2sn = 180sn

    final supabase = Supabase.instance.client;
    final supabaseKey = dotenv.env['SUPABASE_PUBLISHABLE_KEY'] ?? '';

    Future<void> pollOnce() async {
      if (!_isPollingSolve || !mounted) return;

      attempt++;

      try {
        final session = supabase.auth.currentSession;
        final accessToken = session?.accessToken;

        if (accessToken == null || accessToken.isEmpty) {
          _stopPollingSolve();
          _updateLoadingMessage(
            "Oturum doğrulanamadı. Lütfen tekrar giriş yap.",
            isError: true,
          );
          return;
        }

        final url = Uri.parse(
          'https://wmveofwqiulkxqfctoco.supabase.co/functions/v1/get-solve-result',
        );

        final httpResponse = await http.post(
          url,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
            'apikey': supabaseKey,
          },
          body: jsonEncode({'job_id': jobId}),
        );

        final rawBody = utf8.decode(httpResponse.bodyBytes);
        print('📦 POLL RAW BODY: $rawBody');

        if (httpResponse.statusCode != 200) {
          if (attempt >= maxAttempts) {
            _stopPollingSolve();
            _updateLoadingMessage(
              "Sonuç alınamadı. Lütfen tekrar deneyin.",
              isError: true,
            );
          }
          return;
        }

        final data = jsonDecode(rawBody) as Map<String, dynamic>;
        final status = data['status']?.toString() ?? '';

        print('🔄 POLL STATUS: $status');

        if (status == 'queued') {
          _updateLoadingMessage("Sorun alındı. Çözüm hazırlanıyor...", isLoading: true);
          return;
        } else if (status == 'processing') {
          _updateLoadingMessage("Soru işleniyor...", isLoading: true);
          return;
        }

        if (status == 'failed') {
          // SQL yapısına göre: error_message kolonu var
          final err = data['error_message']?.toString() ?? 
                     data['error']?.toString() ?? 
                     'Bilinmeyen hata';

          print('FAILED RAW DATA = $data');
          print('FAILED ERROR MESSAGE = ${data['error_message']}');
          print('FAILED ERROR = ${data['error']}');
          print('FAILED FINAL ERROR = $err');

          if (!mounted) return;

          _stopPollingSolve();
          
          setState(() {
            _isProcessing = false;
          });

          _showErrorMessage(err);
          return;
        }

        if (status == 'done') {
          print('═══════════════════════════════════════════════════════');
          print('✅ DONE STATUS GELDİ - PARSE BAŞLIYOR');
          print('═══════════════════════════════════════════════════════');
          print('📦 DONE RAW DATA = $data');
          print('📦 DATA KEYS = ${data.keys.toList()}');
          print('📦 DATA TYPE = ${data.runtimeType}');
          
          // SQL yapısına göre: answer, solution, analysis direkt üst seviyede
          // result objesi içinde değil, direkt data içinde
          final answer = data['answer']?.toString();
          final solution = data['solution']?.toString();
          final finalStatus = data['status']?.toString() ?? '';
          final errorMessage = data['error_message']?.toString();
          
          // ANALYSIS - SQL'den direkt geliyor, direkt data içinde olmalı
          print('═══════════════════════════════════════════════════════');
          print('🔍 ANALYSIS DETAYLI KONTROL:');
          print('═══════════════════════════════════════════════════════');
          print('📋 TÜM DATA KEYS: ${data.keys.toList()}');
          print('📋 data.containsKey("analysis"): ${data.containsKey('analysis')}');
          print('📋 data["analysis"] değeri: ${data['analysis']}');
          print('📋 data["analysis"] tipi: ${data['analysis']?.runtimeType}');
          
          dynamic analysisRaw = data['analysis'];
          String analysis = '';
          
          if (analysisRaw != null) {
            print('✅ ANALYSIS BULUNDU (data içinde)');
            print('  - Raw değer: $analysisRaw');
            print('  - Tip: ${analysisRaw.runtimeType}');
            
            if (analysisRaw is String) {
              analysis = analysisRaw;
              print('  - String olarak parse edildi');
            } else if (analysisRaw is Map) {
              analysis = jsonEncode(analysisRaw);
              print('  - Map olarak JSON\'a çevrildi');
            } else if (analysisRaw is List) {
              analysis = jsonEncode(analysisRaw);
              print('  - List olarak JSON\'a çevrildi');
            } else {
              analysis = analysisRaw.toString();
              print('  - toString() ile çevrildi');
            }
            print('  - Final analysis: $analysis');
            print('  - Analysis uzunluğu: ${analysis.length}');
          } else {
            print('⚠️ ANALYSIS DATA İÇİNDE YOK');
            // Eğer result objesi varsa, onu da kontrol et (fallback)
            final result = data['result'] as Map<String, dynamic>?;
            if (result != null) {
              print('🔍 RESULT OBJESİ VAR, KONTROL EDİLİYOR...');
              print('  - Result keys: ${result.keys.toList()}');
              print('  - result.containsKey("analysis"): ${result.containsKey('analysis')}');
              analysisRaw = result['analysis'];
              if (analysisRaw != null) {
                print('✅ ANALYSIS RESULT İÇİNDE BULUNDU');
                print('  - Raw değer: $analysisRaw');
                if (analysisRaw is String) {
                  analysis = analysisRaw;
                } else if (analysisRaw is Map) {
                  analysis = jsonEncode(analysisRaw);
                } else if (analysisRaw is List) {
                  analysis = jsonEncode(analysisRaw);
                } else {
                  analysis = analysisRaw.toString();
                }
                print('  - Final analysis: $analysis');
              } else {
                print('❌ ANALYSIS RESULT İÇİNDE DE YOK');
              }
            } else {
              print('❌ RESULT OBJESİ DE YOK');
            }
          }
          print('═══════════════════════════════════════════════════════');
          
          // Eğer result objesi varsa, onu da kontrol et (fallback)
          final result = data['result'] as Map<String, dynamic>?;
          final answerFromResult = result?['answer']?.toString();
          final solutionFromResult = result?['solution']?.toString();
          
          // Yeni alanlar: steps, confidence, verification, ocr_provider
          // Önce result objesi içinden kontrol et, sonra direkt data'dan
          final steps = result?['steps']?.toString() ?? 
                       data['steps']?.toString() ?? 
                       solutionFromResult ?? 
                       solution ?? '';
          
          final confidence = result?['confidence'] ?? 
                            data['confidence'];
          final verification = result?['verification'] ?? 
                             data['verification'];
          String verificationStr = '';
          if (verification != null) {
            if (verification is String) {
              verificationStr = verification;
            } else if (verification is Map) {
              verificationStr = verification.toString();
            } else {
              verificationStr = verification.toString();
            }
          }
          
          final ocrProvider = result?['ocr_provider']?.toString() ?? 
                            data['ocr_provider']?.toString() ?? '';
          
          // Önce direkt kolonları kullan, yoksa result içinden al
          final finalAnswer = answer ?? answerFromResult ?? '';

          print('═══════════════════════════════════════════════════════');
          print('🔍 PARSE SONUÇLARI:');
          print('═══════════════════════════════════════════════════════');
          print('DONE ANSWER = $finalAnswer');
          print('DONE STEPS = $steps');
          print('DONE ANALYSIS RAW = $analysisRaw');
          print('DONE ANALYSIS = $analysis');
          print('DONE ANALYSIS IS EMPTY = ${analysis.isEmpty}');
          print('DONE CONFIDENCE = $confidence');
          print('DONE VERIFICATION RAW = $verification');
          print('DONE VERIFICATION = $verificationStr');
          print('DONE OCR PROVIDER = $ocrProvider');
          print('DONE STATUS = $finalStatus');
          print('DONE ERROR MESSAGE = $errorMessage');
          print('DONE RESULT KEYS = ${result?.keys.toList()}');
          print('DONE DATA KEYS = ${data.keys.toList()}');
          print('═══════════════════════════════════════════════════════');

          if (!mounted) {
            print('❌ WIDGET NOT MOUNTED - RETURN');
            return;
          }

          _stopPollingSolve();

          setState(() {
            _isProcessing = false;
          });

          // Eğer error_message varsa, hata göster
          if (errorMessage != null && errorMessage.isNotEmpty) {
            print('❌ ERROR MESSAGE VAR - HATA GÖSTERİLİYOR: $errorMessage');
            _showErrorMessage(errorMessage);
            return;
          }

          // Answer veya steps boşsa hata göster
          if (finalAnswer.isEmpty && steps.isEmpty) {
            print('❌ ANSWER VE STEPS BOŞ - HATA MESAJI GÖSTERİLİYOR');
            _showErrorMessage('Sonuç geldi ama içerik okunamadı.');
            return;
          }

          print('✅ ANSWER VEYA STEPS DOLU - UI GÜNCELLENİYOR');

          // JSON formatında mesaj oluştur - kart yapısı için
          final Map<String, dynamic> messageData = {
            'type': 'solution',
            'status': finalStatus.isNotEmpty && finalStatus != 'done' && !finalStatus.contains('queued') && !finalStatus.contains('processing') 
                ? finalStatus 
                : null,
            'answer': finalAnswer,
            'steps': steps,
            'analysis': analysis.isNotEmpty && analysis != 'null' && analysis != '{}' ? analysis : null,
            'confidence': confidence,
            'verification': verificationStr.isNotEmpty && verificationStr != 'null' && verificationStr != '{}' ? verificationStr : null,
          };
          
          // JSON string olarak kaydet
          final responseText = jsonEncode(messageData);
          
          // OCR Provider (eğer varsa, debug için)
          if (ocrProvider.isNotEmpty) {
            print('📸 OCR Provider: $ocrProvider');
          }

          print('═══════════════════════════════════════════════════════');
          print('📝 FORMATLANMIŞ CEVAP:');
          print('═══════════════════════════════════════════════════════');
          print('RESPONSE TEXT LENGTH = ${responseText.length}');
          print('RESPONSE TEXT = $responseText');
          print('═══════════════════════════════════════════════════════');
          print('🔄 _updateLoadingMessage ÇAĞRILIYOR...');
          
          _updateLoadingMessage(responseText);
          
          print('✅ _updateLoadingMessage ÇAĞRILDI');
          print('═══════════════════════════════════════════════════════');

          return;
        }

        if (attempt >= maxAttempts) {
          _stopPollingSolve();
          _updateLoadingMessage(
            "İşlem beklenenden uzun sürdü. Lütfen tekrar deneyin.",
            isError: true,
          );
        }
      } catch (e, st) {
        print('❌ POLL HATA: $e');
        print(st);

        if (attempt >= maxAttempts) {
          _stopPollingSolve();
          _updateLoadingMessage(
            "Sonuç sorgulanırken hata oluştu: $e",
            isError: true,
          );
        }
      }
    }

    await pollOnce();

    _solvePollTimer = Timer.periodic(const Duration(seconds: 2), (_) async {
      if (!_isPollingSolve) return;
      await pollOnce();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF212121),
      appBar: AppBar(
        backgroundColor: const Color(0xFF212121),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Builder(
          builder: (context) {
            final l10n = AppLocalizations.of(context);
            return Text(
              l10n?.solveQuestion ?? 'Soru Çöz',
              style: const TextStyle(color: Colors.white),
            );
          },
        ),
        actions: [
          Builder(
            builder: (context) {
              final size = MediaQuery.of(context).size;
              final width = size.width;
              return IconButton(
                icon: Container(
                  width: width * 0.067,
                  height: width * 0.067,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: width * 0.004),
                  ),
                  child: Center(
                    child: Text(
                      'i',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.039,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                onPressed: () {
                  // Bilgi butonu işlevi
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: (_messages.isEmpty && _selectedImageForSend == null)
                ? _buildEmptyState()
                : Builder(
                    builder: (context) {
                      final size = MediaQuery.of(context).size;
                      final width = size.width;
                      return Container(
                        color: const Color(0xFF212121), // Arka plan rengi
                        child: ListView.builder(
                          controller: _scrollController,
                          padding: EdgeInsets.all(width * 0.044),
                          itemCount: _messages.length,
                          itemBuilder: (context, index) {
                            final message = _messages[index];
                            final isLastMessage = index == _messages.length - 1;
                            return Column(
                              children: [
                                _buildMessageBubble(message),
                                // AI cevabından sonra Hata Bildir butonu
                                if (!message.isUser && !message.isLoading && isLastMessage)
                                  _buildReportErrorButton(message, index),
                              ],
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
          if (_selectedImageForSend != null) _buildImagePreview(),
          if (_selectedImageForSend == null) _buildWarningMessage(),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Kırmızı parlayan beyin ikonu
          Container(
            width: width * 0.33,
            height: width * 0.33,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFbf0000).withOpacity(0.5),
                  blurRadius: width * 0.083,
                  spreadRadius: width * 0.014,
                ),
              ],
            ),
            child: CustomPaint(
              painter: BrainIconPainter(),
              size: Size(width * 0.33, width * 0.33),
            ),
          ),
          SizedBox(height: height * 0.04),
          // Merhaba! 👋
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  (l10n?.chatGreeting ?? 'Merhaba! 👋').replaceAll(' 👋', '').replaceAll('👋', ''),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.089,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: width * 0.022),
              Text(
                '👋',
                style: TextStyle(fontSize: width * 0.089),
              ),
            ],
          ),
          SizedBox(height: height * 0.02),
          // Soru fotoğrafını gönder, hemen çözelim.
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.044),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.05,
                  height: 1.5,
                ),
                children: [
                  TextSpan(text: '${l10n?.chatGreetingSubtitlePart1 ?? 'Soru fotoğrafını gönder'},\n'),
                  TextSpan(
                    text: l10n?.chatGreetingSubtitlePart2 ?? 'hemen çözelim.',
                    style: const TextStyle(
                      color: Color(0xFFbf0000),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    if (message.isUser) {
      return Padding(
        padding: EdgeInsets.only(bottom: height * 0.02),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Container(
                padding: EdgeInsets.all(width * 0.033),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.2),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.044),
                    topRight: Radius.circular(width * 0.044),
                    bottomLeft: Radius.circular(width * 0.044),
                    bottomRight: Radius.circular(width * 0.011),
                  ),
                  border: Border.all(
                    color: Colors.red.withOpacity(0.3),
                    width: width * 0.003,
                  ),
                ),
                child: message.image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(width * 0.022),
                        child: Image.file(
                          File(message.image!.path),
                          width: width * 0.56,
                          height: width * 0.56,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // Görsel yüklenemezse hata göster
                            return Container(
                              width: width * 0.56,
                              height: width * 0.56,
                              color: Colors.grey[800],
                              child: Icon(
                                Icons.broken_image,
                                color: Colors.grey[400],
                                size: width * 0.1,
                              ),
                            );
                          },
                        ),
                      )
                    : Text(
                        message.text ?? '',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.039,
                        ),
                      ),
              ),
            ),
            SizedBox(width: width * 0.022),
            CircleAvatar(
              radius: width * 0.044,
              backgroundColor: Colors.red,
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: width * 0.05,
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: EdgeInsets.only(bottom: height * 0.02),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bahamut ikonu
            Container(
              width: width * 0.089,
              height: width * 0.089,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFbf0000),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFbf0000).withOpacity(0.5),
                    blurRadius: width * 0.022,
                    spreadRadius: width * 0.003,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  'B',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial',
                  ),
                ),
              ),
            ),
            SizedBox(width: width * 0.022),
            Flexible(
              child: Container(
                padding: EdgeInsets.all(width * 0.033),
                decoration: BoxDecoration(
                  color: const Color(0xFF2D2D2D),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.011),
                    topRight: Radius.circular(width * 0.044),
                    bottomLeft: Radius.circular(width * 0.044),
                    bottomRight: Radius.circular(width * 0.044),
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                    width: width * 0.003,
                  ),
                ),
                child: message.isLoading
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: width * 0.044,
                            height: width * 0.044,
                            child: CircularProgressIndicator(
                              strokeWidth: width * 0.006,
                              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFbf0000)),
                            ),
                          ),
                          SizedBox(width: width * 0.033),
                          Builder(
                            builder: (context) {
                              final l10n = AppLocalizations.of(context);
                              return Text(
                                l10n?.solvingQuestion ?? 'Sorunuz çözülüyor...',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: width * 0.039,
                                ),
                              );
                            },
                          ),
                        ],
                      )
                    : (message.text != null && message.text!.isNotEmpty)
                        ? Builder(
                            builder: (context) {
                              try {
                                return _buildMessageContent(message.text!);
                              } catch (e, stackTrace) {
                                print('❌ _buildMessageContent HATASI: $e');
                                print('Stack trace: $stackTrace');
                                return Container(
                                  padding: EdgeInsets.all(width * 0.033),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(width * 0.011),
                                    border: Border.all(
                                      color: Colors.red.withOpacity(0.3),
                                      width: width * 0.003,
                                    ),
                                  ),
                                  child: Text(
                                    'Mesaj gösterilirken hata oluştu: ${e.toString()}',
                                    style: TextStyle(
                                      color: Colors.red[300],
                                      fontSize: width * 0.033,
                                    ),
                                  ),
                                );
                              }
                            },
                          )
                        : const SizedBox.shrink(),
              ),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildMessageContent(String text) {
    // Boş metin kontrolü
    if (text.isEmpty || text.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    
    // JSON formatında mı kontrol et
    try {
      final data = jsonDecode(text) as Map<String, dynamic>?;
      if (data != null && data['type'] == 'solution') {
        try {
          return _buildSolutionCards(data);
        } catch (e, stackTrace) {
          print('❌ _buildSolutionCards HATASI: $e');
          print('Stack trace: $stackTrace');
          // Hata durumunda eski formatı dene
          return _buildFormattedMessage(text);
        }
      }
    } catch (e) {
      // JSON değilse eski formatı kullan
      print('⚠️ JSON parse hatası (normal olabilir): $e');
    }
    
    // Eski format için fallback
    try {
      return _buildFormattedMessage(text);
    } catch (e, stackTrace) {
      print('❌ _buildFormattedMessage HATASI: $e');
      print('Stack trace: $stackTrace');
      // Son çare: basit metin göster
      return Text(
        text,
        style: const TextStyle(color: Colors.white),
      );
    }
  }

  Widget _buildSolutionCards(Map<String, dynamic> data) {
    try {
      final size = MediaQuery.of(context).size;
      final width = size.width;
      final height = size.height;
      
      final answer = data['answer']?.toString() ?? '';
      final steps = data['steps']?.toString() ?? '';
      final analysis = data['analysis']?.toString();
      final status = data['status']?.toString();
      final confidence = data['confidence'];
    
    // A4 kağıt görünümü için içerik oluştur
    String paperContent = '';
    if (answer.isNotEmpty) {
      paperContent += 'CEVAP:\n$answer\n\n';
    }
    if (steps.isNotEmpty) {
      paperContent += 'ADIM ADIM ÇÖZÜM:\n$steps\n\n';
    }
    if (analysis != null && analysis.isNotEmpty) {
      paperContent += 'ANALİZ:\n$analysis\n';
    }
    
    return GestureDetector(
      onTap: () => _showSolutionFullScreen(data),
      child: Container(
        margin: EdgeInsets.only(bottom: height * 0.02),
        padding: EdgeInsets.all(width * 0.033),
        decoration: BoxDecoration(
          color: Colors.grey[100], // A4 kağıt arka planı için açık gri
          borderRadius: BorderRadius.circular(width * 0.022),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(width * 0.011),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: width * 0.044,
                spreadRadius: width * 0.006,
                offset: Offset(0, width * 0.022),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: width * 0.011,
                spreadRadius: 0,
                offset: Offset(0, width * 0.006),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.011),
            child: AspectRatio(
              aspectRatio: 210 / 297, // A4 oranı (210mm x 297mm)
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.056,
                  vertical: width * 0.044,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  // Hafif texture efekti için gradient
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white,
                      Colors.white.withOpacity(0.98),
                    ],
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status badge (eğer varsa)
                      if (status != null && status.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(bottom: height * 0.01),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: width * 0.033, vertical: height * 0.005),
                            decoration: BoxDecoration(
                              color: status.contains('Review') ? Colors.orange.withOpacity(0.2) : Colors.green.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(width * 0.022),
                              border: Border.all(
                                color: status.contains('Review') ? Colors.orange : Colors.green,
                                width: width * 0.003,
                              ),
                            ),
                            child: Text(
                              status,
                              style: TextStyle(
                                color: status.contains('Review') ? Colors.orange : Colors.green,
                                fontSize: width * 0.033,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      
                      // Cevap
                      if (answer.isNotEmpty) ...[
                        Row(
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              color: const Color(0xFFbf0000),
                              size: width * 0.044,
                            ),
                            SizedBox(width: width * 0.017),
                            Text(
                              'CEVAP:',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: width * 0.033,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.01),
                        _buildTextWithMathForPaper(answer, fontSize: width * 0.037),
                        SizedBox(height: height * 0.015),
                      ],
                      
                      // Adım Adım Çözüm
                      if (steps.isNotEmpty) ...[
                        // Divider
                        if (answer.isNotEmpty)
                          Divider(
                            color: Colors.grey[300],
                            thickness: 1,
                            height: height * 0.02,
                          ),
                        Row(
                          children: [
                            Icon(
                              Icons.edit_outlined,
                              color: const Color(0xFFbf0000),
                              size: width * 0.044,
                            ),
                            SizedBox(width: width * 0.017),
                            Text(
                              'ADIM ADIM ÇÖZÜM:',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: width * 0.033,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.01),
                        _buildStepsContentForPaper(steps, fontSize: width * 0.037),
                        SizedBox(height: height * 0.015),
                      ],
                      
                      // Analiz
                      if (analysis != null && analysis.isNotEmpty) ...[
                        // Divider
                        if (answer.isNotEmpty || steps.isNotEmpty)
                          Divider(
                            color: Colors.grey[300],
                            thickness: 1,
                            height: height * 0.02,
                          ),
                        Row(
                          children: [
                            Icon(
                              Icons.analytics_outlined,
                              color: const Color(0xFFbf0000),
                              size: width * 0.044,
                            ),
                            SizedBox(width: width * 0.017),
                            Text(
                              'ANALİZ:',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: width * 0.033,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.01),
                        _buildStepsContentForPaper(analysis, fontSize: width * 0.037),
                      ],
                  ],
                ),
              ),
            ),
          ),
        ),
        ),
      ),
    );
    } catch (e, stackTrace) {
      print('❌ _buildSolutionCards İÇ HATASI: $e');
      print('Stack trace: $stackTrace');
      // Hata durumunda basit bir mesaj göster
      final size = MediaQuery.of(context).size;
      final width = size.width;
      return Container(
        margin: EdgeInsets.only(bottom: size.height * 0.02),
        padding: EdgeInsets.all(width * 0.033),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(width * 0.022),
          border: Border.all(
            color: Colors.red.withOpacity(0.3),
            width: width * 0.003,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Çözüm gösterilirken hata oluştu',
              style: TextStyle(
                color: Colors.red[300],
                fontSize: width * 0.039,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: size.height * 0.01),
            Text(
              'Hata: ${e.toString()}',
              style: TextStyle(
                color: Colors.red[200],
                fontSize: width * 0.033,
              ),
            ),
          ],
        ),
      );
    }
  }
  
  Widget _buildTextWithMathForPaper(String text, {double? fontSize}) {
    try {
      final effectiveFontSize = fontSize ?? 16.0;
      // Kağıt için siyah renk kullan
      return _buildTextWithMath(text, isBlock: false, fontSize: effectiveFontSize, textColor: Colors.black);
    } catch (e) {
      print('❌ _buildTextWithMathForPaper HATASI: $e');
      // Hata durumunda basit metin göster
      return Text(
        text,
        style: TextStyle(
          color: Colors.black,
          fontSize: fontSize ?? 16.0,
        ),
      );
    }
  }
  
  Widget _buildStepsContentForPaper(String steps, {double? fontSize}) {
    try {
      final size = MediaQuery.of(context).size;
      final width = size.width;
      final height = size.height;
      final effectiveFontSize = fontSize ?? 16.0;
      
      final lines = steps.split('\n');
      final List<Widget> widgets = [];
      
      for (final line in lines) {
        final trimmed = line.trim();
        if (trimmed.isEmpty) {
          widgets.add(SizedBox(height: height * 0.01));
          continue;
        }
        
        try {
          widgets.add(
            Padding(
              padding: EdgeInsets.only(bottom: height * 0.008),
              child: _buildTextWithMath(trimmed, fontSize: effectiveFontSize, textColor: Colors.black),
            ),
          );
        } catch (e) {
          // Tek bir satırda hata varsa basit metin göster
          widgets.add(
            Padding(
              padding: EdgeInsets.only(bottom: height * 0.008),
              child: Text(
                trimmed,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: effectiveFontSize,
                ),
              ),
            ),
          );
        }
      }
      
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: widgets,
      );
    } catch (e) {
      print('❌ _buildStepsContentForPaper HATASI: $e');
      // Hata durumunda basit metin göster
      return Text(
        steps,
        style: TextStyle(
          color: Colors.black,
          fontSize: fontSize ?? 16.0,
        ),
      );
    }
  }
  
  void _showSolutionFullScreen(Map<String, dynamic> data) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    final answer = data['answer']?.toString() ?? '';
    final steps = data['steps']?.toString() ?? '';
    final analysis = data['analysis']?.toString();
    final status = data['status']?.toString();
    final confidence = data['confidence'];
    
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.9),
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(width * 0.044),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(width * 0.033),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: width * 0.044,
                spreadRadius: width * 0.011,
              ),
            ],
          ),
          child: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(width * 0.033),
                decoration: BoxDecoration(
                  color: const Color(0xFFbf0000),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.033),
                    topRight: Radius.circular(width * 0.033),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.description, color: Colors.white, size: width * 0.056),
                    SizedBox(width: width * 0.022),
                    Expanded(
                      child: Text(
                        'Çözüm',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.05,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.white, size: width * 0.056),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              
              // Content
              Expanded(
                child: Container(
                  color: Colors.blueGrey[50], // Hafif gri zemin
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(width * 0.044),
                    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Status badge (eğer varsa)
        if (status != null && status.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: height * 0.015),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.033, vertical: height * 0.007),
              decoration: BoxDecoration(
                color: status.contains('Review') ? Colors.orange.withOpacity(0.2) : Colors.green.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(width * 0.022),
                border: Border.all(
                  color: status.contains('Review') ? Colors.orange : Colors.green,
                  width: width * 0.003,
                ),
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: status.contains('Review') ? Colors.orange : Colors.green,
                  fontSize: width * 0.039,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        
                        // Cevap
                        if (answer.isNotEmpty) ...[
          Container(
                            padding: EdgeInsets.all(width * 0.033),
            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(width * 0.022),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: width * 0.022,
                                  spreadRadius: width * 0.003,
                                  offset: Offset(0, width * 0.011),
              ),
                              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.lightbulb_outline,
                                      color: const Color(0xFFbf0000),
                                      size: width * 0.05,
                                    ),
                                    SizedBox(width: width * 0.017),
                Text(
                                      'CEVAP:',
                  style: TextStyle(
                                        color: Colors.black,
                                        fontSize: width * 0.037,
                                        fontWeight: FontWeight.bold,
                                      ),
                  ),
                                  ],
                ),
                SizedBox(height: height * 0.01),
                                _buildTextWithMathForPaper(answer, fontSize: width * 0.037),
              ],
            ),
          ),
                          SizedBox(height: height * 0.02),
                        ],
        
                        // Adım Adım Çözüm
                        if (steps.isNotEmpty) ...[
                          // Divider
                          if (answer.isNotEmpty)
                            Divider(
                              color: Colors.grey[300],
                              thickness: 1,
                              height: height * 0.02,
                            ),
          Container(
                            padding: EdgeInsets.all(width * 0.033),
            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(width * 0.022),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: width * 0.022,
                                  spreadRadius: width * 0.003,
                                  offset: Offset(0, width * 0.011),
              ),
                              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.edit_outlined,
                                      color: const Color(0xFFbf0000),
                                      size: width * 0.05,
                                    ),
                                    SizedBox(width: width * 0.017),
                Text(
                                      'ADIM ADIM ÇÖZÜM:',
                  style: TextStyle(
                                        color: Colors.black,
                                        fontSize: width * 0.037,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: height * 0.01),
                                _buildStepsContentForPaper(steps, fontSize: width * 0.037),
                              ],
                            ),
                          ),
                          SizedBox(height: height * 0.02),
                        ],
                        
                        // Analiz
                        if (analysis != null && analysis.isNotEmpty) ...[
                          // Divider
                          if (answer.isNotEmpty || steps.isNotEmpty)
                            Divider(
                              color: Colors.grey[300],
                              thickness: 1,
                              height: height * 0.02,
                            ),
                          Container(
                            padding: EdgeInsets.all(width * 0.033),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(width * 0.022),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: width * 0.022,
                                  spreadRadius: width * 0.003,
                                  offset: Offset(0, width * 0.011),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.analytics_outlined,
                    color: const Color(0xFFbf0000),
                                      size: width * 0.05,
                                    ),
                                    SizedBox(width: width * 0.017),
                                    Text(
                                      'ANALİZ:',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: width * 0.037,
                    fontWeight: FontWeight.bold,
                                      ),
                  ),
                                  ],
                ),
                                SizedBox(height: height * 0.01),
                                _buildStepsContentForPaper(analysis, fontSize: width * 0.037),
              ],
            ),
          ),
                        SizedBox(height: height * 0.02),
                      ],
      ],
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

  Widget _buildStepsContent(String steps) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    // Steps içindeki matematik ifadelerini blok halinde göster
    final lines = steps.split('\n');
    final List<Widget> widgets = [];
    
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) {
        widgets.add(SizedBox(height: height * 0.01));
        continue;
      }
      
      // Matematik ifadesi içeriyor mu kontrol et
      final hasMath = trimmed.contains(RegExp(r'[a-zA-Z]\s*[=<>≤≥]|\\frac|\\sqrt|\\sum|\\int|^[0-9]+\s*[+\-×÷]|/[0-9]+'));
      
      if (hasMath) {
        // Matematik ifadesini blok halinde göster
        widgets.add(
          Padding(
            padding: EdgeInsets.symmetric(vertical: height * 0.01),
            child: Container(
              padding: EdgeInsets.all(width * 0.033),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(width * 0.022),
              ),
              child: _buildTextWithMath(trimmed, isBlock: true, fontSize: width * 0.044),
            ),
          ),
        );
      } else {
        // Normal text
        widgets.add(
          Padding(
            padding: EdgeInsets.only(bottom: height * 0.01),
            child: _buildTextWithMath(trimmed),
          ),
        );
      }
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  Widget _buildExpandableAnalysis(String analysis) {
    return _ExpandableAnalysisWidget(
      analysis: analysis,
      buildStepsContent: _buildStepsContent,
      buildTextWithMath: _buildTextWithMath,
    );
  }

  Widget _buildFormattedMessage(String text) {
    // Markdown ve LaTeX formatını parse et
    final lines = text.split('\n');
    final List<Widget> widgets = [];
    bool lastWasEmpty = false;
    
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      
      // Boş satırları daha akıllı yönet
      if (line.isEmpty) {
        if (!lastWasEmpty && i < lines.length - 1) {
          widgets.add(const SizedBox(height: 12));
          lastWasEmpty = true;
        }
        continue;
      }
      lastWasEmpty = false;
      
      // "Verified ✅" veya "Review Needed!" gibi özel durumları kontrol et
      if (line.contains('Verified') || 
          line.contains('Review Needed') ||
          (line.contains('✅') && line.length < 30)) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 16, top: 4),
            child: SelectableText(
              line,
              style: TextStyle(
                color: line.contains('Review') ? Colors.orange : Colors.green,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                height: 1.4,
              ),
            ),
          ),
        );
        continue;
      }
      
      // **Bold** formatını kontrol et (başlıklar için - Çözüm, Analiz, Doğruluk, Doğrulama)
      if (line.startsWith('**') && line.endsWith('**')) {
        final boldText = line.substring(2, line.length - 2);
        final isHeader = boldText.contains('Çözüm:') || 
                        boldText.contains('Analiz:') || 
                        boldText.contains('Doğruluk:') || 
                        boldText.contains('Doğrulama:');
        
        widgets.add(
          Padding(
            padding: EdgeInsets.only(
              bottom: isHeader ? 6 : 8, 
              top: isHeader ? 12 : 2,
            ),
            child: SelectableText(
              boldText,
              style: TextStyle(
                color: isHeader ? const Color(0xFFbf0000) : Colors.white,
                fontSize: isHeader ? 16 : 15,
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
            ),
          ),
        );
        continue;
      }
      
      // "Çözüm:" veya "Analiz:" ile başlayan satırlar için özel format
      if (line.startsWith('Çözüm:') || line.startsWith('Analiz:')) {
        final colonIndex = line.indexOf(':');
        if (colonIndex > 0 && colonIndex < line.length - 1) {
          final label = line.substring(0, colonIndex + 1);
          final content = line.substring(colonIndex + 1).trim();
          widgets.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8, top: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SelectableText(
                    label,
                    style: const TextStyle(
                      color: Color(0xFFbf0000),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildTextWithMath(content),
                  ),
                ],
              ),
            ),
          );
          continue;
        }
      }
      
      // Normal text veya matematik içeren text
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: _buildTextWithMath(line),
        ),
      );
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  String _convertToLatex(String text) {
    // Düz metindeki matematiksel ifadeleri LaTeX formatına çevir
    String result = text;
    
    // Önce mevcut LaTeX ifadelerini korumak için placeholder kullan
    final latexPlaceholders = <String, String>{};
    int placeholderIndex = 0;
    
    // Mevcut $...$ ve $$...$$ ifadelerini koru
    result = result.replaceAllMapped(RegExp(r'\$\$?([^$]+)\$\$?'), (match) {
      final placeholder = '__LATEX_${placeholderIndex++}__';
      latexPlaceholders[placeholder] = match.group(0)!;
      return placeholder;
    });
    
    // Tam matematiksel ifadeleri tespit et: f(x) = 2/x - a, 2/x - a, vb.
    // Önce fonksiyon tanımları: f(x) = ... gibi
    result = result.replaceAllMapped(RegExp(r'(\w+)\(([^)]+)\)\s*=\s*([^,;.]+?)(?=[,;.\s]|$)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final funcName = match.group(1)!;
        final funcVar = match.group(2)!;
        final funcBody = match.group(3)!.trim();
        final convertedBody = _convertMathExpression(funcBody);
        return '\$$funcName($funcVar) = $convertedBody\$';
      }
      return match.group(0)!;
    });
    
    // Matematiksel ifadeler: 2/x - a, 4-a, 14-a gibi (daha kapsamlı)
    // Önce karmaşık ifadeler: 2/x - a
    result = result.replaceAllMapped(RegExp(r'(\d+)\s*/\s*(\w+)\s*-\s*([a-zA-Z])'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return '\$\\frac{${match.group(1)}}{${match.group(2)}} - ${match.group(3)}\$';
      }
      return match.group(0)!;
    });
    
    // Basit çıkarma işlemleri matematiksel bağlamda: 4-a, 14-a, 13-a gibi
    result = result.replaceAllMapped(RegExp(r'(\d+)\s*-\s*([a-zA-Z])'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        // Eğer matematiksel bir bağlamdaysa (eşittir, parantez, vb. yakınında)
        final before = match.start > 0 ? result.substring(0, match.start) : '';
        final after = match.end < result.length ? result.substring(match.end) : '';
        if (before.contains('=') || before.contains('(') || after.contains(')') || 
            after.contains('=') || after.contains(',') || before.endsWith(' ')) {
          return '\$${match.group(1)} - ${match.group(2)}\$';
        }
      }
      return match.group(0)!;
    });
    
    // Kesirler: (1/2), (a/b) gibi - önce bunları çevir
    result = result.replaceAllMapped(RegExp(r'\((\d+)/(\d+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return '\$\\frac{${match.group(1)}}{${match.group(2)}}\$';
      }
      return match.group(0)!;
    });
    
    // Bölme işlemleri: 2/x, m v_Z^2 / r gibi
    result = result.replaceAllMapped(RegExp(r'(\d+)\s*/\s*(\w+)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return '\$\\frac{${match.group(1)}}{${match.group(2)}}\$';
      }
      return match.group(0)!;
    });
    
    result = result.replaceAllMapped(RegExp(r'(\w+(?:_\w+)?(?:\^\w+)?)\s*/\s*(\w+)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return '\$\\frac{${match.group(1)}}{${match.group(2)}}\$';
      }
      return match.group(0)!;
    });
    
    // Karmaşık kesirler: m(4gr)/r gibi
    result = result.replaceAllMapped(RegExp(r'(\w+)\(([^)]+)\)/(\w+)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return '\$${match.group(1)}\\frac{${match.group(2)}}{${match.group(3)}}\$';
      }
      return match.group(0)!;
    });
    
    // Üslü ifadeler: x^2, v_T^2 gibi (önce karmaşık olanları)
    result = result.replaceAllMapped(RegExp(r'(\w+)_(\w+)\^(\w+)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return '\$${match.group(1)}_{${match.group(2)}}^{${match.group(3)}}\$';
      }
      return match.group(0)!;
    });
    
    // Üslü ifadeler (basit): x^2, v^2 gibi
    result = result.replaceAllMapped(RegExp(r'(\w+)\^(\w+)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return '\$${match.group(1)}^{${match.group(2)}}\$';
      }
      return match.group(0)!;
    });
    
    // Alt indisler: h_X, v_T, N_T gibi
    result = result.replaceAllMapped(RegExp(r'(\w+)_(\w+)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && 
          !match.group(0)!.contains('\$') && 
          !match.group(0)!.contains('^')) {
        return '\$${match.group(1)}_{${match.group(2)}}\$';
      }
      return match.group(0)!;
    });
    
    // Çarpma işaretleri: · (middle dot) veya boşluk
    result = result.replaceAllMapped(RegExp(r'(\w+)\s*·\s*(\w+)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return '\$${match.group(1)} \\cdot ${match.group(2)}\$';
      }
      return match.group(0)!;
    });
    
    // Eşittir işaretleri matematiksel bağlamda: ⇒, =>, →
    result = result.replaceAll('⇒', r'$\Rightarrow$');
    result = result.replaceAllMapped(RegExp(r'=>'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return r'$\Rightarrow$';
      }
      return match.group(0)!;
    });
    result = result.replaceAll('→', r'$\rightarrow$');
    
    // ∈ (element of) sembolü
    result = result.replaceAll('∈', r'$\in$');
    
    // Limit ifadeleri: lim_{x \to p}, lim_{x to p}, lim_{x->p} gibi
    result = result.replaceAllMapped(RegExp(r'\blim_\{([^}]+)\s*(?:to|->|→)\s*([^}]+)\}(?!\s*\()', multiLine: true), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final varName = match.group(1)!.trim();
        final toValue = match.group(2)!.trim();
        return r'\lim_{' + varName + r' \to ' + toValue + r'}';
      }
      return match.group(0)!;
    });
    
    // lim_{x \to p^+} veya lim_{x \to p^-} gibi ifadeler
    result = result.replaceAllMapped(RegExp(r'\blim_\{([^}]+)\s*(?:to|->|→)\s*([^}]+)\^([+-])\}', multiLine: true), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final varName = match.group(1)!.trim();
        final toValue = match.group(2)!.trim();
        final sign = match.group(3)!;
        return r'\lim_{' + varName + r' \to ' + toValue + r'^{' + sign + r'}}';
      }
      return match.group(0)!;
    });
    
    // Trigonometrik fonksiyonlar: sin, cos, tan, cot, sec, csc
    result = result.replaceAllMapped(RegExp(r'(?i)\b(sin|cos|tan|cot|sec|csc|arcsin|arccos|arctan|arccot|arcsec|arccsc)\s*\(([^)]+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final funcName = match.group(1)!.toLowerCase();
        final arg = match.group(2)!;
        return r'\' + funcName + r'{' + arg + r'}';
      }
      return match.group(0)!;
    });
    
    // Logaritma: log, ln, log_base
    result = result.replaceAllMapped(RegExp(r'(?i)\blog_\{([^}]+)\}\s*\(([^)]+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final base = match.group(1)!;
        final arg = match.group(2)!;
        return r'\log_{' + base + r'}{' + arg + r'}';
      }
      return match.group(0)!;
    });
    result = result.replaceAllMapped(RegExp(r'(?i)\b(ln|log)\s*\(([^)]+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final funcName = match.group(1)!.toLowerCase();
        final arg = match.group(2)!;
        if (funcName == 'ln') {
          return r'\ln{' + arg + r'}';
        } else {
          return r'\log{' + arg + r'}';
        }
      }
      return match.group(0)!;
    });
    
    // Kök ifadeleri: sqrt, n-th root
    result = result.replaceAllMapped(RegExp(r'(?i)\bsqrt\[([^\]]+)\]\s*\(([^)]+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final n = match.group(1)!;
        final arg = match.group(2)!;
        return r'\sqrt[' + n + r']{' + arg + r'}';
      }
      return match.group(0)!;
    });
    result = result.replaceAllMapped(RegExp(r'(?i)\bsqrt\s*\(([^)]+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final arg = match.group(1)!;
        return r'\sqrt{' + arg + r'}';
      }
      return match.group(0)!;
    });
    
    // Toplam ve çarpım: sum, prod
    result = result.replaceAllMapped(RegExp(r'(?i)\b(sum|prod)_\{([^}]+)\}\^\{([^}]+)\}'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final op = match.group(1)!.toLowerCase();
        final lower = match.group(2)!;
        final upper = match.group(3)!;
        return r'\' + op + r'_{' + lower + r'}^{' + upper + r'}';
      }
      return match.group(0)!;
    });
    
    // İntegral: int, integral
    result = result.replaceAllMapped(RegExp(r'(?i)\b(int|integral)_\{([^}]+)\}\^\{([^}]+)\}'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final lower = match.group(2)!;
        final upper = match.group(3)!;
        return r'\int_{' + lower + r'}^{' + upper + r'}';
      }
      return match.group(0)!;
    });
    result = result.replaceAllMapped(RegExp(r'(?i)\b(int|integral)\s*\('), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        return r'\int ';
      }
      return match.group(0)!;
    });
    
    // Türev: d/dx, partial
    result = result.replaceAllMapped(RegExp(r'(?i)\bd\s*/\s*d([a-zA-Z])'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final varName = match.group(1)!;
        return r'\frac{d}{d' + varName + r'}';
      }
      return match.group(0)!;
    });
    result = result.replaceAllMapped(RegExp(r'(?i)\bpartial\s*/\s*partial([a-zA-Z])'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final varName = match.group(1)!;
        return r'\frac{\partial}{\partial ' + varName + r'}';
      }
      return match.group(0)!;
    });
    
    // Fonksiyonlar: max, min, sup, inf
    result = result.replaceAllMapped(RegExp(r'(?i)\b(max|min|sup|inf)\s*\(([^)]+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final funcName = match.group(1)!.toLowerCase();
        final arg = match.group(2)!;
        return r'\' + funcName + r'{' + arg + r'}';
      }
      return match.group(0)!;
    });
    
    // Binom katsayıları: C(n,k), binom(n,k)
    result = result.replaceAllMapped(RegExp(r'(?i)\b(C|binom)\s*\(([^,]+),\s*([^)]+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final n = match.group(2)!.trim();
        final k = match.group(3)!.trim();
        return r'\binom{' + n + r'}{' + k + r'}';
      }
      return match.group(0)!;
    });
    
    // Modüler aritmetik: a mod b, a ≡ b (mod n)
    result = result.replaceAllMapped(RegExp(r'(?i)\b([a-zA-Z0-9]+)\s+mod\s+([a-zA-Z0-9]+)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final a = match.group(1)!;
        final b = match.group(2)!;
        return r'$' + a + r' \bmod ' + b + r'$';
      }
      return match.group(0)!;
    });
    
    // Kombinasyon ve permütasyon: P(n,k)
    result = result.replaceAllMapped(RegExp(r'\bP\s*\(([^,]+),\s*([^)]+)\)'), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$')) {
        final n = match.group(1)!.trim();
        final k = match.group(2)!.trim();
        return r'$P_{' + k + r'}^{' + n + r'}$';
      }
      return match.group(0)!;
    });
    
    // Dizi ve seriler: a_n, {a_n}
    result = result.replaceAllMapped(RegExp(r'\b([a-zA-Z])_\{([^}]+)\}', multiLine: true), (match) {
      if (!match.group(0)!.contains('__LATEX_') && !match.group(0)!.contains('\$') && 
          !match.group(0)!.contains('^')) {
        final varName = match.group(1)!;
        final index = match.group(2)!;
        // Eğer zaten matematiksel bir bağlamdaysa (eşittir, parantez, vb. yakınında)
        final before = match.start > 0 ? result.substring(0, match.start) : '';
        final after = match.end < result.length ? result.substring(match.end) : '';
        if (before.contains('=') || before.contains('(') || after.contains(')') || 
            after.contains('=') || after.contains(',') || before.endsWith(' ') ||
            RegExp(r'[+\-*/]').hasMatch(before.substring(before.length - 1).isEmpty ? '' : before.substring(before.length - 1))) {
          return r'$' + varName + r'_{' + index + r'}$';
        }
      }
      return match.group(0)!;
    });
    
    // Placeholder'ları geri yükle
    latexPlaceholders.forEach((placeholder, original) {
      result = result.replaceAll(placeholder, original);
    });
    
    return result;
  }

  String _cleanLatexExpression(String expr) {
    // LaTeX ifadesini temizle ve düzelt
    String cleaned = expr.trim();
    
    // Boş ifadeleri kontrol et
    if (cleaned.isEmpty) return '';
    
    // Eksik kapanış parantezlerini kontrol et ve düzelt
    int openBraces = cleaned.split('{').length - 1;
    int closeBraces = cleaned.split('}').length - 1;
    if (openBraces > closeBraces) {
      // Eksik kapanış parantezleri ekle
      cleaned += '}' * (openBraces - closeBraces);
    }
    
    // Eksik kapanış parantezlerini kontrol et (normal parantezler)
    int openParens = cleaned.split('(').length - 1;
    int closeParens = cleaned.split(')').length - 1;
    if (openParens > closeParens) {
      // Eksik kapanış parantezleri ekle
      cleaned += ')' * (openParens - closeParens);
    }
    
    // Geçersiz karakterleri temizle (sadece LaTeX'e uygun karakterler)
    // Özel LaTeX karakterlerini koru: \, {, }, ^, _, $, &, %, #, ~, ^, _
    // Geçersiz kontrol karakterlerini kaldır
    cleaned = cleaned.replaceAll(RegExp(r'[\x00-\x08\x0B-\x0C\x0E-\x1F]'), '');
    
    // Hatalı escape karakterlerini düzelt
    cleaned = cleaned.replaceAll(RegExp(r'\\{2,}'), r'\');
    
    return cleaned;
  }

  String _convertMathExpression(String expr) {
    // Matematiksel ifadeyi LaTeX formatına çevir
    String result = expr.trim();
    
    // 2/x - a gibi ifadeleri çevir
    result = result.replaceAllMapped(RegExp(r'(\d+)\s*/\s*(\w+)\s*-\s*([a-zA-Z])'), (match) {
      return r'\frac{' + match.group(1)! + r'}{' + match.group(2)! + r'} - ' + match.group(3)!;
    });
    
    // 4-a, 14-a, 13-a gibi ifadeleri çevir
    result = result.replaceAllMapped(RegExp(r'(\d+)\s*-\s*([a-zA-Z])'), (match) {
      return match.group(1)! + r' - ' + match.group(2)!;
    });
    
    // 2/x gibi ifadeleri çevir
    result = result.replaceAllMapped(RegExp(r'(\d+)\s*/\s*(\w+)'), (match) {
      return r'\frac{' + match.group(1)! + r'}{' + match.group(2)! + r'}';
    });
    
    // Parantez içindeki ifadeler: (4-a, 14-a) gibi
    result = result.replaceAllMapped(RegExp(r'\((\d+)\s*-\s*([a-zA-Z])\)'), (match) {
      return r'\left(' + match.group(1)! + r' - ' + match.group(2)! + r'\right)';
    });
    
    return result;
  }

  Widget _buildTextWithMath(String text, {bool isBlock = false, double? fontSize, Color? textColor}) {
    // Önce düz metindeki matematiksel ifadeleri LaTeX formatına çevir
    final convertedText = _convertToLatex(text);
    
    // LaTeX matematik ifadelerini parse et ($...$ veya $$...$$)
    final mathPattern = RegExp(r'\$([^$]+)\$');
    final mathBlockPattern = RegExp(r'\$\$([^$]+)\$\$');
    
    final effectiveFontSize = fontSize ?? (isBlock ? 18.0 : 15.0);
    final effectiveTextColor = textColor ?? Colors.white.withOpacity(0.95);
    
    // Block mode - matematik ifadesini blok halinde göster
    if (isBlock) {
      // Önce block math'leri kontrol et ($$...$$)
      if (mathBlockPattern.hasMatch(convertedText)) {
        final matches = mathBlockPattern.allMatches(convertedText);
        if (matches.length == 1 && convertedText.trim() == matches.first.group(0)) {
          // Tüm satır matematik bloğu
          try {
            final mathContent = matches.first.group(1) ?? '';
            final cleanedMath = _cleanLatexExpression(mathContent);
            if (cleanedMath.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Math.tex(
                  cleanedMath,
                  textStyle: TextStyle(
                    color: effectiveTextColor,
                    fontSize: effectiveFontSize,
                  ),
                ),
              );
            } else {
              return SelectableText(
                text,
                style: TextStyle(
                  color: effectiveTextColor,
                  fontSize: effectiveFontSize,
                  height: 1.6,
                ),
              );
            }
          } catch (e) {
            // Hata durumunda normal text göster (hata mesajı gösterme)
            return SelectableText(
              text,
              style: TextStyle(
                color: effectiveTextColor,
                fontSize: effectiveFontSize,
                height: 1.6,
              ),
            );
          }
        }
      }
      
      // Inline math varsa, onu da blok olarak göster
      if (mathPattern.hasMatch(convertedText)) {
        final matches = mathPattern.allMatches(convertedText);
        if (matches.length == 1 && convertedText.trim().replaceAll(' ', '') == matches.first.group(0)?.replaceAll(' ', '')) {
          try {
            final mathContent = matches.first.group(1) ?? '';
            final cleanedMath = _cleanLatexExpression(mathContent);
            if (cleanedMath.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Math.tex(
                  cleanedMath,
                  textStyle: TextStyle(
                    color: effectiveTextColor,
                    fontSize: effectiveFontSize,
                  ),
                ),
              );
            }
          } catch (e) {
            // Fallback - hata mesajı gösterme
          }
        }
      }
    }
    
    // Önce block math'leri kontrol et ($$...$$) - normal mode
    if (mathBlockPattern.hasMatch(convertedText)) {
      final matches = mathBlockPattern.allMatches(convertedText);
      if (matches.length == 1 && convertedText.trim() == matches.first.group(0)) {
        // Tüm satır matematik bloğu
        try {
          final mathContent = matches.first.group(1) ?? '';
          final cleanedMath = _cleanLatexExpression(mathContent);
          if (cleanedMath.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Math.tex(
                cleanedMath,
                textStyle: TextStyle(
                  color: effectiveTextColor,
                  fontSize: effectiveFontSize,
                ),
              ),
            );
          } else {
            return SelectableText(
              text,
              style: TextStyle(
                color: effectiveTextColor,
                fontSize: effectiveFontSize,
                height: 1.6,
              ),
            );
          }
        } catch (e) {
          // Hata durumunda normal text göster (hata mesajı gösterme)
          return SelectableText(
            text,
            style: TextStyle(
              color: effectiveTextColor,
              fontSize: effectiveFontSize,
              height: 1.6,
            ),
          );
        }
      }
    }
    
    // Inline math ($...$) ve bold (**...**) içeren metinleri parse et
    final List<Widget> widgets = [];
    int lastIndex = 0;
    
    // Önce tüm matematik ve bold pattern'lerini bul
    final allMatches = <_MatchInfo>[];
    
    // Bold pattern'leri bul
    final boldPattern = RegExp(r'\*\*([^*]+)\*\*');
    for (final match in boldPattern.allMatches(convertedText)) {
      allMatches.add(_MatchInfo(
        start: match.start,
        end: match.end,
        type: _MatchType.bold,
        content: match.group(1) ?? '',
      ));
    }
    
    // Inline math pattern'lerini bul
    for (final match in mathPattern.allMatches(convertedText)) {
      allMatches.add(_MatchInfo(
        start: match.start,
        end: match.end,
        type: _MatchType.math,
        content: match.group(1) ?? '',
      ));
    }
    
    // Sırala
    allMatches.sort((a, b) => a.start.compareTo(b.start));
    
    // Çakışmaları çöz (bold ve math çakışırsa math öncelikli)
    final resolvedMatches = <_MatchInfo>[];
    for (int i = 0; i < allMatches.length; i++) {
      bool overlaps = false;
      for (int j = 0; j < resolvedMatches.length; j++) {
        if (allMatches[i].start < resolvedMatches[j].end &&
            allMatches[i].end > resolvedMatches[j].start) {
          overlaps = true;
          // Math öncelikli
          if (allMatches[i].type == _MatchType.math) {
            resolvedMatches.removeAt(j);
            resolvedMatches.add(allMatches[i]);
          }
          break;
        }
      }
      if (!overlaps) {
        resolvedMatches.add(allMatches[i]);
      }
    }
    
    resolvedMatches.sort((a, b) => a.start.compareTo(b.start));
    
    // Widgets oluştur
    for (final match in resolvedMatches) {
      // Match'ten önceki normal text
      if (match.start > lastIndex) {
        final normalText = convertedText.substring(lastIndex, match.start);
        if (normalText.isNotEmpty) {
          widgets.add(SelectableText(
            normalText,
            style: TextStyle(
              color: effectiveTextColor,
              fontSize: effectiveFontSize,
              height: 1.7,
              letterSpacing: 0.2,
            ),
          ));
        }
      }
      
      // Match içeriği
      if (match.type == _MatchType.bold) {
        widgets.add(SelectableText(
          match.content,
          style: TextStyle(
            color: effectiveTextColor,
            fontSize: effectiveFontSize,
            fontWeight: FontWeight.bold,
            height: 1.7,
          ),
        ));
      } else if (match.type == _MatchType.math) {
        // Matematik ifadesi
        try {
          // LaTeX ifadesini temizle ve doğrula
          final cleanedMath = _cleanLatexExpression(match.content);
          if (cleanedMath.isNotEmpty) {
            widgets.add(
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                child: Math.tex(
                  cleanedMath,
                  textStyle: TextStyle(
                    color: effectiveTextColor,
                    fontSize: effectiveFontSize + 1,
                  ),
                ),
              ),
            );
          } else {
            // Boş veya geçersiz LaTeX, normal text olarak göster
            widgets.add(SelectableText(
              match.content,
              style: TextStyle(
                color: effectiveTextColor,
                fontSize: effectiveFontSize,
                height: 1.7,
              ),
            ));
          }
        } catch (e) {
          // Parse hatası durumunda normal text olarak göster (hata mesajı gösterme)
          widgets.add(SelectableText(
            match.content,
            style: TextStyle(
              color: effectiveTextColor,
              fontSize: effectiveFontSize,
              height: 1.7,
            ),
          ));
        }
      }
      
      lastIndex = match.end;
    }
    
    // Kalan normal text
    if (lastIndex < convertedText.length) {
      final normalText = convertedText.substring(lastIndex);
      if (normalText.isNotEmpty) {
        widgets.add(SelectableText(
          normalText,
          style: TextStyle(
            color: effectiveTextColor,
            fontSize: effectiveFontSize,
            height: 1.7,
            letterSpacing: 0.2,
          ),
        ));
      }
    }
    
    if (widgets.isEmpty) {
      return SelectableText(
        text,
        style: TextStyle(
          color: effectiveTextColor,
          fontSize: effectiveFontSize,
          height: 1.7,
          letterSpacing: 0.2,
        ),
      );
    }
    
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: widgets,
    );
  }

  Widget _buildReportErrorButton(ChatMessage aiMessage, int messageIndex) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return Padding(
      padding: EdgeInsets.only(left: width * 0.111, top: height * 0.01, bottom: height * 0.01),
      child: InkWell(
        onTap: () => _showReportErrorDialog(aiMessage, messageIndex),
        borderRadius: BorderRadius.circular(width * 0.022),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.033, vertical: height * 0.01),
          decoration: BoxDecoration(
            color: Colors.orange.withOpacity(0.15),
            borderRadius: BorderRadius.circular(width * 0.022),
            border: Border.all(
              color: Colors.orange.withOpacity(0.3),
              width: width * 0.003,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.bug_report,
                size: width * 0.044,
                color: Colors.orange.withOpacity(0.9),
              ),
              SizedBox(width: width * 0.017),
              Text(
                'Hata Bildir',
                style: TextStyle(
                  color: Colors.orange.withOpacity(0.9),
                  fontSize: width * 0.036,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showReportErrorDialog(ChatMessage aiMessage, int messageIndex) async {
    // Kullanıcının gönderdiği resmi bul
    String? questionText;
    XFile? questionImage;
    
    // Önceki mesajları kontrol et
    for (int i = messageIndex - 1; i >= 0; i--) {
      if (_messages[i].isUser && _messages[i].image != null) {
        questionImage = _messages[i].image;
        break;
      }
    }

    final noteController = TextEditingController();
    final subjectController = TextEditingController(
      text: 'AI Cevap Hatası',
    );

    final l10n = AppLocalizations.of(context);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),
        title: Row(
          children: [
            Icon(Icons.bug_report, color: Colors.orange, size: 24),
            const SizedBox(width: 8),
            const Text(
              'Hata Bildir',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'AI\'nin verdiği cevap hatalı mı? Bize bildirin, düzeltelim.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: subjectController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Konu',
                  labelStyle: const TextStyle(color: Colors.white70),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white30),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (questionImage != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.image, color: Colors.white.withOpacity(0.7), size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Soru fotoğrafı mevcut',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AI Çözümü:',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      aiMessage.text ?? '',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 13,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: noteController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Hata açıklaması (zorunlu)',
                  labelStyle: const TextStyle(color: Colors.white70),
                  hintText: 'AI\'nin cevabında ne yanlış?',
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white30),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.orange),
                  ),
                ),
                maxLines: 4,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              l10n?.cancel ?? 'İptal',
              style: const TextStyle(color: Colors.white70),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              if (noteController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Lütfen hata açıklaması girin'),
                    backgroundColor: Colors.orange,
                  ),
                );
                return;
              }
              
              await _submitErrorReport(
                subjectController.text,
                questionText,
                aiMessage.text ?? '',
                noteController.text,
                questionImage,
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
    String? questionText,
    String aiSolution,
    String userNote,
    XFile? questionImage,
  ) async {
    try {
      if (!Supabase.instance.isInitialized) return;
      
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      if (currentUser == null) return;

      await supabase.from('reported_errors').insert({
        'user_id': currentUser.id,
        'subject': subject.isNotEmpty ? subject : 'AI Cevap Hatası',
        'question_text': questionText,
        'ai_solution': aiSolution.isNotEmpty ? aiSolution : null,
        'user_note': userNote.isNotEmpty ? userNote : null,
      });

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.errorReportSuccess ?? 'Hata raporu gönderildi. Teşekkürler!',
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint('[AskQuestion] Error report error: $e');
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n?.errorReportFailed ?? 'Hata raporu gönderilemedi',
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    }
  }

  Widget _buildImagePreview() {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.044, vertical: height * 0.01),
      padding: EdgeInsets.all(width * 0.033),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(width * 0.033),
        border: Border.all(
          color: const Color(0xFF2196F3).withOpacity(0.5),
          width: width * 0.003,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _showImageFullScreen(),
            child: ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.022),
            child: Image.file(
              File(_selectedImageForSend!.path),
              width: width * 0.167,
              height: width * 0.167,
              fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: width * 0.033),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n?.photoSelected ?? 'Fotoğraf seçildi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.039,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: height * 0.005),
                Text(
                  l10n?.pressSendToSend ?? 'Göndermek için ok butonuna basın',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: width * 0.033,
                  ),
                ),
                SizedBox(height: height * 0.008),
                Text(
                  l10n?.photoQualityWarning ?? 'Göndermeden önce fotoğrafın net ve yazının okunabilir olduğundan emin olun.',
                  style: TextStyle(
                    color: Colors.orange.withOpacity(0.8),
                    fontSize: width * 0.031,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.close, color: Colors.white, size: width * 0.056),
            onPressed: () {
              setState(() {
                _selectedImageForSend = null;
              });
            },
            tooltip: l10n?.cancel ?? 'Kaldır',
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width * 0.044, vertical: height * 0.01),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(width * 0.056),
          topRight: Radius.circular(width * 0.056),
        ),
        border: Border(
          top: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: width * 0.003,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Metin alanı (önce)
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: width * 0.044, vertical: height * 0.01),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(width * 0.067),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                    width: width * 0.003,
                  ),
                ),
                child: TextField(
                  controller: _textController,
                  enabled: !_isProcessing,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.039,
                  ),
                  decoration: InputDecoration(
                    hintText: _isProcessing
                        ? (l10n?.solvingQuestion ?? 'Sorunuz çözülüyor...')
                        : (l10n?.photoInputPlaceholder ?? 'Soru veya fotoğraf...'),
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontSize: width * 0.039,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    isDense: true,
                  ),
                  maxLines: null,
                  textInputAction: TextInputAction.newline,
                ),
              ),
            ),
            SizedBox(width: width * 0.022),
            // Galeri butonu (sağda)
            Container(
              width: width * 0.122,
              height: width * 0.122,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(width * 0.033),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: width * 0.003,
                ),
              ),
              child: IconButton(
                icon: Icon(Icons.photo_library, color: Colors.white, size: width * 0.067),
                onPressed: _isProcessing
                    ? null
                    : () => _pickImage(ImageSource.gallery),
                tooltip: l10n?.selectFromGallery ?? 'Galeriden seç',
                padding: EdgeInsets.zero,
              ),
            ),
            SizedBox(width: width * 0.022),
            // Kamera butonu (sağda)
            Container(
              width: width * 0.122,
              height: width * 0.122,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(width * 0.033),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: width * 0.003,
                ),
              ),
              child: IconButton(
                icon: Icon(Icons.camera_alt, color: Colors.white, size: width * 0.067),
                onPressed: _isProcessing
                    ? null
                    : () => _pickImage(ImageSource.camera),
                tooltip: l10n?.takePhoto ?? 'Kamera ile çek',
                padding: EdgeInsets.zero,
              ),
            ),
            SizedBox(width: width * 0.022),
            // Send butonu (kırmızı yuvarlak)
            Container(
              width: width * 0.122,
              height: width * 0.122,
              decoration: BoxDecoration(
                color: _selectedImageForSend != null && !_isProcessing
                    ? const Color(0xFFbf0000)
                    : Colors.grey.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(Icons.send, color: Colors.white, size: width * 0.056),
                onPressed: (_selectedImageForSend != null && !_isProcessing)
                    ? _sendImage
                    : null,
                tooltip: 'Gönder',
                padding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWarningMessage() {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width * 0.044, vertical: height * 0.01),
      child: Center(
        child: Text(
          l10n?.aiWarningMessage ?? 'Bahamut hata yapabilir, cevapları kontrol edin.',
          style: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: width * 0.031,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  void _showImageFullScreen() {
    if (_selectedImageForSend == null) return;
    
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.of(context).size;
    
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.9),
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                child: Image.file(
                  File(_selectedImageForSend!.path),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: size.height * 0.05,
              left: size.width * 0.05,
              child: IconButton(
                icon: const Icon(Icons.crop, color: Colors.white, size: 28),
                onPressed: () async {
                  Navigator.of(context).pop(); // Önce dialog'u kapat
                  if (_selectedImageForSend != null) {
                    final croppedFile = await _cropImage(_selectedImageForSend!);
                    if (croppedFile != null && mounted) {
                      setState(() {
                        _selectedImageForSend = croppedFile;
                      });
                    }
                  }
                },
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  shape: const CircleBorder(),
                ),
                tooltip: l10n?.cropPhoto ?? 'Fotoğrafı Kırp',
              ),
            ),
            Positioned(
              top: size.height * 0.05,
              right: size.width * 0.05,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 32),
                onPressed: () => Navigator.of(context).pop(),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  shape: const CircleBorder(),
                ),
              ),
            ),
            Positioned(
              bottom: size.height * 0.05,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    l10n?.photoQualityWarning ?? 'Göndermeden önce fotoğrafın net ve yazının okunabilir olduğundan emin olun.',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _MatchType { bold, math }

class _MatchInfo {
  final int start;
  final int end;
  final _MatchType type;
  final String content;
  
  _MatchInfo({
    required this.start,
    required this.end,
    required this.type,
    required this.content,
  });
}

class _ExpandableAnalysisWidget extends StatefulWidget {
  final String analysis;
  final Widget Function(String) buildStepsContent;
  final Widget Function(String, {bool isBlock, double? fontSize}) buildTextWithMath;

  const _ExpandableAnalysisWidget({
    required this.analysis,
    required this.buildStepsContent,
    required this.buildTextWithMath,
  });

  @override
  State<_ExpandableAnalysisWidget> createState() => _ExpandableAnalysisWidgetState();
}

class _ExpandableAnalysisWidgetState extends State<_ExpandableAnalysisWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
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
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(
                    'Analiz',
                    style: TextStyle(
                      color: const Color(0xFFbf0000),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: widget.buildStepsContent(widget.analysis),
            ),
        ],
      ),
    );
  }
}

