// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Solusi cerdas';

  @override
  String get registerAppBarTitle => 'Daftar';

  @override
  String get registerTitle => 'Buat akun';

  @override
  String get registerSubtitle =>
      'Bergabunglah dengan Bahamut dan selesaikan pertanyaanmu';

  @override
  String get fullNameLabel => 'Nama lengkap';

  @override
  String get fullNameHint => 'Nama dan nama belakang';

  @override
  String get emailLabel => 'Alamat email';

  @override
  String get emailHint => 'contoh@domain.com';

  @override
  String get phoneLabel => 'Nomor telepon';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Kata sandi';

  @override
  String get passwordHint => 'Masukkan kata sandi';

  @override
  String get confirmPasswordLabel => 'Konfirmasi kata sandi';

  @override
  String get confirmPasswordHint => 'Masukkan ulang kata sandi';

  @override
  String get registerButton => 'Daftar';

  @override
  String get or => 'atau';

  @override
  String get loginTitle => 'Selamat Datang';

  @override
  String get loginSubtitle => 'Masuk ke Bahamut';

  @override
  String get loginAppBarTitle => 'Masuk';

  @override
  String get notRegistered => 'Tidak punya akun?';

  @override
  String get registerLink => 'Daftar';

  @override
  String get alreadyRegistered => 'Sudah terdaftar?';

  @override
  String get loginWithEmail => 'Masuk dengan email';

  @override
  String get loginWithPhone => 'Masuk dengan telepon';

  @override
  String get phoneLoginTitle => 'Masuk dengan telepon';

  @override
  String get phoneLoginSubtitle => 'Masukkan kode yang dikirim ke telepon Anda';

  @override
  String get sendCode => 'Kirim kode';

  @override
  String get phoneVerificationTitle => 'Verifikasi Telepon';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Masukkan kode verifikasi yang dikirim ke $phoneNumber:';
  }

  @override
  String get newCodeSent => 'Kode baru dikirim';

  @override
  String get resendCode => 'Kirim ulang kode';

  @override
  String get sendingCode => 'Mengirim...';

  @override
  String get verify => 'Verifikasi';

  @override
  String get otpError => 'Kode verifikasi salah';

  @override
  String get otpExpired =>
      'Kode verifikasi kedaluwarsa. Silakan minta kode baru.';

  @override
  String get otpInvalid => 'Kode verifikasi tidak valid';

  @override
  String get enter6DigitCode => 'Silakan masukkan kode 6 digit';

  @override
  String get emailLoginTitle => 'Masuk dengan email';

  @override
  String get emailOnlyLabel => 'Email';

  @override
  String get cancel => 'Batal';

  @override
  String get signIn => 'Masuk';

  @override
  String get searchCountry => 'Cari negara...';

  @override
  String get snackRegisterStarting => 'Memulai pendaftaran...';

  @override
  String get snackPhone => 'Telepon';

  @override
  String get snackSigningIn => 'Sedang masuk...';

  @override
  String get snackEmail => 'Email';

  @override
  String get validationFullNameRequired => 'Nama lengkap wajib diisi';

  @override
  String get validationEmailRequired => 'Email wajib diisi';

  @override
  String get validationEmailInvalid => 'Masukkan email yang valid';

  @override
  String get validationPhoneRequired => 'Nomor telepon wajib diisi';

  @override
  String get validationPasswordRequired => 'Kata sandi wajib diisi';

  @override
  String get validationPasswordMin => 'Kata sandi minimal 6 karakter';

  @override
  String get validationConfirmPasswordRequired =>
      'Konfirmasi kata sandi wajib diisi';

  @override
  String get validationPasswordMismatch => 'Kata sandi tidak cocok';

  @override
  String get dashboardTitle => 'Dasbor';

  @override
  String get welcomeBack => 'Selamat datang kembali';

  @override
  String get dailyQuota => 'Kuota penggunaan harian';

  @override
  String get quotaRemaining => 'Tersisa';

  @override
  String get quotaUsed => 'Digunakan';

  @override
  String get proMember => 'Anggota Pro';

  @override
  String get freeMember => 'Anggota Gratis';

  @override
  String get upgradeToPro => 'Tingkatkan ke Pro';

  @override
  String get askQuestion => 'Ajukan pertanyaan';

  @override
  String get myQuestions => 'Pertanyaan saya';

  @override
  String get reportError => 'Laporkan kesalahan';

  @override
  String get support => 'Dukungan';

  @override
  String get settings => 'Pengaturan';

  @override
  String get logout => 'Keluar';

  @override
  String get logoutConfirm => 'Apakah Anda yakin ingin keluar?';

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Tidak';

  @override
  String get loading => 'Memuat...';

  @override
  String get errorLoadingData => 'Terjadi kesalahan saat memuat data';

  @override
  String get errorPhoneCheckFailed =>
      'Terjadi kesalahan saat memeriksa nomor telepon. Silakan coba lagi.';

  @override
  String get errorPhoneNotRegistered =>
      'Nomor telepon ini tidak terdaftar. Silakan daftar terlebih dahulu.';

  @override
  String get errorEmailNotRegistered =>
      'Alamat email ini tidak terdaftar. Silakan daftar terlebih dahulu.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Alamat email ini sudah terdaftar. Silakan masuk.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Nomor telepon ini sudah terdaftar. Silakan masuk.';

  @override
  String errorCodeNotSent(String error) {
    return 'Kode tidak dapat dikirim: $error';
  }

  @override
  String get errorEmailEmpty => 'Alamat email tidak boleh kosong';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Pendaftaran selesai tetapi beberapa informasi tidak dapat disimpan: $error';
  }

  @override
  String get successLogin => 'Login berhasil!';

  @override
  String get errorPurchaseUnavailable => 'Pembelian saat ini tidak tersedia';

  @override
  String errorGeneric(String error) {
    return 'Kesalahan: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Terjadi kesalahan saat keluar: $error';
  }

  @override
  String get upgradeToProMarket => 'Buka halaman Pasar untuk keanggotaan Pro';

  @override
  String get profileEditComingSoon => 'Pengeditan profil segera hadir';

  @override
  String get notificationSettingsComingSoon =>
      'Pengaturan notifikasi segera hadir';

  @override
  String get securitySettingsComingSoon => 'Pengaturan keamanan segera hadir';

  @override
  String get restorePurchases => 'Pulihkan pembelian';

  @override
  String get sendCreditToFriend => 'Fitur kirim kredit ke teman segera hadir';

  @override
  String get sendCredit => 'Kirim kredit';

  @override
  String get buy => 'Beli';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'Selamat!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Kredit ditambahkan ke akun Anda';
  }

  @override
  String get retry => 'Coba lagi';

  @override
  String get detailedStatsComingSoon =>
      'Statistik penggunaan detail segera hadir';

  @override
  String get proMembershipComingSoon => 'Keanggotaan Pro segera hadir';

  @override
  String get retentionDetailsComingSoon => 'Detail retensi segera hadir';

  @override
  String get productivityDetailsComingSoon =>
      'Detail produktivitas segera hadir';

  @override
  String opening(String title) {
    return 'Membuka $title...';
  }

  @override
  String get remainingCredits => 'Kredit tersisa';

  @override
  String get scanQuestionNow => 'Pindai pertanyaan sekarang';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Target 2 pertanyaan harian: $used/$total';
  }

  @override
  String get todayUsage => 'Penggunaan hari ini';

  @override
  String get retention => 'Retensi';

  @override
  String get productivity => 'Produktivitas';

  @override
  String get dailyGoal => 'Target harian';

  @override
  String get clubs => 'Klub';

  @override
  String get market => 'Pasar';

  @override
  String get profile => 'Profil';

  @override
  String get home => 'Beranda';

  @override
  String get bahamutWorld => 'Dunia Bahamut';

  @override
  String get todayWhichLesson => 'Pelajaran apa yang kita selesaikan hari ini?';

  @override
  String get chatGreetingSubtitlePart1 => 'Kirim foto pertanyaan Anda';

  @override
  String get chatGreetingSubtitlePart2 => 'mari kita selesaikan sekarang.';

  @override
  String get errorFileNotFound => 'File yang dipilih tidak ditemukan';

  @override
  String get bahamutMember => 'Anggota Bahamut';

  @override
  String get proMembershipActive => 'Keanggotaan Pro aktif';

  @override
  String get freeMembership => 'Keanggotaan gratis';

  @override
  String get upgrade => 'Tingkatkan';

  @override
  String get account => 'Akun';

  @override
  String get myPurchases => 'Pembelian saya';

  @override
  String get accountSettings => 'Pengaturan akun';

  @override
  String get editProfileInfo => 'Edit informasi profil';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get security => 'Keamanan';

  @override
  String get restorePurchasesDescription =>
      'Jika Anda telah menghapus dan menginstal ulang aplikasi, tekan tombol ini untuk memulihkan pembelian Anda.';

  @override
  String get noPurchasesYet => 'Belum ada pembelian';

  @override
  String get creditPackages => 'Paket kredit';

  @override
  String get sendCreditToFriendTitle => 'Kirim kredit ke teman';

  @override
  String get sendCreditToFriendDescription => 'Kirim kredit ke teman Anda';

  @override
  String get sendCreditToFriendSubtitle =>
      'Berikan kredit kepada orang terkasih';

  @override
  String get purchasesRestored => 'Pembelian dipulihkan';

  @override
  String get solveQuestion => 'Selesaikan pertanyaan';

  @override
  String get chatGreeting => 'Halo! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Kirim foto pertanyaan Anda,\nsaya akan menjelaskan solusinya';

  @override
  String get receivingQuestion => 'Menerima pertanyaan Anda...';

  @override
  String get solvingQuestion => 'Menyelesaikan pertanyaan Anda...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Kesalahan saat memilih foto: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Gunakan tombol di atas untuk mengirim foto';

  @override
  String get selectFromGallery => 'Pilih dari galeri';

  @override
  String get takePhoto => 'Ambil foto';

  @override
  String get errorConnectionFailed =>
      'Kesalahan koneksi. Silakan periksa koneksi internet Anda.';

  @override
  String get errorTimeout => 'Waktu habis. Silakan coba lagi.';

  @override
  String get errorFunctionNotFound =>
      'Fungsi tidak ditemukan. Silakan coba lagi nanti.';

  @override
  String get errorSolvingQuestion =>
      'Terjadi kesalahan saat menyelesaikan pertanyaan';

  @override
  String get photoSelected => 'Foto dipilih';

  @override
  String get pressSendToSend => 'Tekan tombol kirim untuk mengirim';

  @override
  String get cropPhoto => 'Potong foto';

  @override
  String get errorReportSuccess => 'Laporan kesalahan terkirim. Terima kasih!';

  @override
  String get errorReportFailed => 'Gagal mengirim laporan kesalahan';

  @override
  String get aiWarningMessage =>
      'Bahamut mungkin membuat kesalahan, harap periksa jawabannya.';

  @override
  String get giftNote =>
      'Paket ini hanya untuk hadiah. Pembeli tidak dapat menggunakannya.';

  @override
  String get giftNoteShort => 'Hanya hadiah';

  @override
  String get language => 'Bahasa';

  @override
  String get theme => 'Tema';

  @override
  String get accountInfo => 'Informasi Akun';

  @override
  String get accountInfoSubtitle =>
      'Verifikasi nomor telepon dan alamat email Anda';

  @override
  String get privacy => 'Privasi';

  @override
  String get termsOfService => 'Syarat Layanan';

  @override
  String get faq => 'Pertanyaan yang Sering Diajukan';

  @override
  String get changeName => 'Ubah Nama';

  @override
  String get newName => 'Nama baru';

  @override
  String get save => 'Simpan';

  @override
  String get selectLanguage => 'Pilih Bahasa';

  @override
  String get accountInformation => 'Informasi Akun';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Telepon';

  @override
  String get notSpecified => 'Tidak ditentukan';

  @override
  String get verifyEmail => 'Verifikasi Email';

  @override
  String get close => 'Tutup';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get privacyPolicyText =>
      'Bahamut menghargai privasi Anda. Gambar yang Anda kirim hanya diproses untuk menyelesaikan pertanyaan dan tidak pernah dibagikan dengan pihak ketiga. Semua data Anda disimpan dengan aman.';

  @override
  String get privacyPolicyComingSoon =>
      'Kebijakan privasi terperinci akan segera ditambahkan.';

  @override
  String get termsOfServiceText =>
      'Dengan menggunakan Bahamut, Anda menyetujui syarat-syarat ini. Aplikasi ini untuk tujuan pendidikan dan dirancang untuk membantu pekerjaan akademis Anda.';

  @override
  String get termsOfServiceComingSoon =>
      'Syarat layanan terperinci akan segera ditambahkan.';

  @override
  String get themeSettingsComingSoon =>
      'Pengaturan tema akan segera ditambahkan';

  @override
  String get emailVerificationComingSoon =>
      'Fitur verifikasi email akan segera ditambahkan';

  @override
  String get welcomeGreeting => 'SELAMAT DATANG,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Lihat semua';

  @override
  String get gift => 'Hadiah';

  @override
  String get giftNow => 'Berikan hadiah sekarang';

  @override
  String get giftDescription => 'Bagikan pendidikan, rayakan kesuksesan!';

  @override
  String get giftSubtitle =>
      'Kirim hadiah segera agar teman Anda dapat menyelesaikan pertanyaan yang mereka hadapi.';

  @override
  String get recentActivities => 'Aktivitas terbaru';

  @override
  String get noActivitiesYet => 'Belum ada aktivitas';

  @override
  String get dailyProgress => 'Kemajuan harian';

  @override
  String get today => 'Hari ini';

  @override
  String get goal => 'Tujuan';

  @override
  String get solved => 'Terselesaikan';

  @override
  String get remaining => 'Tersisa';

  @override
  String get questions => 'Pertanyaan';

  @override
  String get personal => 'Pribadi:';

  @override
  String get giftLabel => 'Hadiah:';

  @override
  String totalQuestions(int count) {
    return 'Total: $count pertanyaan';
  }

  @override
  String get openCameraAndScan => 'Buka kamera Anda dan pindai pertanyaan Anda';

  @override
  String get giftDialogTitle => 'Hadiah';

  @override
  String get giftDialogDescription =>
      'Masukkan nomor telepon atau ID teman Anda dan pilih paket hadiah';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Pilih paket';

  @override
  String get enterPhoneOrId => 'Masukkan nomor telepon atau ID';

  @override
  String get userNotFound => 'Nomor telepon/ID ini tidak terdaftar';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Apakah Anda yakin ingin memberikan \"$product\" kepada \"$name\" dengan nomor telepon/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Ya, berikan';

  @override
  String get user => 'Pengguna';

  @override
  String get level => 'Level';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Anda mengajukan $used pertanyaan hari ini. Anda dapat mengajukan $remaining pertanyaan lagi untuk mencapai tujuan Anda.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Anda mengajukan $used pertanyaan hari ini. Anda telah mencapai tujuan harian Anda! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Anda dapat mengajukan pertanyaan tanpa batas berkat keanggotaan Pro Anda';

  @override
  String get quotaFullPro =>
      'Kuota penuh. Anda dapat mengajukan pertanyaan tanpa batas dengan keanggotaan Pro.';

  @override
  String get noGiftPackagesAvailable => 'Belum ada paket hadiah tersedia';

  @override
  String get userNotFoundByPhone =>
      'Tidak ada pengguna yang ditemukan terdaftar dengan nomor telepon ini';

  @override
  String get userNotFoundById =>
      'Tidak ada pengguna yang ditemukan terdaftar dengan ID ini';

  @override
  String get noProductsAvailable => 'Tidak ada produk yang tersedia saat ini';

  @override
  String get mostPopular => 'Paling populer';

  @override
  String get bestValue => 'Nilai terbaik';

  @override
  String get mostCredits => 'Paling banyak kredit';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Batas harian: $limit pertanyaan';
  }

  @override
  String get priority => 'Prioritas';

  @override
  String get errorProductInfoFailed =>
      'Informasi produk tidak dapat dimuat. Silakan coba lagi.';

  @override
  String productPurchased(String productName) {
    return '$productName dibeli!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount kredit ditambahkan';
  }

  @override
  String get friendPhoneNumber => 'Nomor telepon teman';

  @override
  String get friendId => 'ID teman';

  @override
  String get userIdHint => 'ID pengguna';

  @override
  String get phoneNumberRequired => 'Silakan masukkan nomor telepon';

  @override
  String get idRequired => 'Silakan masukkan ID';

  @override
  String get credits => 'kredit';

  @override
  String get photoQualityWarning =>
      'Pastikan foto jelas dan teks dapat dibaca sebelum mengirim.';

  @override
  String get deleteAccount => 'Hapus Akun Saya';

  @override
  String get deleteAccountTitle =>
      'Kami harap Anda tidak di sini untuk menghapus akun Anda 😔';

  @override
  String get deleteAccountMessage =>
      'Jika Anda memiliki masalah, Anda dapat mengirim permintaan dukungan dari dalam aplikasi atau mengirim email kepada kami di huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm =>
      'Apakah Anda yakin ingin menghapus akun Anda?';

  @override
  String get deleteAccountCancel => 'Batal';

  @override
  String get deleteAccountConfirmButton => 'Ya, hapus akun saya';

  @override
  String get deleteAccountSuccess =>
      'Akun Anda telah dihapus. Kami ingin melihat Anda lagi.';

  @override
  String get deleteAccountError => 'Terjadi kesalahan saat menghapus akun';

  @override
  String get deleteAccountNoSession =>
      'Sesi pengguna tidak ditemukan. Silakan masuk lagi.';

  @override
  String get copiedToClipboard => 'Disalin ke clipboard';

  @override
  String get referralId => 'ID Referral';

  @override
  String get referralIdHint => 'Masukkan ID teman Anda';

  @override
  String get referralIdInfo =>
      'Jika Anda memasukkan ID referral, teman Anda akan mendapatkan 2 kredit!';

  @override
  String get welcomeTitle => 'Selamat Datang!';

  @override
  String get welcomeMessage =>
      'Terima kasih telah bergabung dengan keluarga Bahamut!';

  @override
  String get deleteAccountCountdown => 'Tunggu';

  @override
  String get termsAcceptancePrefix =>
      'Saya telah membaca dan menyetujui Kebijakan Privasi dan Ketentuan Layanan.';

  @override
  String get and => 'dan';

  @override
  String get privacyPolicyAndTerms => 'Kebijakan Privasi dan Ketentuan Layanan';

  @override
  String get signInWithGoogle => 'Masuk dengan Google';

  @override
  String get signUpWithGoogle => 'Daftar dengan Google';

  @override
  String get termsAcceptanceForRegister =>
      'Saya telah membaca dan menyetujui Kebijakan Privasi dan Ketentuan Layanan.';

  @override
  String get optional => 'Opsional';

  @override
  String get accountNotFound =>
      'Akun tidak ditemukan. Silakan daftar terlebih dahulu.';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeUpdated => 'Tema diperbarui';

  @override
  String get deleteAccountWarning => 'Tindakan ini tidak dapat dibatalkan';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
