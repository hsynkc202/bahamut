import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'dart:async';
import 'package:confetti/confetti.dart';

// Market içeriği widget'ı - AppBar olmadan
class MarketContentWidget extends StatefulWidget {
  const MarketContentWidget({super.key});

  @override
  State<_MarketContentWidget> createState() => __MarketContentWidgetState();
}

class _MarketContentWidgetState extends State<MarketContentWidget> {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  bool _isAvailable = false;
  List<ProductDetails> _products = [];
  bool _purchasePending = false;
  String? _loadingProductId;
  final ConfettiController _confettiController = ConfettiController(duration: const Duration(seconds: 3));

  static const List<String> _productIds = [
    'credit_100',
    'credit_250',
    'credit_500',
  ];

  @override
  void initState() {
    super.initState();
    _initializePurchase();
  }

  Future<void> _initializePurchase() async {
    _isAvailable = await _inAppPurchase.isAvailable();
    if (!_isAvailable) {
      setState(() {});
      return;
    }

    _subscription = _inAppPurchase.purchaseStream.listen(
      _onPurchaseUpdate,
      onDone: () => _subscription.cancel(),
      onError: (error) => _handleError(error),
    );

    await _loadProducts();
  }

  Future<void> _loadProducts() async {
    if (!_isAvailable) return;

    final ProductDetailsResponse response = await _inAppPurchase.queryProductDetails(_productIds.toSet());
    
    if (response.error != null) {
      _handleError(response.error!);
      return;
    }

    if (response.productDetails.isEmpty) {
      return;
    }

    setState(() {
      _products = response.productDetails;
    });
  }

  void _onPurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) {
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
          _handleSuccessfulPurchase(purchaseDetails);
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

  void _handleSuccessfulPurchase(PurchaseDetails purchaseDetails) {
    int credits = 0;
    if (purchaseDetails.productID == 'credit_100') {
      credits = 100;
    } else if (purchaseDetails.productID == 'credit_250') {
      credits = 250;
    } else if (purchaseDetails.productID == 'credit_500') {
      credits = 500;
    }

    _confettiController.play();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _SuccessDialog(
        credits: credits,
        confettiController: _confettiController,
      ),
    );
  }

  void _handleError(IAPError error) {
    setState(() {
      _purchasePending = false;
      _loadingProductId = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Hata: ${error.message}'),
        backgroundColor: Colors.red,
      ),
    );
  }

  Future<void> _buyProduct(ProductDetails productDetails) async {
    if (!_isAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Satın alma şu anda kullanılamıyor'),
          backgroundColor: Colors.red,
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
    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Kredi Paketleri',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (_products.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                  ),
                ),
              )
            else ...[
              _buildCreditPackage(
                context,
                _products.firstWhere(
                  (p) => p.id == 'credit_100',
                  orElse: () => _products.first,
                ),
                'En popüler',
                Colors.red,
              ),
              const SizedBox(height: 12),
              if (_products.length > 1)
                _buildCreditPackage(
                  context,
                  _products.firstWhere(
                    (p) => p.id == 'credit_250',
                    orElse: () => _products[1],
                  ),
                  'En iyi değer',
                  Colors.blue,
                ),
              if (_products.length > 1) const SizedBox(height: 12),
              if (_products.length > 2)
                _buildCreditPackage(
                  context,
                  _products.firstWhere(
                    (p) => p.id == 'credit_500',
                    orElse: () => _products[2],
                  ),
                  'En çok kredi',
                  Colors.green,
                ),
            ],
            const SizedBox(height: 32),
            const Text(
              'Arkadaşa Kredi Gönder',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2D2D2D),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF3A3A3A)),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.card_giftcard,
                    color: Colors.red,
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Arkadaşınıza kredi gönderin',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sevdiklerinize kredi hediye edin',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Arkadaşa kredi gönderme özelliği yakında eklenecek'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    ),
                    child: const Text('Kredi Gönder'),
                  ),
                ],
              ),
            ),
          ],
        ),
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
    );
  }

  Widget _buildCreditPackage(
    BuildContext context,
    ProductDetails product,
    String badge,
    Color color,
  ) {
    final isLoading = _purchasePending && _loadingProductId == product.id;
    final credits = product.id == 'credit_100'
        ? '100 Kredi'
        : product.id == 'credit_250'
            ? '250 Kredi'
            : '500 Kredi';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.5), width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    credits,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      badge,
                      style: TextStyle(
                        color: color,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                product.price,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(
            width: 100,
            height: 40,
            child: isLoading
                ? const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                  )
                : ElevatedButton(
                    onPressed: isLoading ? null : () => _buyProduct(product),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Satın Al'),
                  ),
          ),
        ],
      ),
    );
  }
}

// Başarılı ödeme dialog'u
class _SuccessDialog extends StatelessWidget {
  final int credits;
  final ConfettiController confettiController;

  const _SuccessDialog({
    required this.credits,
    required this.confettiController,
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
                const Text(
                  'Tebrikler!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$credits Kredi Hesabına Tanımlandı',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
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
                  child: const Text('Tamam'),
                ),
              ],
            ),
          ),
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

