import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'dart:async';
import 'package:confetti/confetti.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:io';
import '../l10n/app_localizations.dart';

// Veritabanından gelen product modeli
class Product {
  final String id;
  final String name;
  final String platform;
  final String storeId;
  final double referencePriceUsd;
  final double referencePriceTry;
  final Map<String, dynamic> entitlements;
  final bool isActive;
  final bool giftOnly;

  Product({
    required this.id,
    required this.name,
    required this.platform,
    required this.storeId,
    required this.referencePriceUsd,
    required this.referencePriceTry,
    required this.entitlements,
    required this.isActive,
    required this.giftOnly,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      platform: json['platform'] as String,
      storeId: json['store_id'] as String,
      referencePriceUsd: (json['reference_price_usd'] as num).toDouble(),
      referencePriceTry: (json['reference_price_try'] as num).toDouble(),
      entitlements: json['entitlements'] as Map<String, dynamic>? ?? {},
      isActive: json['is_active'] as bool? ?? true,
      giftOnly: json['gift_only'] as bool? ?? false,
    );
  }
}

class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  bool _isAvailable = false;
  List<ProductDetails> _storeProducts = [];
  List<Product> _dbProducts = [];
  bool _isLoading = true;
  bool _purchasePending = false;
  String? _loadingProductId;
  final ConfettiController _confettiController = ConfettiController(duration: const Duration(seconds: 3));

  @override
  void initState() {
    super.initState();
    _initializePurchase();
  }

  Future<void> _initializePurchase() async {
    // Önce veritabanından ürünleri yükle
    await _loadProductsFromDatabase();
    
    _isAvailable = await _inAppPurchase.isAvailable();
    if (!_isAvailable) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    // Satın alma güncellemelerini dinle
    _subscription = _inAppPurchase.purchaseStream.listen(
      _onPurchaseUpdate,
      onDone: () => _subscription.cancel(),
      onError: (error) => _handleError(error),
    );

    // Store'dan ürün bilgilerini yükle
    await _loadProductsFromStore();
  }

  Future<void> _loadProductsFromDatabase() async {
    try {
      if (!Supabase.instance.isInitialized) {
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final supabase = Supabase.instance.client;
      
      // Platform'u belirle
      final platform = Platform.isAndroid 
          ? 'android' 
          : Platform.isIOS 
              ? 'ios' 
              : 'web';

      // Aktif ürünleri ve mevcut platform için olanları çek
      final response = await supabase
          .from('products')
          .select('*')
          .eq('is_active', true)
          .eq('platform', platform)
          .order('reference_price_try', ascending: true);

      setState(() {
        // Tüm ürünleri göster (filtreleme yok)
        _dbProducts = (response as List<dynamic>)
            .map((json) => Product.fromJson(json as Map<String, dynamic>))
            .toList();
      });
    } catch (e) {
      debugPrint('[Market] Database error: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadProductsFromStore() async {
    if (!_isAvailable || _dbProducts.isEmpty) return;

    // Veritabanındaki store_id'leri topla
    final productIds = _dbProducts
        .map((product) => product.storeId)
        .where((id) => id.isNotEmpty)
        .toSet();

    if (productIds.isEmpty) return;

    final ProductDetailsResponse response = await _inAppPurchase.queryProductDetails(productIds);
    
    if (response.error != null) {
      _handleError(response.error!);
      return;
    }

    setState(() {
      _storeProducts = response.productDetails;
    });
  }

  void _onPurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) async {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        setState(() {
          _purchasePending = true;
        });
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          _handleError(purchaseDetails.error!);
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          await _handleSuccessfulPurchase(purchaseDetails);
        }
        
        if (purchaseDetails.pendingCompletePurchase) {
          _inAppPurchase.completePurchase(purchaseDetails);
        }
        
        setState(() {
          _purchasePending = false;
          _loadingProductId = null;
        });
      }
    }
  }

  Future<void> _handleSuccessfulPurchase(PurchaseDetails purchaseDetails) async {
    try {
      if (!Supabase.instance.isInitialized) {
        debugPrint('[Market] Supabase not initialized');
        _showSuccessDialogOnly(purchaseDetails);
        return;
      }

      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      
      if (currentUser == null) {
        debugPrint('[Market] User not authenticated');
        _showSuccessDialogOnly(purchaseDetails);
        return;
      }

      // Veritabanından ürün bilgilerini bul
      final product = _dbProducts.firstWhere(
        (p) => p.storeId == purchaseDetails.productID,
        orElse: () => _dbProducts.first,
      );

      // Entitlements'tan bilgileri al
      final dailyLimit = product.entitlements['daily_limit'] as int? ?? 0;
      final isPriority = product.entitlements['priority'] as bool? ?? false;
      final creditAmount = product.entitlements['credit_amount'] as int? ?? 0;
      
      // Pro üyelik kontrolü (Bahamut Pro veya Max ise)
      final isPro = product.name.toLowerCase().contains('pro') || 
                    product.name.toLowerCase().contains('max');

      // 1. Purchases tablosuna kayıt ekle
      try {
        await supabase.from('purchases').insert({
          'user_id': currentUser.id,
          'product_id': product.id,
          'store_product_id': purchaseDetails.productID,
          'platform': Platform.isAndroid ? 'android' : 'ios',
          'transaction_id': purchaseDetails.purchaseID ?? '',
          'status': 'completed',
          'purchase_date': purchaseDetails.transactionDate ?? DateTime.now().toIso8601String(),
          'price': purchaseDetails.verificationData.source == 'app_store' 
              ? ((purchaseDetails.verificationData.serverVerificationData as Map?)?['price']?.toString())
              : null,
        });
        debugPrint('[Market] Purchase saved to database');
      } catch (e) {
        debugPrint('[Market] Error saving purchase: $e');
        // Hata olsa bile devam et
      }

      // 2. User Usage tablosunu güncelle
      try {
        // Mevcut kullanım bilgilerini al
        final currentUsage = await supabase
            .from('user_usage')
            .select('*')
            .eq('user_id', currentUser.id)
            .maybeSingle();

        final currentCredits = (currentUsage?['credits'] as num?)?.toInt() ?? 0;
        final newCredits = currentCredits + creditAmount;

        // User usage'ı güncelle veya oluştur
        await supabase.from('user_usage').upsert({
          'user_id': currentUser.id,
          'credits': newCredits,
          'is_pro': isPro,
          'daily_limit': dailyLimit > 0 ? dailyLimit : (currentUsage?['daily_limit'] ?? 0),
          'priority': isPriority,
          'updated_at': DateTime.now().toIso8601String(),
        }, onConflict: 'user_id');
        
        debugPrint('[Market] User usage updated: credits=$newCredits, is_pro=$isPro, daily_limit=$dailyLimit');
      } catch (e) {
        debugPrint('[Market] Error updating user usage: $e');
        // Hata olsa bile devam et
      }

      // 3. Başarı dialogunu göster
      _showSuccessDialog(product, dailyLimit, isPriority, creditAmount);
      
    } catch (e) {
      debugPrint('[Market] Error in _handleSuccessfulPurchase: $e');
      // Hata durumunda da dialog göster
      _showSuccessDialogOnly(purchaseDetails);
    }
  }

  void _showSuccessDialog(Product product, int dailyLimit, bool isPriority, int creditAmount) {
    // Konfeti efekti göster
    _confettiController.play();

    // Başarı mesajı göster
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _SuccessDialog(
        productName: product.name,
        dailyLimit: dailyLimit,
        isPriority: isPriority,
        confettiController: _confettiController,
        creditAmount: creditAmount,
      ),
    );
  }

  void _showSuccessDialogOnly(PurchaseDetails purchaseDetails) {
    // Veritabanından ürün bilgilerini bul
    final product = _dbProducts.firstWhere(
      (p) => p.storeId == purchaseDetails.productID,
      orElse: () => _dbProducts.first,
    );

    // Entitlements'tan bilgileri al
    final dailyLimit = product.entitlements['daily_limit'] as int? ?? 0;
    final isPriority = product.entitlements['priority'] as bool? ?? false;
    final creditAmount = product.entitlements['credit_amount'] as int? ?? 0;

    _showSuccessDialog(product, dailyLimit, isPriority, creditAmount);
  }

  void _handleError(IAPError error) {
    setState(() {
      _purchasePending = false;
      _loadingProductId = null;
    });

    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n?.errorGeneric(error.message) ?? 'Hata: ${error.message}'),
        backgroundColor: Colors.red,
      ),
    );
  }

  Future<void> _buyProduct(ProductDetails productDetails) async {
    if (!_isAvailable) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n?.errorPurchaseUnavailable ?? 'Satın alma şu anda kullanılamıyor'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Gift only paket kontrolü
    final dbProduct = _dbProducts.firstWhere(
      (p) => p.storeId == productDetails.id,
      orElse: () => _dbProducts.first,
    );

    if (dbProduct.giftOnly) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n?.giftNote ?? 'Bu paket sadece hediye içindir. Satın alan kullanamaz.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _purchasePending = true;
      _loadingProductId = productDetails.id;
    });

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: productDetails,
    );

    await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
  }

  @override
  void dispose() {
    _subscription.cancel();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF212121),
      body: Stack(
        children: [
          Builder(
            builder: (context) {
              final size = MediaQuery.of(context).size;
              final width = size.width;
              final height = size.height;
              
              return ListView(
                padding: EdgeInsets.all(width * 0.056),
                children: [
                  // Kredi paketleri başlığı
                  Builder(
                    builder: (context) {
                      final l10n = AppLocalizations.of(context);
                      return Text(
                        l10n?.creditPackages ?? 'Kredi Paketleri',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.056,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                  SizedBox(height: height * 0.02),
                  // Kredi paketleri
                  if (_isLoading)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.all(width * 0.089),
                        child: const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                        ),
                      ),
                    )
                  else if (_dbProducts.isEmpty)
                    Builder(
                      builder: (context) {
                        final l10n = AppLocalizations.of(context);
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.all(width * 0.089),
                            child: Text(
                              l10n?.noProductsAvailable ?? 'Şu anda ürün bulunmamaktadır',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: width * 0.044,
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  else ...[
                    // Tüm ürünler listesi
                    ...List.generate(_dbProducts.length, (index) {
                      final dbProduct = _dbProducts[index];
                      ProductDetails? storeProduct;
                      try {
                        storeProduct = _storeProducts.firstWhere(
                          (p) => p.id == dbProduct.storeId,
                        );
                      } catch (e) {
                        storeProduct = _storeProducts.isNotEmpty ? _storeProducts.first : null;
                      }

                      // Renk seçimi (sıraya göre)
                      final colors = [
                        Colors.red,
                        Colors.blue,
                        Colors.green,
                        Colors.orange,
                        Colors.purple,
                      ];
                      final color = colors[index % colors.length];

                      // Badge seçimi
                      final l10n = AppLocalizations.of(context);
                      String badge = '';
                      if (index == 0 && _dbProducts.length > 1) {
                        badge = l10n?.mostPopular ?? 'En popüler';
                      } else if (index == 1 && _dbProducts.length > 2) {
                        badge = l10n?.bestValue ?? 'En iyi değer';
                      } else if (index == _dbProducts.length - 1) {
                        badge = l10n?.mostCredits ?? 'En çok kredi';
                      }

                      return Column(
                        children: [
                          if (index > 0) SizedBox(height: height * 0.015),
                          _buildCreditPackage(
                            context,
                            dbProduct,
                            storeProduct,
                            badge,
                            color,
                          ),
                        ],
                      );
                    }),
                  ],
                ],
              );
            },
          ),
          // Konfeti efekti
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
            ),
          ),
        ],
      ),
    );
  }

  String _formatProductName(String name) {
    // "Bahamut Max" -> "Max" veya "Bahamut Pro" -> "Pro"
    if (name.toLowerCase().contains('bahamut max')) {
      return 'Max';
    } else if (name.toLowerCase().contains('bahamut pro')) {
      return 'Pro';
    }
    // Diğer durumlarda "Bahamut " önekini kaldır
    return name.replaceAll('Bahamut ', '');
  }

  Widget _buildCreditPackage(
    BuildContext context,
    Product dbProduct,
    ProductDetails? storeProduct,
    String badge,
    Color color,
  ) {
    final l10n = AppLocalizations.of(context);
    final isLoading = _purchasePending && _loadingProductId == dbProduct.storeId;
    final dailyLimit = dbProduct.entitlements['daily_limit'] as int? ?? 0;
    final isPriority = dbProduct.entitlements['priority'] as bool? ?? false;
    final isGiftOnly = dbProduct.giftOnly;
    
    // Fiyat gösterimi
    String priceText = '';
    if (storeProduct != null) {
      priceText = storeProduct.price; // Store'dan gelen dinamik fiyat
    } else {
      // Store'dan fiyat alınamazsa referans fiyatı göster
      priceText = '₺${dbProduct.referencePriceTry.toStringAsFixed(2)}';
    }

    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    
    return Container(
      padding: EdgeInsets.all(width * 0.056),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(width * 0.044),
        border: Border.all(color: color.withOpacity(0.5), width: width * 0.006),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gift Only Uyarısı (Kart Üstü)
          if (isGiftOnly) ...[
            Container(
              padding: EdgeInsets.all(width * 0.033),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.15),
                borderRadius: BorderRadius.circular(width * 0.022),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.orange[300],
                    size: width * 0.056,
                  ),
                  SizedBox(width: width * 0.022),
                  Expanded(
                    child: Text(
                      l10n?.giftNote ?? 'Bu paket sadece hediye içindir. Satın alan kullanamaz.',
                      style: TextStyle(
                        color: Colors.orange[200],
                        fontSize: width * 0.033,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.015),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _formatProductName(dbProduct.name),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: width * 0.056,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (isGiftOnly) ...[
                          SizedBox(width: width * 0.022),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: width * 0.022, vertical: height * 0.005),
                            decoration: BoxDecoration(
                              color: Colors.purple.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(width * 0.022),
                            ),
                            child: Text(
                              l10n?.giftNoteShort ?? 'Sadece hediye',
                              style: TextStyle(
                                color: Colors.purple[300],
                                fontSize: width * 0.028,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                        if (badge.isNotEmpty && !isGiftOnly) ...[
                          SizedBox(width: width * 0.022),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: width * 0.022, vertical: height * 0.005),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(width * 0.022),
                            ),
                            child: Text(
                              badge,
                              style: TextStyle(
                                color: color,
                                fontSize: width * 0.028,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: height * 0.005),
                    Text(
                      priceText,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: width * 0.044,
                      ),
                    ),
                    if (dailyLimit > 0) ...[
                      SizedBox(height: height * 0.005),
                      Text(
                        l10n?.dailyLimitQuestions(dailyLimit) ?? 'Günlük limit: $dailyLimit soru',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: width * 0.033,
                        ),
                      ),
                    ],
                    if (isPriority) ...[
                      SizedBox(height: height * 0.005),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.017, vertical: height * 0.002),
                        decoration: BoxDecoration(
                          color: Colors.amber.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(width * 0.011),
                        ),
                        child: Text(
                          l10n?.priority ?? 'Öncelikli',
                          style: TextStyle(
                            color: Colors.amber,
                            fontSize: width * 0.028,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: width * 0.033),
              SizedBox(
                width: width * 0.278,
                height: height * 0.05,
                child: isLoading
                    ? Center(
                        child: SizedBox(
                          width: width * 0.056,
                          height: width * 0.056,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                      )
                    : ElevatedButton(
                        onPressed: isGiftOnly
                            ? null // Gift only paketler satın alınamaz
                            : () {
                                if (storeProduct != null) {
                                  _buyProduct(storeProduct);
                                } else {
                                  // Store'dan ürün yüklenemedi, referans fiyatıyla satın alma işlemi
                                  final l10n = AppLocalizations.of(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(l10n?.errorProductInfoFailed ?? 'Ürün bilgileri yüklenemedi. Lütfen tekrar deneyin.'),
                                      backgroundColor: Colors.orange,
                                    ),
                                  );
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isGiftOnly ? Colors.grey.withOpacity(0.3) : color,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey.withOpacity(0.3),
                          disabledForegroundColor: Colors.white.withOpacity(0.5),
                        ),
                        child: Text(
                          isGiftOnly 
                              ? (l10n?.giftNoteShort ?? 'Sadece hediye')
                              : (l10n?.buy ?? 'Satın Al'),
                          style: TextStyle(fontSize: width * 0.039),
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Başarılı ödeme dialog'u
class _SuccessDialog extends StatelessWidget {
  final String productName;
  final int dailyLimit;
  final bool isPriority;
  final ConfettiController confettiController;
  final int? creditAmount;

  const _SuccessDialog({
    required this.productName,
    required this.dailyLimit,
    required this.isPriority,
    required this.confettiController,
    this.creditAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF2D2D2D),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 64,
                ),
                const SizedBox(height: 16),
                Builder(
                  builder: (context) {
                    final l10n = AppLocalizations.of(context);
                    return Column(
                      children: [
                        Text(
                          l10n?.congratulations ?? 'Tebrikler!',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n?.productPurchased(productName) ?? '$productName satın alındı!',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (creditAmount != null && creditAmount! > 0) ...[
                          const SizedBox(height: 8),
                          Text(
                            l10n?.creditsAdded(creditAmount!) ?? '+$creditAmount kredi eklendi',
                            style: TextStyle(
                              color: Colors.green.withOpacity(0.9),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        if (dailyLimit > 0) ...[
                          const SizedBox(height: 4),
                          Text(
                            l10n?.dailyLimitQuestions(dailyLimit) ?? 'Günlük limit: $dailyLimit soru',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          ),
                          child: Text(l10n?.ok ?? 'Tamam'),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          // Konfeti efekti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: confettiController,
              blastDirection: 3.14 / 2,
              maxBlastForce: 5,
              minBlastForce: 2,
              emissionFrequency: 0.05,
              numberOfParticles: 50,
              gravity: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}
