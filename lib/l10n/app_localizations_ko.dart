// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => '스마트 솔루션';

  @override
  String get registerAppBarTitle => '가입';

  @override
  String get registerTitle => '계정 만들기';

  @override
  String get registerSubtitle => 'Bahamut에 가입하여 질문을 해결하세요';

  @override
  String get fullNameLabel => '전체 이름';

  @override
  String get fullNameHint => '이름과 성';

  @override
  String get emailLabel => '이메일 주소';

  @override
  String get emailHint => 'example@domain.com';

  @override
  String get phoneLabel => '전화번호';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => '비밀번호';

  @override
  String get passwordHint => '비밀번호를 입력하세요';

  @override
  String get confirmPasswordLabel => '비밀번호 확인';

  @override
  String get confirmPasswordHint => '비밀번호를 다시 입력하세요';

  @override
  String get registerButton => '가입';

  @override
  String get or => '또는';

  @override
  String get loginTitle => '환영합니다';

  @override
  String get loginSubtitle => 'Bahamut에 로그인';

  @override
  String get loginAppBarTitle => '로그인';

  @override
  String get notRegistered => '계정이 없으신가요?';

  @override
  String get registerLink => '가입';

  @override
  String get alreadyRegistered => '이미 등록되었나요?';

  @override
  String get loginWithEmail => '이메일로 로그인';

  @override
  String get loginWithPhone => '전화로 로그인';

  @override
  String get phoneLoginTitle => '전화로 로그인';

  @override
  String get phoneLoginSubtitle => '전화로 전송된 코드를 입력하세요';

  @override
  String get sendCode => '코드 전송';

  @override
  String get phoneVerificationTitle => '전화 인증';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return '$phoneNumber로 전송된 인증 코드를 입력하세요:';
  }

  @override
  String get newCodeSent => '새 코드가 전송되었습니다';

  @override
  String get resendCode => '코드 재전송';

  @override
  String get sendingCode => '전송 중...';

  @override
  String get verify => '확인';

  @override
  String get otpError => '인증 코드가 올바르지 않습니다';

  @override
  String get otpExpired => '인증 코드가 만료되었습니다. 새 코드를 요청하세요.';

  @override
  String get otpInvalid => '유효하지 않은 인증 코드';

  @override
  String get enter6DigitCode => '6자리 코드를 입력하세요';

  @override
  String get emailLoginTitle => '이메일로 로그인';

  @override
  String get emailOnlyLabel => '이메일';

  @override
  String get cancel => '취소';

  @override
  String get signIn => '로그인';

  @override
  String get searchCountry => '국가 검색...';

  @override
  String get snackRegisterStarting => '가입을 시작하는 중...';

  @override
  String get snackPhone => '전화';

  @override
  String get snackSigningIn => '로그인 중...';

  @override
  String get snackEmail => '이메일';

  @override
  String get validationFullNameRequired => '전체 이름이 필요합니다';

  @override
  String get validationEmailRequired => '이메일이 필요합니다';

  @override
  String get validationEmailInvalid => '유효한 이메일을 입력하세요';

  @override
  String get validationPhoneRequired => '전화번호가 필요합니다';

  @override
  String get validationPasswordRequired => '비밀번호가 필요합니다';

  @override
  String get validationPasswordMin => '비밀번호는 최소 6자 이상이어야 합니다';

  @override
  String get validationConfirmPasswordRequired => '비밀번호를 확인하세요';

  @override
  String get validationPasswordMismatch => '비밀번호가 일치하지 않습니다';

  @override
  String get dashboardTitle => '대시보드';

  @override
  String get welcomeBack => '다시 오신 것을 환영합니다';

  @override
  String get dailyQuota => '일일 사용 할당량';

  @override
  String get quotaRemaining => '남음';

  @override
  String get quotaUsed => '사용됨';

  @override
  String get proMember => '프로 회원';

  @override
  String get freeMember => '무료 회원';

  @override
  String get upgradeToPro => '프로로 업그레이드';

  @override
  String get askQuestion => '질문하기';

  @override
  String get myQuestions => '내 질문';

  @override
  String get reportError => '오류 신고';

  @override
  String get support => '지원';

  @override
  String get settings => '설정';

  @override
  String get logout => '로그아웃';

  @override
  String get logoutConfirm => '로그아웃하시겠습니까?';

  @override
  String get yes => '예';

  @override
  String get no => '아니오';

  @override
  String get loading => '로딩 중...';

  @override
  String get errorLoadingData => '데이터를 로드하는 중 오류가 발생했습니다';

  @override
  String get errorPhoneCheckFailed => '전화번호를 확인하는 중 오류가 발생했습니다. 다시 시도하세요.';

  @override
  String get errorPhoneNotRegistered => '이 전화번호는 등록되지 않았습니다. 먼저 가입하세요.';

  @override
  String get errorEmailNotRegistered => '이 이메일 주소는 등록되지 않았습니다. 먼저 가입하세요.';

  @override
  String get errorEmailAlreadyRegistered => '이 이메일 주소는 이미 등록되었습니다. 로그인하세요.';

  @override
  String get errorPhoneAlreadyRegistered => '이 전화번호는 이미 등록되었습니다. 로그인하세요.';

  @override
  String errorCodeNotSent(String error) {
    return '코드를 전송할 수 없습니다: $error';
  }

  @override
  String get errorEmailEmpty => '이메일 주소를 비워둘 수 없습니다';

  @override
  String errorRegistrationIncomplete(String error) {
    return '등록이 완료되었지만 일부 정보를 저장할 수 없었습니다: $error';
  }

  @override
  String get successLogin => '로그인 성공!';

  @override
  String get errorPurchaseUnavailable => '구매를 현재 사용할 수 없습니다';

  @override
  String errorGeneric(String error) {
    return '오류: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return '로그아웃하는 중 오류가 발생했습니다: $error';
  }

  @override
  String get upgradeToProMarket => '프로 멤버십을 위해 마켓 페이지로 이동';

  @override
  String get profileEditComingSoon => '프로필 편집 곧 출시';

  @override
  String get notificationSettingsComingSoon => '알림 설정 곧 출시';

  @override
  String get securitySettingsComingSoon => '보안 설정 곧 출시';

  @override
  String get restorePurchases => '구매 복원';

  @override
  String get sendCreditToFriend => '친구에게 크레딧 보내기 기능 곧 출시';

  @override
  String get sendCredit => '크레딧 보내기';

  @override
  String get buy => '구매';

  @override
  String get ok => '확인';

  @override
  String get congratulations => '축하합니다!';

  @override
  String creditsAddedToAccount(int credits) {
    return '계정에 $credits크레딧이 추가되었습니다';
  }

  @override
  String get retry => '다시 시도';

  @override
  String get detailedStatsComingSoon => '상세 사용 통계 곧 출시';

  @override
  String get proMembershipComingSoon => '프로 멤버십 곧 출시';

  @override
  String get retentionDetailsComingSoon => '리텐션 세부사항 곧 출시';

  @override
  String get productivityDetailsComingSoon => '생산성 세부사항 곧 출시';

  @override
  String opening(String title) {
    return '$title 여는 중...';
  }

  @override
  String get remainingCredits => '남은 크레딧';

  @override
  String get scanQuestionNow => '지금 질문 스캔';

  @override
  String dailyQuestionGoal(int used, int total) {
    return '일일 2개 질문 목표: $used/$total';
  }

  @override
  String get todayUsage => '오늘의 사용량';

  @override
  String get retention => '리텐션';

  @override
  String get productivity => '생산성';

  @override
  String get dailyGoal => '일일 목표';

  @override
  String get clubs => '클럽';

  @override
  String get market => '마켓';

  @override
  String get profile => '프로필';

  @override
  String get home => '홈';

  @override
  String get bahamutWorld => 'Bahamut 월드';

  @override
  String get todayWhichLesson => '오늘 어떤 수업을 다룰까요?';

  @override
  String get chatGreetingSubtitlePart1 => '질문 사진을 보내세요';

  @override
  String get chatGreetingSubtitlePart2 => '바로 해결해드리겠습니다.';

  @override
  String get errorFileNotFound => '선택한 파일을 찾을 수 없습니다';

  @override
  String get bahamutMember => 'Bahamut 회원';

  @override
  String get proMembershipActive => '프로 멤버십 활성';

  @override
  String get freeMembership => '무료 멤버십';

  @override
  String get upgrade => '업그레이드';

  @override
  String get account => '계정';

  @override
  String get myPurchases => '내 구매';

  @override
  String get accountSettings => '계정 설정';

  @override
  String get editProfileInfo => '프로필 정보 편집';

  @override
  String get notifications => '알림';

  @override
  String get security => '보안';

  @override
  String get restorePurchasesDescription =>
      '앱을 삭제하고 다시 설치한 경우 이 버튼을 눌러 구매를 복원하세요.';

  @override
  String get noPurchasesYet => '아직 구매가 없습니다';

  @override
  String get creditPackages => '크레딧 패키지';

  @override
  String get sendCreditToFriendTitle => '친구에게 크레딧 보내기';

  @override
  String get sendCreditToFriendDescription => '친구에게 크레딧을 보내세요';

  @override
  String get sendCreditToFriendSubtitle => '소중한 사람들에게 크레딧을 선물하세요';

  @override
  String get purchasesRestored => '구매가 복원되었습니다';

  @override
  String get solveQuestion => '질문 해결';

  @override
  String get chatGreeting => '안녕하세요! 👋';

  @override
  String get chatGreetingSubtitle => '질문 사진을 보내주세요,\n해결 방법을 설명해드리겠습니다';

  @override
  String get receivingQuestion => '질문을 수신하는 중...';

  @override
  String get solvingQuestion => '질문을 해결하는 중...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return '사진 선택 중 오류가 발생했습니다: $error';
  }

  @override
  String get photoInputPlaceholder => '위 버튼을 사용하여 사진을 보내세요';

  @override
  String get selectFromGallery => '갤러리에서 선택';

  @override
  String get takePhoto => '사진 촬영';

  @override
  String get errorConnectionFailed => '연결 오류. 인터넷 연결을 확인하세요.';

  @override
  String get errorTimeout => '시간 초과. 다시 시도하세요.';

  @override
  String get errorFunctionNotFound => '함수를 찾을 수 없습니다. 나중에 다시 시도하세요.';

  @override
  String get errorSolvingQuestion => '질문을 해결하는 중 오류가 발생했습니다';

  @override
  String get photoSelected => '사진이 선택되었습니다';

  @override
  String get pressSendToSend => '전송 버튼을 눌러 전송하세요';

  @override
  String get cropPhoto => '사진 자르기';

  @override
  String get errorReportSuccess => '오류 신고가 전송되었습니다. 감사합니다!';

  @override
  String get errorReportFailed => '오류 신고 전송 실패';

  @override
  String get aiWarningMessage => 'Bahamut는 실수를 할 수 있으니 답변을 확인하세요.';

  @override
  String get giftNote => '이 패키지는 선물 전용입니다. 구매자는 사용할 수 없습니다.';

  @override
  String get giftNoteShort => '선물 전용';

  @override
  String get language => '언어';

  @override
  String get theme => '테마';

  @override
  String get accountInfo => '계정 정보';

  @override
  String get accountInfoSubtitle => '전화번호와 이메일 주소를 확인하세요';

  @override
  String get privacy => '개인정보 보호';

  @override
  String get termsOfService => '서비스 약관';

  @override
  String get faq => '자주 묻는 질문';

  @override
  String get changeName => '이름 변경';

  @override
  String get newName => '새 이름';

  @override
  String get save => '저장';

  @override
  String get selectLanguage => '언어 선택';

  @override
  String get accountInformation => '계정 정보';

  @override
  String get email => '이메일';

  @override
  String get phone => '전화';

  @override
  String get notSpecified => '지정되지 않음';

  @override
  String get verifyEmail => '이메일 확인';

  @override
  String get close => '닫기';

  @override
  String get privacyPolicy => '개인정보 보호 정책';

  @override
  String get privacyPolicyText =>
      'Bahamut는 귀하의 개인정보를 소중히 합니다. 보내신 이미지는 질문 해결을 위해서만 처리되며 제3자와 공유되지 않습니다. 모든 데이터는 안전하게 저장됩니다.';

  @override
  String get privacyPolicyComingSoon => '상세한 개인정보 보호 정책은 곧 추가될 예정입니다.';

  @override
  String get termsOfServiceText =>
      'Bahamut를 사용함으로써 귀하는 이러한 약관에 동의합니다. 이 애플리케이션은 교육 목적이며 학업을 돕기 위해 설계되었습니다.';

  @override
  String get termsOfServiceComingSoon => '상세한 서비스 약관은 곧 추가될 예정입니다.';

  @override
  String get themeSettingsComingSoon => '테마 설정은 곧 추가될 예정입니다';

  @override
  String get emailVerificationComingSoon => '이메일 확인 기능은 곧 추가될 예정입니다';

  @override
  String get welcomeGreeting => '환영합니다,';

  @override
  String get premium => '프리미엄';

  @override
  String get seeAll => '모두 보기';

  @override
  String get gift => '선물';

  @override
  String get giftNow => '지금 선물하기';

  @override
  String get giftDescription => '교육을 공유하고 성공을 축하하세요!';

  @override
  String get giftSubtitle => '친구들이 막힌 질문을 해결할 수 있도록 바로 선물을 보내세요.';

  @override
  String get recentActivities => '최근 활동';

  @override
  String get noActivitiesYet => '아직 활동이 없습니다';

  @override
  String get dailyProgress => '일일 진행 상황';

  @override
  String get today => '오늘';

  @override
  String get goal => '목표';

  @override
  String get solved => '해결됨';

  @override
  String get remaining => '남음';

  @override
  String get questions => '질문';

  @override
  String get personal => '개인:';

  @override
  String get giftLabel => '선물:';

  @override
  String totalQuestions(int count) {
    return '총: $count개 질문';
  }

  @override
  String get openCameraAndScan => '카메라를 열고 질문을 스캔하세요';

  @override
  String get giftDialogTitle => '선물';

  @override
  String get giftDialogDescription => '친구의 전화번호 또는 ID를 입력하고 선물 패키지를 선택하세요';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => '패키지 선택';

  @override
  String get enterPhoneOrId => '전화번호 또는 ID 입력';

  @override
  String get userNotFound => '이 전화번호/ID는 등록되지 않았습니다';

  @override
  String get confirm => '확인';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return '전화번호/ID \"$identifier\"의 \"$name\"에게 \"$product\"를 선물하시겠습니까?';
  }

  @override
  String get yesGift => '예, 선물합니다';

  @override
  String get user => '사용자';

  @override
  String get level => '레벨';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return '오늘 $used개 질문을 했습니다. 목표에 도달하기 위해 $remaining개 더 질문할 수 있습니다.';
  }

  @override
  String todayGoalReached(int used) {
    return '오늘 $used개 질문을 했습니다. 일일 목표에 도달했습니다! 🎉';
  }

  @override
  String get unlimitedQuestionsPro => '프로 멤버십 덕분에 무제한으로 질문할 수 있습니다';

  @override
  String get quotaFullPro => '할당량이 가득 찼습니다. 프로 멤버십으로 무제한 질문을 할 수 있습니다.';

  @override
  String get noGiftPackagesAvailable => '아직 선물 패키지를 사용할 수 없습니다';

  @override
  String get userNotFoundByPhone => '이 전화번호로 등록된 사용자를 찾을 수 없습니다';

  @override
  String get userNotFoundById => '이 ID로 등록된 사용자를 찾을 수 없습니다';

  @override
  String get noProductsAvailable => '현재 사용 가능한 제품이 없습니다';

  @override
  String get mostPopular => '가장 인기';

  @override
  String get bestValue => '최고의 가치';

  @override
  String get mostCredits => '가장 많은 크레딧';

  @override
  String dailyLimitQuestions(int limit) {
    return '일일 제한: $limit개 질문';
  }

  @override
  String get priority => '우선순위';

  @override
  String get errorProductInfoFailed => '제품 정보를 로드할 수 없습니다. 다시 시도하세요.';

  @override
  String productPurchased(String productName) {
    return '$productName 구매 완료!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount크레딧이 추가되었습니다';
  }

  @override
  String get friendPhoneNumber => '친구의 전화번호';

  @override
  String get friendId => '친구의 ID';

  @override
  String get userIdHint => '사용자 ID';

  @override
  String get phoneNumberRequired => '전화번호를 입력하세요';

  @override
  String get idRequired => 'ID를 입력하세요';

  @override
  String get credits => '크레딧';

  @override
  String get photoQualityWarning => '전송하기 전에 사진이 선명하고 텍스트가 읽을 수 있는지 확인하세요.';

  @override
  String get deleteAccount => '내 계정 삭제';

  @override
  String get deleteAccountTitle => '계정을 삭제하기 위해 여기 있지 않기를 바랍니다 😔';

  @override
  String get deleteAccountMessage =>
      '문제가 있으면 앱 내에서 지원 요청을 보내거나 huseyinnkc@gmail.com으로 이메일을 보낼 수 있습니다.';

  @override
  String get deleteAccountConfirm => '계정을 삭제하시겠습니까?';

  @override
  String get deleteAccountCancel => '취소';

  @override
  String get deleteAccountConfirmButton => '예, 내 계정 삭제';

  @override
  String get deleteAccountSuccess => '계정이 삭제되었습니다. 다시 뵙기를 바랍니다.';

  @override
  String get deleteAccountError => '계정 삭제 중 오류가 발생했습니다';

  @override
  String get deleteAccountNoSession => '사용자 세션을 찾을 수 없습니다. 다시 로그인하세요.';

  @override
  String get copiedToClipboard => '클립보드에 복사되었습니다';

  @override
  String get referralId => '추천 ID';

  @override
  String get referralIdHint => '친구의 ID를 입력하세요';

  @override
  String get referralIdInfo => '추천 ID를 입력하면 친구가 2 크레딧을 받습니다!';

  @override
  String get welcomeTitle => '환영합니다!';

  @override
  String get welcomeMessage => 'Bahamut 가족에 합류해 주셔서 감사합니다!';

  @override
  String get deleteAccountCountdown => '기다리기';

  @override
  String get termsAcceptancePrefix => '개인정보 보호정책 및 서비스 약관을 읽고 동의했습니다.';

  @override
  String get and => '및';

  @override
  String get privacyPolicyAndTerms => '개인정보 보호정책 및 서비스 약관';

  @override
  String get signInWithGoogle => 'Google로 로그인';

  @override
  String get signUpWithGoogle => 'Google로 가입';

  @override
  String get termsAcceptanceForRegister => '개인정보 보호정책 및 서비스 약관을 읽고 동의했습니다.';

  @override
  String get optional => '선택사항';

  @override
  String get accountNotFound => '계정을 찾을 수 없습니다. 먼저 등록해주세요.';

  @override
  String get themeDark => '다크';

  @override
  String get themeLight => '라이트';

  @override
  String get themeSystem => '시스템';

  @override
  String get themeUpdated => '테마가 업데이트되었습니다';

  @override
  String get deleteAccountWarning => '이 작업은 취소할 수 없습니다';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
