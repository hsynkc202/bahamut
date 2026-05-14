// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Smart Solutions';

  @override
  String get registerAppBarTitle => 'Sign up';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerSubtitle => 'Join Bahamut and solve your questions';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameHint => 'Your name and surname';

  @override
  String get emailLabel => 'Email address';

  @override
  String get emailHint => 'example@domain.com';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Re-enter your password';

  @override
  String get registerButton => 'Sign up';

  @override
  String get or => 'or';

  @override
  String get loginTitle => 'Welcome';

  @override
  String get loginSubtitle => 'Sign in to Bahamut';

  @override
  String get loginAppBarTitle => 'Sign in';

  @override
  String get notRegistered => 'Don\'t have an account?';

  @override
  String get registerLink => 'Sign up';

  @override
  String get alreadyRegistered => 'Already registered?';

  @override
  String get loginWithEmail => 'Sign in with email';

  @override
  String get loginWithPhone => 'Sign in with phone';

  @override
  String get phoneLoginTitle => 'Sign in with phone';

  @override
  String get phoneLoginSubtitle => 'Enter the code sent to your phone';

  @override
  String get sendCode => 'Send Code';

  @override
  String get phoneVerificationTitle => 'Phone Verification';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Enter the verification code sent to $phoneNumber:';
  }

  @override
  String get newCodeSent => 'New code sent';

  @override
  String get resendCode => 'Resend code';

  @override
  String get sendingCode => 'Sending...';

  @override
  String get verify => 'Verify';

  @override
  String get otpError => 'Verification code is incorrect';

  @override
  String get otpExpired =>
      'Verification code expired. Please request a new code.';

  @override
  String get otpInvalid => 'Invalid verification code';

  @override
  String get enter6DigitCode => 'Please enter the 6-digit code';

  @override
  String get emailLoginTitle => 'Sign in with email';

  @override
  String get emailOnlyLabel => 'Email';

  @override
  String get cancel => 'Cancel';

  @override
  String get signIn => 'Sign in';

  @override
  String get searchCountry => 'Search country...';

  @override
  String get snackRegisterStarting => 'Starting sign up...';

  @override
  String get snackPhone => 'Phone';

  @override
  String get snackSigningIn => 'Signing in...';

  @override
  String get snackEmail => 'Email';

  @override
  String get validationFullNameRequired => 'Full name is required';

  @override
  String get validationEmailRequired => 'Email is required';

  @override
  String get validationEmailInvalid => 'Enter a valid email';

  @override
  String get validationPhoneRequired => 'Phone number is required';

  @override
  String get validationPasswordRequired => 'Password is required';

  @override
  String get validationPasswordMin => 'Password must be at least 6 characters';

  @override
  String get validationConfirmPasswordRequired =>
      'Please confirm your password';

  @override
  String get validationPasswordMismatch => 'Passwords do not match';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get dailyQuota => 'Daily Usage Quota';

  @override
  String get quotaRemaining => 'Remaining';

  @override
  String get quotaUsed => 'Used';

  @override
  String get proMember => 'Pro Member';

  @override
  String get freeMember => 'Free Member';

  @override
  String get upgradeToPro => 'Upgrade to Pro';

  @override
  String get askQuestion => 'Ask Question';

  @override
  String get myQuestions => 'My Questions';

  @override
  String get reportError => 'Report Error';

  @override
  String get support => 'Support';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirm => 'Are you sure you want to logout?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get loading => 'Loading...';

  @override
  String get errorLoadingData => 'An error occurred while loading data';

  @override
  String get errorPhoneCheckFailed =>
      'An error occurred while checking the phone number. Please try again.';

  @override
  String get errorPhoneNotRegistered =>
      'This phone number is not registered. Please sign up first.';

  @override
  String get errorEmailNotRegistered =>
      'This email address is not registered. Please sign up first.';

  @override
  String get errorEmailAlreadyRegistered =>
      'This email address is already registered. Please sign in.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'This phone number is already registered. Please sign in.';

  @override
  String errorCodeNotSent(String error) {
    return 'Code could not be sent: $error';
  }

  @override
  String get errorEmailEmpty => 'Email address cannot be empty';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Registration completed but some information could not be saved: $error';
  }

  @override
  String get successLogin => 'Login successful!';

  @override
  String get errorPurchaseUnavailable => 'Purchase is currently unavailable';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'An error occurred while logging out: $error';
  }

  @override
  String get upgradeToProMarket => 'Go to Market page for Pro membership';

  @override
  String get profileEditComingSoon => 'Profile editing coming soon';

  @override
  String get notificationSettingsComingSoon =>
      'Notification settings coming soon';

  @override
  String get securitySettingsComingSoon => 'Security settings coming soon';

  @override
  String get restorePurchases => 'Restore Purchases';

  @override
  String get sendCreditToFriend => 'Send credit to friend feature coming soon';

  @override
  String get sendCredit => 'Send Credit';

  @override
  String get buy => 'Buy';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'Congratulations!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Credits Added to Your Account';
  }

  @override
  String get retry => 'Retry';

  @override
  String get detailedStatsComingSoon => 'Detailed usage statistics coming soon';

  @override
  String get proMembershipComingSoon => 'Pro membership coming soon';

  @override
  String get retentionDetailsComingSoon => 'Retention details coming soon';

  @override
  String get productivityDetailsComingSoon =>
      'Productivity details coming soon';

  @override
  String opening(String title) {
    return 'Opening $title...';
  }

  @override
  String get remainingCredits => 'Remaining Credits';

  @override
  String get scanQuestionNow => 'Scan a question now';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Daily 2 Question Goal: $used/$total';
  }

  @override
  String get todayUsage => 'Today\'s Usage';

  @override
  String get retention => 'Retention';

  @override
  String get productivity => 'Productivity';

  @override
  String get dailyGoal => 'Daily Goal';

  @override
  String get clubs => 'Clubs';

  @override
  String get market => 'Market';

  @override
  String get profile => 'Profile';

  @override
  String get home => 'Home';

  @override
  String get bahamutWorld => 'Bahamut World';

  @override
  String get todayWhichLesson => 'Which lesson are we tackling today?';

  @override
  String get chatGreetingSubtitlePart1 => 'Send a photo of your question';

  @override
  String get chatGreetingSubtitlePart2 => 'let\'s solve it right away.';

  @override
  String get errorFileNotFound => 'Selected file not found';

  @override
  String get bahamutMember => 'Bahamut Member';

  @override
  String get proMembershipActive => 'Pro Membership Active';

  @override
  String get freeMembership => 'Free Membership';

  @override
  String get upgrade => 'Upgrade';

  @override
  String get account => 'Account';

  @override
  String get myPurchases => 'My Purchases';

  @override
  String get accountSettings => 'Account Settings';

  @override
  String get editProfileInfo => 'Edit Profile Information';

  @override
  String get notifications => 'Notifications';

  @override
  String get security => 'Security';

  @override
  String get restorePurchasesDescription =>
      'If you have deleted and reinstalled the application, press this button to restore your purchases.';

  @override
  String get noPurchasesYet => 'No purchases yet';

  @override
  String get creditPackages => 'Credit Packages';

  @override
  String get sendCreditToFriendTitle => 'Send Credit to Friend';

  @override
  String get sendCreditToFriendDescription => 'Send credit to your friend';

  @override
  String get sendCreditToFriendSubtitle => 'Gift credits to your loved ones';

  @override
  String get purchasesRestored => 'Purchases restored';

  @override
  String get solveQuestion => 'Solve Question';

  @override
  String get chatGreeting => 'Hello! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Send a photo of your question,\nI\'ll explain the solution to you';

  @override
  String get receivingQuestion => 'Receiving your question...';

  @override
  String get solvingQuestion => 'Solving your question...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'An error occurred while selecting photo: $error';
  }

  @override
  String get photoInputPlaceholder => 'Question or photo...';

  @override
  String get selectFromGallery => 'Select from gallery';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get errorConnectionFailed =>
      'Connection error. Please check your internet connection.';

  @override
  String get errorTimeout => 'Timeout. Please try again.';

  @override
  String get errorFunctionNotFound =>
      'Function not found. Please try again later.';

  @override
  String get errorSolvingQuestion =>
      'An error occurred while solving the question';

  @override
  String get photoSelected => 'Photo selected';

  @override
  String get pressSendToSend => 'Press the send button to send';

  @override
  String get cropPhoto => 'Crop Photo';

  @override
  String get errorReportSuccess => 'Error report sent. Thank you!';

  @override
  String get errorReportFailed => 'Failed to send error report';

  @override
  String get aiWarningMessage =>
      'Bahamut may make mistakes, please check the answers.';

  @override
  String get giftNote =>
      'This package is for gifts only. The buyer cannot use it.';

  @override
  String get giftNoteShort => 'Gift only';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get accountInfo => 'Account Information';

  @override
  String get accountInfoSubtitle => 'Verify your phone and email address';

  @override
  String get privacy => 'Privacy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get faq => 'Frequently Asked Questions';

  @override
  String get changeName => 'Change Name';

  @override
  String get newName => 'New name';

  @override
  String get save => 'Save';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get accountInformation => 'Account Information';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Phone';

  @override
  String get notSpecified => 'Not specified';

  @override
  String get verifyEmail => 'Verify Email';

  @override
  String get close => 'Close';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get privacyPolicyText =>
      'Bahamut values your privacy. Images you send are processed only for solving questions and are never shared with third parties. All your data is stored securely.';

  @override
  String get privacyPolicyComingSoon =>
      'Detailed privacy policy will be added soon.';

  @override
  String get termsOfServiceText =>
      'By using Bahamut, you agree to these terms. The application is for educational purposes and designed to help with your academic work.';

  @override
  String get termsOfServiceComingSoon =>
      'Detailed terms of service will be added soon.';

  @override
  String get themeSettingsComingSoon => 'Theme settings will be added soon';

  @override
  String get emailVerificationComingSoon =>
      'Email verification feature will be added soon';

  @override
  String get welcomeGreeting => 'WELCOME,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'See All';

  @override
  String get gift => 'Gift';

  @override
  String get giftNow => 'Gift Now';

  @override
  String get giftDescription => 'Share education, celebrate success!';

  @override
  String get giftSubtitle =>
      'Send a gift right away so your friends can solve the questions they\'re stuck on.';

  @override
  String get recentActivities => 'Recent Activities';

  @override
  String get noActivitiesYet => 'No activities yet';

  @override
  String get dailyProgress => 'Daily Progress';

  @override
  String get today => 'Today';

  @override
  String get goal => 'Goal';

  @override
  String get solved => 'Solved';

  @override
  String get remaining => 'Remaining';

  @override
  String get questions => 'Questions';

  @override
  String get personal => 'Personal:';

  @override
  String get giftLabel => 'Gift:';

  @override
  String totalQuestions(int count) {
    return 'Total: $count questions';
  }

  @override
  String get openCameraAndScan => 'Open your camera and scan your question';

  @override
  String get giftDialogTitle => 'Gift';

  @override
  String get giftDialogDescription =>
      'Enter your friend\'s phone number or ID and select a gift package';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Select Package';

  @override
  String get enterPhoneOrId => 'Enter phone number or ID';

  @override
  String get userNotFound => 'This phone number/ID is not registered';

  @override
  String get confirm => 'Confirm';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Are you sure you want to gift \"$product\" to \"$name\" with phone number/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Yes, Gift';

  @override
  String get user => 'User';

  @override
  String get level => 'Level';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'You asked $used questions today. You can ask $remaining more questions to reach your goal.';
  }

  @override
  String todayGoalReached(int used) {
    return 'You asked $used questions today. You\'ve reached your daily goal! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'You can ask unlimited questions thanks to your Pro membership';

  @override
  String get quotaFullPro =>
      'Quota is full. You can ask unlimited questions with Pro membership.';

  @override
  String get noGiftPackagesAvailable => 'No gift packages available yet';

  @override
  String get userNotFoundByPhone =>
      'No user found registered with this phone number';

  @override
  String get userNotFoundById => 'No user found registered with this ID';

  @override
  String get noProductsAvailable => 'No products available at the moment';

  @override
  String get mostPopular => 'Most popular';

  @override
  String get bestValue => 'Best value';

  @override
  String get mostCredits => 'Most credits';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Daily limit: $limit questions';
  }

  @override
  String get priority => 'Priority';

  @override
  String get errorProductInfoFailed =>
      'Product information could not be loaded. Please try again.';

  @override
  String productPurchased(String productName) {
    return '$productName purchased!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount credits added';
  }

  @override
  String get friendPhoneNumber => 'Friend\'s Phone Number';

  @override
  String get friendId => 'Friend\'s ID';

  @override
  String get userIdHint => 'User ID';

  @override
  String get phoneNumberRequired => 'Please enter phone number';

  @override
  String get idRequired => 'Please enter ID';

  @override
  String get credits => 'credits';

  @override
  String get photoQualityWarning =>
      'Please ensure the photo is clear and the text is readable before sending.';

  @override
  String get deleteAccount => 'Delete My Account';

  @override
  String get deleteAccountTitle =>
      'We hope you\'re not here to delete your account 😔';

  @override
  String get deleteAccountMessage =>
      'If you have any issues, you can send a support request from within the app or email us at huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm =>
      'Are you sure you want to delete your account?';

  @override
  String get deleteAccountCancel => 'Cancel';

  @override
  String get deleteAccountConfirmButton => 'Yes, delete my account';

  @override
  String get deleteAccountSuccess =>
      'Your account has been deleted. We\'d love to see you again.';

  @override
  String get deleteAccountError =>
      'An error occurred while deleting the account';

  @override
  String get deleteAccountNoSession =>
      'User session not found. Please sign in again.';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get referralId => 'Referral ID';

  @override
  String get referralIdHint => 'Enter your friend\'s ID';

  @override
  String get referralIdInfo =>
      'If you enter a referral ID, your friend will earn 2 credits!';

  @override
  String get welcomeTitle => 'Welcome!';

  @override
  String get welcomeMessage => 'Thank you for joining the Bahamut family!';

  @override
  String get deleteAccountCountdown => 'Wait';

  @override
  String get termsAcceptancePrefix =>
      'I have read and agree to the Privacy Policy and Terms of Service.';

  @override
  String get and => 'and';

  @override
  String get privacyPolicyAndTerms => 'Privacy Policy and Terms of Service';

  @override
  String get signInWithGoogle => 'Sign In with Google';

  @override
  String get signUpWithGoogle => 'Sign Up with Google';

  @override
  String get termsAcceptanceForRegister =>
      'I have read and agree to the Privacy Policy and Terms of Service.';

  @override
  String get optional => 'Optional';

  @override
  String get accountNotFound => 'Account not found. Please register first.';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSystem => 'System';

  @override
  String get themeUpdated => 'Theme updated';

  @override
  String get deleteAccountWarning => 'This action cannot be undone';

  @override
  String get noCreditsTitle => 'No Question Rights Left';

  @override
  String get noCreditsMessage =>
      'You have no question rights left, you can check out our advantageous packages from the market if you want.';

  @override
  String get goToMarket => 'Go to Market';
}
