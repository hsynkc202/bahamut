// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Bahاموت';

  @override
  String get tagline => 'حلول ذكية';

  @override
  String get registerAppBarTitle => 'التسجيل';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get registerSubtitle => 'انضم إلى Bahاموت وحل أسئلتك';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get fullNameHint => 'اسمك واسم العائلة';

  @override
  String get emailLabel => 'عنوان البريد الإلكتروني';

  @override
  String get emailHint => 'example@domain.com';

  @override
  String get phoneLabel => 'رقم الهاتف';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get registerButton => 'التسجيل';

  @override
  String get or => 'أو';

  @override
  String get loginTitle => 'مرحباً';

  @override
  String get loginSubtitle => 'تسجيل الدخول إلى Bahاموت';

  @override
  String get loginAppBarTitle => 'تسجيل الدخول';

  @override
  String get notRegistered => 'ليس لديك حساب؟';

  @override
  String get registerLink => 'التسجيل';

  @override
  String get alreadyRegistered => 'مسجل بالفعل؟';

  @override
  String get loginWithEmail => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get loginWithPhone => 'تسجيل الدخول بالهاتف';

  @override
  String get phoneLoginTitle => 'تسجيل الدخول بالهاتف';

  @override
  String get phoneLoginSubtitle => 'أدخل الرمز المرسل إلى هاتفك';

  @override
  String get sendCode => 'إرسال الرمز';

  @override
  String get phoneVerificationTitle => 'التحقق من الهاتف';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'أدخل رمز التحقق المرسل إلى $phoneNumber:';
  }

  @override
  String get newCodeSent => 'تم إرسال رمز جديد';

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String get sendingCode => 'جاري الإرسال...';

  @override
  String get verify => 'التحقق';

  @override
  String get otpError => 'رمز التحقق غير صحيح';

  @override
  String get otpExpired => 'انتهت صلاحية رمز التحقق. يرجى طلب رمز جديد.';

  @override
  String get otpInvalid => 'رمز تحقق غير صالح';

  @override
  String get enter6DigitCode => 'يرجى إدخال الرمز المكون من 6 أرقام';

  @override
  String get emailLoginTitle => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get emailOnlyLabel => 'البريد الإلكتروني';

  @override
  String get cancel => 'إلغاء';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get searchCountry => 'البحث عن البلد...';

  @override
  String get snackRegisterStarting => 'بدء التسجيل...';

  @override
  String get snackPhone => 'الهاتف';

  @override
  String get snackSigningIn => 'جاري تسجيل الدخول...';

  @override
  String get snackEmail => 'البريد الإلكتروني';

  @override
  String get validationFullNameRequired => 'الاسم الكامل مطلوب';

  @override
  String get validationEmailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get validationEmailInvalid => 'أدخل بريد إلكتروني صالح';

  @override
  String get validationPhoneRequired => 'رقم الهاتف مطلوب';

  @override
  String get validationPasswordRequired => 'كلمة المرور مطلوبة';

  @override
  String get validationPasswordMin =>
      'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get validationConfirmPasswordRequired => 'يرجى تأكيد كلمة المرور';

  @override
  String get validationPasswordMismatch => 'كلمات المرور غير متطابقة';

  @override
  String get dashboardTitle => 'لوحة التحكم';

  @override
  String get welcomeBack => 'مرحباً بعودتك';

  @override
  String get dailyQuota => 'الحصة اليومية للاستخدام';

  @override
  String get quotaRemaining => 'المتبقي';

  @override
  String get quotaUsed => 'المستخدم';

  @override
  String get proMember => 'عضو برو';

  @override
  String get freeMember => 'عضو مجاني';

  @override
  String get upgradeToPro => 'الترقية إلى برو';

  @override
  String get askQuestion => 'طرح سؤال';

  @override
  String get myQuestions => 'أسئلتي';

  @override
  String get reportError => 'الإبلاغ عن خطأ';

  @override
  String get support => 'الدعم';

  @override
  String get settings => 'الإعدادات';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirm => 'هل أنت متأكد من أنك تريد تسجيل الخروج؟';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get errorLoadingData => 'حدث خطأ أثناء تحميل البيانات';

  @override
  String get errorPhoneCheckFailed =>
      'حدث خطأ أثناء التحقق من رقم الهاتف. يرجى المحاولة مرة أخرى.';

  @override
  String get errorPhoneNotRegistered =>
      'رقم الهاتف هذا غير مسجل. يرجى التسجيل أولاً.';

  @override
  String get errorEmailNotRegistered =>
      'عنوان البريد الإلكتروني هذا غير مسجل. يرجى التسجيل أولاً.';

  @override
  String get errorEmailAlreadyRegistered =>
      'عنوان البريد الإلكتروني هذا مسجل بالفعل. يرجى تسجيل الدخول.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'رقم الهاتف هذا مسجل بالفعل. يرجى تسجيل الدخول.';

  @override
  String errorCodeNotSent(String error) {
    return 'تعذر إرسال الرمز: $error';
  }

  @override
  String get errorEmailEmpty =>
      'لا يمكن أن يكون عنوان البريد الإلكتروني فارغاً';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'اكتمل التسجيل ولكن تعذر حفظ بعض المعلومات: $error';
  }

  @override
  String get successLogin => 'تم تسجيل الدخول بنجاح!';

  @override
  String get errorPurchaseUnavailable => 'الشراء غير متاح حالياً';

  @override
  String errorGeneric(String error) {
    return 'خطأ: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'حدث خطأ أثناء تسجيل الخروج: $error';
  }

  @override
  String get upgradeToProMarket => 'انتقل إلى صفحة السوق للعضوية برو';

  @override
  String get profileEditComingSoon => 'تعديل الملف الشخصي قريباً';

  @override
  String get notificationSettingsComingSoon => 'إعدادات الإشعارات قريباً';

  @override
  String get securitySettingsComingSoon => 'إعدادات الأمان قريباً';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get sendCreditToFriend => 'ميزة إرسال الرصيد للصديق قريباً';

  @override
  String get sendCredit => 'إرسال الرصيد';

  @override
  String get buy => 'شراء';

  @override
  String get ok => 'موافق';

  @override
  String get congratulations => 'تهانينا!';

  @override
  String creditsAddedToAccount(int credits) {
    return 'تمت إضافة $credits رصيد إلى حسابك';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get detailedStatsComingSoon => 'إحصائيات الاستخدام التفصيلية قريباً';

  @override
  String get proMembershipComingSoon => 'العضوية برو قريباً';

  @override
  String get retentionDetailsComingSoon => 'تفاصيل الاحتفاظ قريباً';

  @override
  String get productivityDetailsComingSoon => 'تفاصيل الإنتاجية قريباً';

  @override
  String opening(String title) {
    return 'فتح $title...';
  }

  @override
  String get remainingCredits => 'الرصيد المتبقي';

  @override
  String get scanQuestionNow => 'امسح سؤالاً الآن';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'هدف السؤال اليومي: $used/$total';
  }

  @override
  String get todayUsage => 'استخدام اليوم';

  @override
  String get retention => 'الاحتفاظ';

  @override
  String get productivity => 'الإنتاجية';

  @override
  String get dailyGoal => 'الهدف اليومي';

  @override
  String get clubs => 'النوادي';

  @override
  String get market => 'السوق';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get home => 'الرئيسية';

  @override
  String get bahamutWorld => 'عالم Bahاموت';

  @override
  String get todayWhichLesson => 'ما الدرس الذي نتعامل معه اليوم؟';

  @override
  String get chatGreetingSubtitlePart1 => 'أرسل صورة لسؤالك';

  @override
  String get chatGreetingSubtitlePart2 => 'دعنا نحلها على الفور.';

  @override
  String get errorFileNotFound => 'الملف المحدد غير موجود';

  @override
  String get bahamutMember => 'عضو Bahاموت';

  @override
  String get proMembershipActive => 'العضوية برو نشطة';

  @override
  String get freeMembership => 'عضوية مجانية';

  @override
  String get upgrade => 'ترقية';

  @override
  String get account => 'الحساب';

  @override
  String get myPurchases => 'مشترياتي';

  @override
  String get accountSettings => 'إعدادات الحساب';

  @override
  String get editProfileInfo => 'تعديل معلومات الملف الشخصي';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get security => 'الأمان';

  @override
  String get restorePurchasesDescription =>
      'إذا قمت بحذف التطبيق وإعادة تثبيته، اضغط على هذا الزر لاستعادة مشترياتك.';

  @override
  String get noPurchasesYet => 'لا توجد مشتريات بعد';

  @override
  String get creditPackages => 'باقات الرصيد';

  @override
  String get sendCreditToFriendTitle => 'إرسال الرصيد للصديق';

  @override
  String get sendCreditToFriendDescription => 'أرسل الرصيد لصديقك';

  @override
  String get sendCreditToFriendSubtitle => 'اهدِ الرصيد لأحبائك';

  @override
  String get purchasesRestored => 'تمت استعادة المشتريات';

  @override
  String get solveQuestion => 'حل السؤال';

  @override
  String get chatGreeting => 'مرحباً! 👋';

  @override
  String get chatGreetingSubtitle => 'أرسل صورة لسؤالك،\nسأشرح لك الحل';

  @override
  String get receivingQuestion => 'جاري استلام سؤالك...';

  @override
  String get solvingQuestion => 'جاري حل سؤالك...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'حدث خطأ أثناء اختيار الصورة: $error';
  }

  @override
  String get photoInputPlaceholder => 'استخدم الأزرار أعلاه لإرسال صورة';

  @override
  String get selectFromGallery => 'اختر من المعرض';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get errorConnectionFailed =>
      'خطأ في الاتصال. يرجى التحقق من اتصالك بالإنترنت.';

  @override
  String get errorTimeout => 'انتهت مهلة الانتظار. يرجى المحاولة مرة أخرى.';

  @override
  String get errorFunctionNotFound =>
      'الوظيفة غير موجودة. يرجى المحاولة مرة أخرى لاحقاً.';

  @override
  String get errorSolvingQuestion => 'حدث خطأ أثناء حل السؤال';

  @override
  String get photoSelected => 'تم اختيار الصورة';

  @override
  String get pressSendToSend => 'اضغط على زر الإرسال للإرسال';

  @override
  String get cropPhoto => 'قص الصورة';

  @override
  String get errorReportSuccess => 'تم إرسال تقرير الخطأ. شكراً لك!';

  @override
  String get errorReportFailed => 'فشل إرسال تقرير الخطأ';

  @override
  String get aiWarningMessage => 'قد يخطئ Bahاموت، يرجى التحقق من الإجابات.';

  @override
  String get giftNote => 'هذه الحزمة للهدايا فقط. لا يمكن للمشتري استخدامها.';

  @override
  String get giftNoteShort => 'هدية فقط';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get accountInfo => 'معلومات الحساب';

  @override
  String get accountInfoSubtitle => 'تحقق من هاتفك وعنوان بريدك الإلكتروني';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get faq => 'الأسئلة الشائعة';

  @override
  String get changeName => 'تغيير الاسم';

  @override
  String get newName => 'الاسم الجديد';

  @override
  String get save => 'حفظ';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get accountInformation => 'معلومات الحساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get phone => 'الهاتف';

  @override
  String get notSpecified => 'غير محدد';

  @override
  String get verifyEmail => 'التحقق من البريد الإلكتروني';

  @override
  String get close => 'إغلاق';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get privacyPolicyText =>
      'Bahاموت يقدر خصوصيتك. الصور التي ترسلها تُعالج فقط لحل الأسئلة ولا يتم مشاركتها مع أطراف ثالثة. جميع بياناتك مخزنة بأمان.';

  @override
  String get privacyPolicyComingSoon =>
      'سيتم إضافة سياسة الخصوصية التفصيلية قريباً.';

  @override
  String get termsOfServiceText =>
      'باستخدام Bahاموت، أنت توافق على هذه الشروط. التطبيق للأغراض التعليمية ومصمم لمساعدتك في عملك الأكاديمي.';

  @override
  String get termsOfServiceComingSoon =>
      'سيتم إضافة شروط الخدمة التفصيلية قريباً.';

  @override
  String get themeSettingsComingSoon => 'سيتم إضافة إعدادات المظهر قريباً';

  @override
  String get emailVerificationComingSoon =>
      'ميزة التحقق من البريد الإلكتروني قريباً';

  @override
  String get welcomeGreeting => 'مرحباً،';

  @override
  String get premium => 'بريميوم';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get gift => 'هدية';

  @override
  String get giftNow => 'إهداء الآن';

  @override
  String get giftDescription => 'شارك التعليم واحتفل بالنجاح!';

  @override
  String get giftSubtitle =>
      'أرسل هدية على الفور حتى يتمكن أصدقاؤك من حل الأسئلة التي علقوا فيها.';

  @override
  String get recentActivities => 'الأنشطة الأخيرة';

  @override
  String get noActivitiesYet => 'لا توجد أنشطة بعد';

  @override
  String get dailyProgress => 'التقدم اليومي';

  @override
  String get today => 'اليوم';

  @override
  String get goal => 'الهدف';

  @override
  String get solved => 'تم الحل';

  @override
  String get remaining => 'المتبقي';

  @override
  String get questions => 'الأسئلة';

  @override
  String get personal => 'شخصي:';

  @override
  String get giftLabel => 'هدية:';

  @override
  String totalQuestions(int count) {
    return 'المجموع: $count سؤال';
  }

  @override
  String get openCameraAndScan => 'افتح الكاميرا وامسح سؤالك';

  @override
  String get giftDialogTitle => 'هدية';

  @override
  String get giftDialogDescription =>
      'أدخل رقم هاتف صديقك أو معرفه واختر حزمة هدية';

  @override
  String get id => 'المعرف';

  @override
  String get selectPackage => 'اختر الحزمة';

  @override
  String get enterPhoneOrId => 'أدخل رقم الهاتف أو المعرف';

  @override
  String get userNotFound => 'رقم الهاتف/المعرف هذا غير مسجل';

  @override
  String get confirm => 'تأكيد';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'هل أنت متأكد من أنك تريد إهداء \"$product\" إلى \"$name\" برقم الهاتف/المعرف \"$identifier\"؟';
  }

  @override
  String get yesGift => 'نعم، إهداء';

  @override
  String get user => 'المستخدم';

  @override
  String get level => 'المستوى';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'طرحت $used سؤالاً اليوم. يمكنك طرح $remaining أسئلة أخرى للوصول إلى هدفك.';
  }

  @override
  String todayGoalReached(int used) {
    return 'طرحت $used سؤالاً اليوم. لقد وصلت إلى هدفك اليومي! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'يمكنك طرح أسئلة غير محدودة بفضل عضوية برو';

  @override
  String get quotaFullPro =>
      'الحصة ممتلئة. يمكنك طرح أسئلة غير محدودة مع عضوية برو.';

  @override
  String get noGiftPackagesAvailable => 'لا توجد باقات هدايا متاحة بعد';

  @override
  String get userNotFoundByPhone =>
      'لم يتم العثور على مستخدم مسجل برقم الهاتف هذا';

  @override
  String get userNotFoundById => 'لم يتم العثور على مستخدم مسجل بهذا المعرف';

  @override
  String get noProductsAvailable => 'لا توجد منتجات متاحة في الوقت الحالي';

  @override
  String get mostPopular => 'الأكثر شعبية';

  @override
  String get bestValue => 'أفضل قيمة';

  @override
  String get mostCredits => 'أكبر رصيد';

  @override
  String dailyLimitQuestions(int limit) {
    return 'الحد اليومي: $limit سؤال';
  }

  @override
  String get priority => 'الأولوية';

  @override
  String get errorProductInfoFailed =>
      'تعذر تحميل معلومات المنتج. يرجى المحاولة مرة أخرى.';

  @override
  String productPurchased(String productName) {
    return 'تم شراء $productName!';
  }

  @override
  String creditsAdded(int amount) {
    return 'تمت إضافة +$amount رصيد';
  }

  @override
  String get friendPhoneNumber => 'رقم هاتف الصديق';

  @override
  String get friendId => 'معرف الصديق';

  @override
  String get userIdHint => 'معرف المستخدم';

  @override
  String get phoneNumberRequired => 'يرجى إدخال رقم الهاتف';

  @override
  String get idRequired => 'يرجى إدخال المعرف';

  @override
  String get credits => 'رصيد';

  @override
  String get photoQualityWarning =>
      'يرجى التأكد من أن الصورة واضحة والنص قابل للقراءة قبل الإرسال.';

  @override
  String get deleteAccount => 'حذف حسابي';

  @override
  String get deleteAccountTitle => 'نأمل ألا تكون هنا لحذف حسابك 😔';

  @override
  String get deleteAccountMessage =>
      'إذا كان لديك أي مشاكل، يمكنك إرسال طلب دعم من داخل التطبيق أو إرسال بريد إلكتروني إلينا على huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm => 'هل أنت متأكد من أنك تريد حذف حسابك؟';

  @override
  String get deleteAccountCancel => 'إلغاء';

  @override
  String get deleteAccountConfirmButton => 'نعم، احذف حسابي';

  @override
  String get deleteAccountSuccess => 'تم حذف حسابك. نود أن نراك مرة أخرى.';

  @override
  String get deleteAccountError => 'حدث خطأ أثناء حذف الحساب';

  @override
  String get deleteAccountNoSession =>
      'لم يتم العثور على جلسة المستخدم. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get copiedToClipboard => 'تم النسخ إلى الحافظة';

  @override
  String get referralId => 'معرف الإحالة';

  @override
  String get referralIdHint => 'أدخل معرف صديقك';

  @override
  String get referralIdInfo => 'إذا أدخلت معرف إحالة، سيحصل صديقك على رصيدين!';

  @override
  String get welcomeTitle => 'مرحباً!';

  @override
  String get welcomeMessage => 'شكراً لانضمامك إلى عائلة Bahamut!';

  @override
  String get deleteAccountCountdown => 'انتظر';

  @override
  String get termsAcceptancePrefix =>
      'لقد قرأت وأوافق على سياسة الخصوصية وشروط الخدمة.';

  @override
  String get and => 'و';

  @override
  String get privacyPolicyAndTerms => 'سياسة الخصوصية وشروط الخدمة';

  @override
  String get signInWithGoogle => 'تسجيل الدخول باستخدام Google';

  @override
  String get signUpWithGoogle => 'التسجيل باستخدام Google';

  @override
  String get termsAcceptanceForRegister =>
      'لقد قرأت وأوافق على سياسة الخصوصية وشروط الخدمة.';

  @override
  String get optional => 'اختياري';

  @override
  String get accountNotFound => 'لم يتم العثور على الحساب. يرجى التسجيل أولاً.';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeUpdated => 'تم تحديث المظهر';

  @override
  String get deleteAccountWarning => 'لا يمكن التراجع عن هذا الإجراء';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
