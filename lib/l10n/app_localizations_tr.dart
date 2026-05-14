// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Akıllı Çözümler';

  @override
  String get registerAppBarTitle => 'Kayıt Ol';

  @override
  String get registerTitle => 'Hesap Oluştur';

  @override
  String get registerSubtitle => 'Bahamut\'a katıl ve sorularını çöz';

  @override
  String get fullNameLabel => 'Ad Soyad';

  @override
  String get fullNameHint => 'Adınız ve soyadınız';

  @override
  String get emailLabel => 'E-posta Adresi';

  @override
  String get emailHint => 'ornek@domain.com';

  @override
  String get phoneLabel => 'Telefon Numarası';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Şifre';

  @override
  String get passwordHint => 'Şifrenizi girin';

  @override
  String get confirmPasswordLabel => 'Şifre Tekrar';

  @override
  String get confirmPasswordHint => 'Şifrenizi tekrar girin';

  @override
  String get registerButton => 'Kayıt Ol';

  @override
  String get or => 'veya';

  @override
  String get loginTitle => 'Hoş Geldiniz';

  @override
  String get loginSubtitle => 'Bahamut\'a giriş yapın';

  @override
  String get loginAppBarTitle => 'Giriş Yap';

  @override
  String get notRegistered => 'Hesabınız yok mu?';

  @override
  String get registerLink => 'Kayıt Ol';

  @override
  String get alreadyRegistered => 'Zaten kayıtlı mısın?';

  @override
  String get loginWithEmail => 'E-posta ile Giriş Yap';

  @override
  String get loginWithPhone => 'Telefon ile Giriş Yap';

  @override
  String get phoneLoginTitle => 'Telefon ile Giriş';

  @override
  String get phoneLoginSubtitle => 'Telefon numaranıza gönderilen kodu girin';

  @override
  String get sendCode => 'Kod Gönder';

  @override
  String get phoneVerificationTitle => 'Telefon Doğrulama';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return '$phoneNumber numarasına gönderilen doğrulama kodunu girin:';
  }

  @override
  String get newCodeSent => 'Yeni kod gönderildi';

  @override
  String get resendCode => 'Yeni kod gönder';

  @override
  String get sendingCode => 'Gönderiliyor...';

  @override
  String get verify => 'Doğrula';

  @override
  String get otpError => 'Doğrulama kodu hatalı';

  @override
  String get otpExpired => 'Doğrulama kodu süresi dolmuş. Yeni kod gönderin.';

  @override
  String get otpInvalid => 'Geçersiz doğrulama kodu';

  @override
  String get enter6DigitCode => 'Lütfen 6 haneli kodu girin';

  @override
  String get emailLoginTitle => 'E-posta ile Giriş';

  @override
  String get emailOnlyLabel => 'E-posta';

  @override
  String get cancel => 'İptal';

  @override
  String get signIn => 'Giriş Yap';

  @override
  String get searchCountry => 'Ülke ara...';

  @override
  String get snackRegisterStarting => 'Kayıt işlemi başlatılıyor...';

  @override
  String get snackPhone => 'Telefon';

  @override
  String get snackSigningIn => 'Giriş yapılıyor...';

  @override
  String get snackEmail => 'E-posta';

  @override
  String get validationFullNameRequired => 'Ad soyad gereklidir';

  @override
  String get validationEmailRequired => 'E-posta adresi gereklidir';

  @override
  String get validationEmailInvalid => 'Geçerli bir e-posta adresi girin';

  @override
  String get validationPhoneRequired => 'Telefon numarası gereklidir';

  @override
  String get validationPasswordRequired => 'Şifre gereklidir';

  @override
  String get validationPasswordMin => 'Şifre en az 6 karakter olmalıdır';

  @override
  String get validationConfirmPasswordRequired => 'Şifre tekrar gereklidir';

  @override
  String get validationPasswordMismatch => 'Şifreler eşleşmiyor';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get welcomeBack => 'Hoş Geldiniz';

  @override
  String get dailyQuota => 'Günlük Kullanım Hakkı';

  @override
  String get quotaRemaining => 'Kalan';

  @override
  String get quotaUsed => 'Kullanılan';

  @override
  String get proMember => 'Pro Üye';

  @override
  String get freeMember => 'Ücretsiz Üye';

  @override
  String get upgradeToPro => 'Pro\'ya Yükselt';

  @override
  String get askQuestion => 'Soru Sor';

  @override
  String get myQuestions => 'Sorularım';

  @override
  String get reportError => 'Hata Bildir';

  @override
  String get support => 'Destek';

  @override
  String get settings => 'Ayarlar';

  @override
  String get logout => 'Çıkış Yap';

  @override
  String get logoutConfirm => 'Çıkış yapmak istediğinize emin misiniz?';

  @override
  String get yes => 'Evet';

  @override
  String get no => 'Hayır';

  @override
  String get loading => 'Yükleniyor...';

  @override
  String get errorLoadingData => 'Veriler yüklenirken bir hata oluştu';

  @override
  String get errorPhoneCheckFailed =>
      'Telefon numarası kontrol edilirken bir hata oluştu. Lütfen tekrar deneyin.';

  @override
  String get errorPhoneNotRegistered =>
      'Bu telefon numarası kayıtlı değil. Lütfen önce kayıt olun.';

  @override
  String get errorEmailNotRegistered =>
      'Bu e-posta adresi kayıtlı değil. Lütfen önce kayıt olun.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Bu e-posta adresi zaten kayıtlı. Lütfen giriş yapın.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Bu telefon numarası zaten kayıtlı. Lütfen giriş yapın.';

  @override
  String errorCodeNotSent(String error) {
    return 'Kod gönderilemedi: $error';
  }

  @override
  String get errorEmailEmpty => 'Email adresi boş olamaz';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Kayıt tamamlandı ancak bazı bilgiler kaydedilemedi: $error';
  }

  @override
  String get successLogin => 'Giriş başarılı!';

  @override
  String get errorPurchaseUnavailable => 'Satın alma şu anda kullanılamıyor';

  @override
  String errorGeneric(String error) {
    return 'Hata: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Çıkış yapılırken bir hata oluştu: $error';
  }

  @override
  String get upgradeToProMarket => 'Pro üyelik için Market sayfasına gidin';

  @override
  String get profileEditComingSoon => 'Profil düzenleme yakında eklenecek';

  @override
  String get notificationSettingsComingSoon =>
      'Bildirim ayarları yakında eklenecek';

  @override
  String get securitySettingsComingSoon =>
      'Güvenlik ayarları yakında eklenecek';

  @override
  String get restorePurchases => 'Satın Almaları Geri Yükle';

  @override
  String get sendCreditToFriend =>
      'Arkadaşa kredi gönderme özelliği yakında eklenecek';

  @override
  String get sendCredit => 'Kredi Gönder';

  @override
  String get buy => 'Satın Al';

  @override
  String get ok => 'Tamam';

  @override
  String get congratulations => 'Tebrikler!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Kredi Hesabına Tanımlandı';
  }

  @override
  String get retry => 'Tekrar Dene';

  @override
  String get detailedStatsComingSoon =>
      'Detaylı kullanım istatistikleri yakında eklenecek';

  @override
  String get proMembershipComingSoon => 'Pro üyelik yakında eklenecek';

  @override
  String get retentionDetailsComingSoon =>
      'Retention detayları yakında eklenecek';

  @override
  String get productivityDetailsComingSoon =>
      'Productivity detayları yakında eklenecek';

  @override
  String opening(String title) {
    return '$title açılıyor...';
  }

  @override
  String get remainingCredits => 'Kalan Kredi';

  @override
  String get scanQuestionNow => 'Hemen bir soru tara';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Günlük 2 Soru Hedefi: $used/$total';
  }

  @override
  String get todayUsage => 'Bugünkü Kullanım';

  @override
  String get retention => 'Retention';

  @override
  String get productivity => 'Productivity';

  @override
  String get dailyGoal => 'Günlük Hedef';

  @override
  String get clubs => 'Kulüpler';

  @override
  String get market => 'Market';

  @override
  String get profile => 'Profil';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get bahamutWorld => 'Bahamut Dünyası';

  @override
  String get todayWhichLesson => 'Bugün hangi dersi hallediyoruz?';

  @override
  String get chatGreetingSubtitlePart1 => 'Soru fotoğrafını gönder';

  @override
  String get chatGreetingSubtitlePart2 => 'hemen çözelim.';

  @override
  String get errorFileNotFound => 'Seçilen dosya bulunamadı';

  @override
  String get bahamutMember => 'Bahamut Üyesi';

  @override
  String get proMembershipActive => 'Pro Üyelik Aktif';

  @override
  String get freeMembership => 'Ücretsiz Üyelik';

  @override
  String get upgrade => 'Yükselt';

  @override
  String get account => 'Hesap';

  @override
  String get myPurchases => 'Satın Almalarım';

  @override
  String get accountSettings => 'Hesap Ayarları';

  @override
  String get editProfileInfo => 'Profil Bilgilerini Düzenle';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get security => 'Güvenlik';

  @override
  String get restorePurchasesDescription =>
      'Uygulamayı silip yeniden yüklediyseniz, satın almalarınızı geri yüklemek için bu butona basın.';

  @override
  String get noPurchasesYet => 'Henüz satın almanız yok';

  @override
  String get creditPackages => 'Kredi Paketleri';

  @override
  String get sendCreditToFriendTitle => 'Arkadaşa Kredi Gönder';

  @override
  String get sendCreditToFriendDescription => 'Arkadaşınıza kredi gönderin';

  @override
  String get sendCreditToFriendSubtitle => 'Sevdiklerinize kredi hediye edin';

  @override
  String get purchasesRestored => 'Satın almalar geri yüklendi';

  @override
  String get solveQuestion => 'Soru Çöz';

  @override
  String get chatGreeting => 'Merhaba! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Sorunuzun fotoğrafını gönderin,\nsize çözümü anlatayım';

  @override
  String get receivingQuestion => 'Sorunuz alınıyor...';

  @override
  String get solvingQuestion => 'Sorunuz çözülüyor...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Fotoğraf seçilirken hata oluştu: $error';
  }

  @override
  String get photoInputPlaceholder => 'Soru veya fotoğraf...';

  @override
  String get selectFromGallery => 'Galeriden seç';

  @override
  String get takePhoto => 'Kamera ile çek';

  @override
  String get errorConnectionFailed =>
      'Bağlantı hatası. İnternet bağlantınızı kontrol edin.';

  @override
  String get errorTimeout => 'Zaman aşımı. Lütfen tekrar deneyin.';

  @override
  String get errorFunctionNotFound =>
      'Fonksiyon bulunamadı. Lütfen daha sonra tekrar deneyin.';

  @override
  String get errorSolvingQuestion => 'Soru çözülürken hata oluştu';

  @override
  String get photoSelected => 'Fotoğraf seçildi';

  @override
  String get pressSendToSend => 'Göndermek için ok butonuna basın';

  @override
  String get cropPhoto => 'Fotoğrafı Kırp';

  @override
  String get errorReportSuccess => 'Hata raporu gönderildi. Teşekkürler!';

  @override
  String get errorReportFailed => 'Hata raporu gönderilemedi';

  @override
  String get aiWarningMessage =>
      'Bahamut bazen hata yapabilir, cevapları kontrol edin.';

  @override
  String get giftNote =>
      'Bu paket sadece hediye içindir. Satın alan kullanamaz.';

  @override
  String get giftNoteShort => 'Sadece hediye';

  @override
  String get language => 'Dil';

  @override
  String get theme => 'Tema';

  @override
  String get accountInfo => 'Hesap bilgileri';

  @override
  String get accountInfoSubtitle => 'Telefon ve e-posta adresinizi doğrulayın';

  @override
  String get privacy => 'Gizlilik';

  @override
  String get termsOfService => 'Kullanım Koşulları';

  @override
  String get faq => 'Sıkça Sorulan Sorular';

  @override
  String get changeName => 'İsmini Değiştir';

  @override
  String get newName => 'Yeni isim';

  @override
  String get save => 'Kaydet';

  @override
  String get selectLanguage => 'Dil Seç';

  @override
  String get accountInformation => 'Hesap Bilgileri';

  @override
  String get email => 'E-posta';

  @override
  String get phone => 'Telefon';

  @override
  String get notSpecified => 'Belirtilmemiş';

  @override
  String get verifyEmail => 'E-postayı Doğrula';

  @override
  String get close => 'Kapat';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get privacyPolicyText =>
      'Bahamut gizliliğinize önem verir. Gönderdiğiniz görseller sadece soru çözümü için işlenir ve üçüncü taraflarla paylaşılmaz. Tüm verileriniz güvenli bir şekilde saklanır.';

  @override
  String get privacyPolicyComingSoon =>
      'Detaylı gizlilik politikası yakında eklenecektir.';

  @override
  String get termsOfServiceText =>
      'Bahamut\'u kullanarak bu koşulları kabul etmiş olursunuz. Uygulama eğitim amaçlıdır ve akademik çalışmalarınızda yardımcı olmak için tasarlanmıştır.';

  @override
  String get termsOfServiceComingSoon =>
      'Detaylı kullanım koşulları yakında eklenecektir.';

  @override
  String get themeSettingsComingSoon => 'Tema ayarları yakında eklenecek';

  @override
  String get emailVerificationComingSoon =>
      'E-posta doğrulama özelliği yakında eklenecek';

  @override
  String get welcomeGreeting => 'HOŞ GELDİN,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Tümünü Gör';

  @override
  String get gift => 'Hediye Et';

  @override
  String get giftNow => 'Hemen Hediye Et';

  @override
  String get giftDescription => 'Eğitimi paylaş, başarısını kutla!';

  @override
  String get giftSubtitle =>
      'Arkadaşlarının takıldığı soruları çözebilmesi için hemen hediye gönderebilirsin.';

  @override
  String get recentActivities => 'Son Aktivitelerin';

  @override
  String get noActivitiesYet => 'Henüz aktivite yok';

  @override
  String get dailyProgress => 'Günlük Gelişim';

  @override
  String get today => 'Bugün';

  @override
  String get goal => 'Hedef';

  @override
  String get solved => 'Çözülen';

  @override
  String get remaining => 'Kalan';

  @override
  String get questions => 'Soru';

  @override
  String get personal => 'Kişisel:';

  @override
  String get giftLabel => 'Hediye:';

  @override
  String totalQuestions(int count) {
    return 'Toplam: $count soru';
  }

  @override
  String get openCameraAndScan => 'Kameranızı açın ve sorunuzu tarayın';

  @override
  String get giftDialogTitle => 'Hediye Et';

  @override
  String get giftDialogDescription =>
      'Arkadaşının telefon numarası veya ID\'sini gir ve hediye paketi seç';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Paket Seç';

  @override
  String get enterPhoneOrId => 'Telefon numarası veya ID girin';

  @override
  String get userNotFound => 'Bu telefon numarası/ID kayıtlı değil';

  @override
  String get confirm => 'Onay';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Telefon numarası/ID\'si \"$identifier\" olan \"$name\" kişisine \"$product\" hediye etmek istediğine emin misin?';
  }

  @override
  String get yesGift => 'Evet, Hediye Et';

  @override
  String get user => 'Kullanıcı';

  @override
  String get level => 'Level';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Bugün $used soru sordunuz. Hedefinize ulaşmak için $remaining soru daha sorabilirsiniz.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Bugün $used soru sordunuz. Günlük hedefinize ulaştınız! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Pro üyeliğiniz sayesinde sınırsız soru sorabilirsiniz';

  @override
  String get quotaFullPro =>
      'Kota doldu. Pro üyelik ile sınırsız soru sorabilirsiniz.';

  @override
  String get noGiftPackagesAvailable => 'Henüz hediye paketi bulunmuyor';

  @override
  String get userNotFoundByPhone =>
      'Bu telefon numarasına kayıtlı kullanıcı bulunamadı';

  @override
  String get userNotFoundById => 'Bu ID\'ye kayıtlı kullanıcı bulunamadı';

  @override
  String get noProductsAvailable => 'Şu anda ürün bulunmamaktadır';

  @override
  String get mostPopular => 'En popüler';

  @override
  String get bestValue => 'En iyi değer';

  @override
  String get mostCredits => 'En çok kredi';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Günlük limit: $limit soru';
  }

  @override
  String get priority => 'Öncelikli';

  @override
  String get errorProductInfoFailed =>
      'Ürün bilgileri yüklenemedi. Lütfen tekrar deneyin.';

  @override
  String productPurchased(String productName) {
    return '$productName satın alındı!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount kredi eklendi';
  }

  @override
  String get friendPhoneNumber => 'Arkadaşının Telefon Numarası';

  @override
  String get friendId => 'Arkadaşının ID\'si';

  @override
  String get userIdHint => 'Kullanıcı ID\'si';

  @override
  String get phoneNumberRequired => 'Lütfen telefon numarası girin';

  @override
  String get idRequired => 'Lütfen ID girin';

  @override
  String get credits => 'kredi';

  @override
  String get photoQualityWarning =>
      'Göndermeden önce fotoğrafın net ve yazının okunabilir olduğundan emin olun.';

  @override
  String get deleteAccount => 'Hesabımı Sil';

  @override
  String get deleteAccountTitle =>
      'Umarım hesabını silmek için burada değilsindir 😔';

  @override
  String get deleteAccountMessage =>
      'Eğer bir sorun varsa uygulama içinden destek talebi gönderebilir veya huseyinnkc@gmail.com adresine e-posta atabilirsin.';

  @override
  String get deleteAccountConfirm => 'Hesabını silmek istediğine emin misin?';

  @override
  String get deleteAccountCancel => 'Vazgeç';

  @override
  String get deleteAccountConfirmButton => 'Evet, hesabımı sil';

  @override
  String get deleteAccountSuccess =>
      'Hesabın silindi. Seni tekrar görmek isteriz.';

  @override
  String get deleteAccountError => 'Hesap silinirken bir hata oluştu';

  @override
  String get deleteAccountNoSession =>
      'Kullanıcı oturumu bulunamadı. Lütfen tekrar giriş yapın.';

  @override
  String get copiedToClipboard => 'Panoya kopyalandı';

  @override
  String get referralId => 'Referans ID';

  @override
  String get referralIdHint => 'Arkadaşınızın ID\'sini girin';

  @override
  String get referralIdInfo =>
      'Referans ID girerseniz, arkadaşınız 2 kredi kazanır!';

  @override
  String get welcomeTitle => 'Hoş Geldin!';

  @override
  String get welcomeMessage => 'Bahamut ailesine katıldığın için teşekkürler!';

  @override
  String get deleteAccountCountdown => 'Bekle';

  @override
  String get termsAcceptancePrefix =>
      'Gizlilik Politikası ve Kullanım Koşullarını okudum ve kabul ediyorum.';

  @override
  String get and => 've';

  @override
  String get privacyPolicyAndTerms =>
      'Gizlilik Politikası ve Kullanım Koşulları';

  @override
  String get signInWithGoogle => 'Google ile Giriş Yap';

  @override
  String get signUpWithGoogle => 'Google ile Kayıt Ol';

  @override
  String get termsAcceptanceForRegister =>
      'Gizlilik politikası ve kullanım koşullarını okudum, kabul ediyorum.';

  @override
  String get optional => 'İsteğe Bağlı';

  @override
  String get accountNotFound => 'Hesabınız bulunamadı. Lütfen önce kayıt olun.';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeUpdated => 'Tema güncellendi';

  @override
  String get deleteAccountWarning => 'Bu işlem geri alınamaz';

  @override
  String get noCreditsTitle => 'Soru Sorma Hakkın Kalmadı';

  @override
  String get noCreditsMessage =>
      'Soru sorma hakkın kalmadı, istersen marketten avantajlı paketlerimize bakabilirsin.';

  @override
  String get goToMarket => 'Markete Git';
}
