import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../screens/dashboard_screen.dart';
import '../screens/clubs_screen.dart';
import '../screens/market_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/ask_question_screen.dart';
import '../utils/dark_route.dart';
import '../l10n/app_localizations.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final safeBottom = MediaQuery.of(context).padding.bottom;

    return SizedBox(
      height: 98 + safeBottom,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none, // Butonun kesilmemesi için
        children: [
          // --- Dark rounded container ---
          Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 12 + safeBottom),
            child: Container(
              height: 78,
              decoration: BoxDecoration(
                color: const Color(0xFF101114),
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: const Color(0xFF22252B), width: 1),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 24,
                    spreadRadius: 2,
                    offset: Offset(0, 10),
                    color: Color(0x66000000),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _NavItem(
                    label: l10n?.home ?? "Ana Sayfa",
                    icon: Icons.home_rounded,
                    selected: currentIndex == 0,
                    onPressed: () => _handleNavTap(context, 0),
                  ),
                  _NavItem(
                    label: l10n?.clubs ?? "Kulüpler",
                    icon: Icons.groups_rounded,
                    selected: currentIndex == 1,
                    onPressed: () => _handleNavTap(context, 1),
                  ),

                  // Middle gap for FAB
                  const SizedBox(width: 78),

                  _NavItem(
                    label: l10n?.market ?? "Market",
                    icon: Icons.storefront_rounded,
                    selected: currentIndex == 2,
                    onPressed: () => _handleNavTap(context, 2),
                  ),
                  _NavItem(
                    label: l10n?.profile ?? "Profil",
                    icon: Icons.person_rounded,
                    selected: currentIndex == 3,
                    onPressed: () => _handleNavTap(context, 3),
                  ),
                ],
              ),
            ),
          ),

          // --- Center FAB (Soru Çöz) ---
          Positioned(
            bottom: 40 + safeBottom,
            child: _CenterAction(
              selected: currentIndex == 4,
              onPressed: () => _handleNavTap(context, 4),
            ),
          ),

          // Label under the center button
          Positioned(
            bottom: 18 + safeBottom,
            child: Text(
              l10n?.solveQuestion ?? "Soru Çöz",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: (currentIndex == 4)
                    ? const Color(0xFFbf0000)
                    : const Color(0xFF9AA3B2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleNavTap(BuildContext context, int index) async {
    if (onTap != null) {
      onTap!(index);
    } else {
      // Default navigasyon
      Widget? targetScreen;
      switch (index) {
        case 0:
          targetScreen = const DashboardScreen();
          break;
        case 1:
          targetScreen = const ClubsScreen();
          break;
        case 2:
          targetScreen = const MarketScreen();
          break;
        case 3:
          targetScreen = const ProfileScreen();
          break;
        case 4:
          // Soru Çöz butonu için kontrol
          final canAsk = await _checkCanAskQuestion(context);
          if (!canAsk) {
            return; // Uyarı gösterildi, navigasyon yapma
          }
          targetScreen = const AskQuestionScreen();
          break;
      }

      if (targetScreen != null) {
        Navigator.push(
          context,
          DarkPageRoute(builder: (context) => targetScreen!),
        );
      }
    }
  }

  Future<bool> _checkCanAskQuestion(BuildContext context) async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;
      
      if (currentUser == null) {
        return false;
      }

      // Kullanım bilgilerini yükle
      final usageResponse = await supabase
          .from('user_usage')
          .select('*')
          .eq('user_id', currentUser.id)
          .maybeSingle();

      if (usageResponse == null) {
        _showNoCreditsDialog(context);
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
      // Abonelik yoksa, daily_limit değerini kullan (null ise 0 kabul et)
      final effectiveDailyLimit = dailyLimitFromUsage ?? 0;

      // Günlük limit kontrolü: sadece effectiveDailyLimit > 0 ise soru sorabilir
      // questionsCount kontrolü yapılmıyor, sadece limit 0'dan büyükse izin ver
      final hasDailyLimit = effectiveDailyLimit > 0;

      // Kredi varsa veya günlük limiti varsa soru sorabilir
      if (totalCredits > 0 || hasDailyLimit) {
        return true;
      }

      _showNoCreditsDialog(context);
      return false;
    } catch (e) {
      debugPrint('[BottomNav] Error checking credits: $e');
      // Hata durumunda izin ver (kullanıcı deneyimini bozmamak için)
      return true;
    }
  }

  void _showNoCreditsDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n?.noCreditsTitle ?? 'Kredi Yok'),
        content: Text(l10n?.noCreditsMessage ?? 'Soru çözmek için krediniz bulunmamaktadır. Lütfen marketten kredi satın alın.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n?.cancel ?? 'İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Market sayfasına git
              Navigator.push(
                context,
                DarkPageRoute(builder: (context) => const MarketScreen()),
              );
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
}

class _CenterAction extends StatelessWidget {
  final bool selected;
  final VoidCallback onPressed;

  const _CenterAction({required this.selected, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFbf0000); // Kırmızı renk

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 74,
        height: 74,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              blurRadius: 34,
              spreadRadius: 2,
              offset: const Offset(0, 10),
              color: red.withOpacity(0.35),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer ring
            Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF0B0C0F),
                border: Border.all(color: const Color(0xFF1F232A), width: 2),
              ),
            ),
            // Red circle with camera icon
            Container(
              width: 54,
              height: 54,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: red,
              ),
              child: const Icon(Icons.camera_alt, color: Colors.white, size: 28),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onPressed;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFbf0000); // Kırmızı renk
    const gray = Color(0xFF9AA3B2);

    return Expanded(
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(18),
        child: SizedBox(
          height: 78,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 26, color: selected ? red : gray),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? red : gray,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
