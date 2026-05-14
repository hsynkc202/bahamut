import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Bahamut'**
  String get appTitle;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Smart Solutions'**
  String get tagline;

  /// No description provided for @registerAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get registerAppBarTitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join Bahamut and solve your questions'**
  String get registerSubtitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name and surname'**
  String get fullNameHint;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'example@domain.com'**
  String get emailHint;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneLabel;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'5XX XXX XX XX'**
  String get phoneHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get confirmPasswordHint;

  /// No description provided for @registerButton.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get registerButton;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to Bahamut'**
  String get loginSubtitle;

  /// No description provided for @loginAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginAppBarTitle;

  /// No description provided for @notRegistered.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get notRegistered;

  /// No description provided for @registerLink.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get registerLink;

  /// No description provided for @alreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'Already registered?'**
  String get alreadyRegistered;

  /// No description provided for @loginWithEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email'**
  String get loginWithEmail;

  /// No description provided for @loginWithPhone.
  ///
  /// In en, this message translates to:
  /// **'Sign in with phone'**
  String get loginWithPhone;

  /// No description provided for @phoneLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with phone'**
  String get phoneLoginTitle;

  /// No description provided for @phoneLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to your phone'**
  String get phoneLoginSubtitle;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendCode;

  /// No description provided for @phoneVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone Verification'**
  String get phoneVerificationTitle;

  /// No description provided for @phoneVerificationMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code sent to {phoneNumber}:'**
  String phoneVerificationMessage(String phoneNumber);

  /// No description provided for @newCodeSent.
  ///
  /// In en, this message translates to:
  /// **'New code sent'**
  String get newCodeSent;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @sendingCode.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sendingCode;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @otpError.
  ///
  /// In en, this message translates to:
  /// **'Verification code is incorrect'**
  String get otpError;

  /// No description provided for @otpExpired.
  ///
  /// In en, this message translates to:
  /// **'Verification code expired. Please request a new code.'**
  String get otpExpired;

  /// No description provided for @otpInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code'**
  String get otpInvalid;

  /// No description provided for @enter6DigitCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 6-digit code'**
  String get enter6DigitCode;

  /// No description provided for @emailLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email'**
  String get emailLoginTitle;

  /// No description provided for @emailOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailOnlyLabel;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @searchCountry.
  ///
  /// In en, this message translates to:
  /// **'Search country...'**
  String get searchCountry;

  /// No description provided for @snackRegisterStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting sign up...'**
  String get snackRegisterStarting;

  /// No description provided for @snackPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get snackPhone;

  /// No description provided for @snackSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in...'**
  String get snackSigningIn;

  /// No description provided for @snackEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get snackEmail;

  /// No description provided for @validationFullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full name is required'**
  String get validationFullNameRequired;

  /// No description provided for @validationEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get validationEmailRequired;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get validationEmailInvalid;

  /// No description provided for @validationPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get validationPhoneRequired;

  /// No description provided for @validationPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get validationPasswordRequired;

  /// No description provided for @validationPasswordMin.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get validationPasswordMin;

  /// No description provided for @validationConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get validationConfirmPasswordRequired;

  /// No description provided for @validationPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationPasswordMismatch;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @dailyQuota.
  ///
  /// In en, this message translates to:
  /// **'Daily Usage Quota'**
  String get dailyQuota;

  /// No description provided for @quotaRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get quotaRemaining;

  /// No description provided for @quotaUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get quotaUsed;

  /// No description provided for @proMember.
  ///
  /// In en, this message translates to:
  /// **'Pro Member'**
  String get proMember;

  /// No description provided for @freeMember.
  ///
  /// In en, this message translates to:
  /// **'Free Member'**
  String get freeMember;

  /// No description provided for @upgradeToPro.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get upgradeToPro;

  /// No description provided for @askQuestion.
  ///
  /// In en, this message translates to:
  /// **'Ask Question'**
  String get askQuestion;

  /// No description provided for @myQuestions.
  ///
  /// In en, this message translates to:
  /// **'My Questions'**
  String get myQuestions;

  /// No description provided for @reportError.
  ///
  /// In en, this message translates to:
  /// **'Report Error'**
  String get reportError;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirm;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading data'**
  String get errorLoadingData;

  /// No description provided for @errorPhoneCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while checking the phone number. Please try again.'**
  String get errorPhoneCheckFailed;

  /// No description provided for @errorPhoneNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'This phone number is not registered. Please sign up first.'**
  String get errorPhoneNotRegistered;

  /// No description provided for @errorEmailNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'This email address is not registered. Please sign up first.'**
  String get errorEmailNotRegistered;

  /// No description provided for @errorEmailAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This email address is already registered. Please sign in.'**
  String get errorEmailAlreadyRegistered;

  /// No description provided for @errorPhoneAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already registered. Please sign in.'**
  String get errorPhoneAlreadyRegistered;

  /// No description provided for @errorCodeNotSent.
  ///
  /// In en, this message translates to:
  /// **'Code could not be sent: {error}'**
  String errorCodeNotSent(String error);

  /// No description provided for @errorEmailEmpty.
  ///
  /// In en, this message translates to:
  /// **'Email address cannot be empty'**
  String get errorEmailEmpty;

  /// No description provided for @errorRegistrationIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Registration completed but some information could not be saved: {error}'**
  String errorRegistrationIncomplete(String error);

  /// No description provided for @successLogin.
  ///
  /// In en, this message translates to:
  /// **'Login successful!'**
  String get successLogin;

  /// No description provided for @errorPurchaseUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Purchase is currently unavailable'**
  String get errorPurchaseUnavailable;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorGeneric(String error);

  /// No description provided for @errorLogoutFailed.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while logging out: {error}'**
  String errorLogoutFailed(String error);

  /// No description provided for @upgradeToProMarket.
  ///
  /// In en, this message translates to:
  /// **'Go to Market page for Pro membership'**
  String get upgradeToProMarket;

  /// No description provided for @profileEditComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Profile editing coming soon'**
  String get profileEditComingSoon;

  /// No description provided for @notificationSettingsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Notification settings coming soon'**
  String get notificationSettingsComingSoon;

  /// No description provided for @securitySettingsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Security settings coming soon'**
  String get securitySettingsComingSoon;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// No description provided for @sendCreditToFriend.
  ///
  /// In en, this message translates to:
  /// **'Send credit to friend feature coming soon'**
  String get sendCreditToFriend;

  /// No description provided for @sendCredit.
  ///
  /// In en, this message translates to:
  /// **'Send Credit'**
  String get sendCredit;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get congratulations;

  /// No description provided for @creditsAddedToAccount.
  ///
  /// In en, this message translates to:
  /// **'{credits} Credits Added to Your Account'**
  String creditsAddedToAccount(int credits);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @detailedStatsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Detailed usage statistics coming soon'**
  String get detailedStatsComingSoon;

  /// No description provided for @proMembershipComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Pro membership coming soon'**
  String get proMembershipComingSoon;

  /// No description provided for @retentionDetailsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Retention details coming soon'**
  String get retentionDetailsComingSoon;

  /// No description provided for @productivityDetailsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Productivity details coming soon'**
  String get productivityDetailsComingSoon;

  /// No description provided for @opening.
  ///
  /// In en, this message translates to:
  /// **'Opening {title}...'**
  String opening(String title);

  /// No description provided for @remainingCredits.
  ///
  /// In en, this message translates to:
  /// **'Remaining Credits'**
  String get remainingCredits;

  /// No description provided for @scanQuestionNow.
  ///
  /// In en, this message translates to:
  /// **'Scan a question now'**
  String get scanQuestionNow;

  /// No description provided for @dailyQuestionGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily 2 Question Goal: {used}/{total}'**
  String dailyQuestionGoal(int used, int total);

  /// No description provided for @todayUsage.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Usage'**
  String get todayUsage;

  /// No description provided for @retention.
  ///
  /// In en, this message translates to:
  /// **'Retention'**
  String get retention;

  /// No description provided for @productivity.
  ///
  /// In en, this message translates to:
  /// **'Productivity'**
  String get productivity;

  /// No description provided for @dailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get dailyGoal;

  /// No description provided for @clubs.
  ///
  /// In en, this message translates to:
  /// **'Clubs'**
  String get clubs;

  /// No description provided for @market.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get market;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @bahamutWorld.
  ///
  /// In en, this message translates to:
  /// **'Bahamut World'**
  String get bahamutWorld;

  /// No description provided for @todayWhichLesson.
  ///
  /// In en, this message translates to:
  /// **'Which lesson are we tackling today?'**
  String get todayWhichLesson;

  /// No description provided for @chatGreetingSubtitlePart1.
  ///
  /// In en, this message translates to:
  /// **'Send a photo of your question'**
  String get chatGreetingSubtitlePart1;

  /// No description provided for @chatGreetingSubtitlePart2.
  ///
  /// In en, this message translates to:
  /// **'let\'s solve it right away.'**
  String get chatGreetingSubtitlePart2;

  /// No description provided for @errorFileNotFound.
  ///
  /// In en, this message translates to:
  /// **'Selected file not found'**
  String get errorFileNotFound;

  /// No description provided for @bahamutMember.
  ///
  /// In en, this message translates to:
  /// **'Bahamut Member'**
  String get bahamutMember;

  /// No description provided for @proMembershipActive.
  ///
  /// In en, this message translates to:
  /// **'Pro Membership Active'**
  String get proMembershipActive;

  /// No description provided for @freeMembership.
  ///
  /// In en, this message translates to:
  /// **'Free Membership'**
  String get freeMembership;

  /// No description provided for @upgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get upgrade;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @myPurchases.
  ///
  /// In en, this message translates to:
  /// **'My Purchases'**
  String get myPurchases;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// No description provided for @editProfileInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile Information'**
  String get editProfileInfo;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @restorePurchasesDescription.
  ///
  /// In en, this message translates to:
  /// **'If you have deleted and reinstalled the application, press this button to restore your purchases.'**
  String get restorePurchasesDescription;

  /// No description provided for @noPurchasesYet.
  ///
  /// In en, this message translates to:
  /// **'No purchases yet'**
  String get noPurchasesYet;

  /// No description provided for @creditPackages.
  ///
  /// In en, this message translates to:
  /// **'Credit Packages'**
  String get creditPackages;

  /// No description provided for @sendCreditToFriendTitle.
  ///
  /// In en, this message translates to:
  /// **'Send Credit to Friend'**
  String get sendCreditToFriendTitle;

  /// No description provided for @sendCreditToFriendDescription.
  ///
  /// In en, this message translates to:
  /// **'Send credit to your friend'**
  String get sendCreditToFriendDescription;

  /// No description provided for @sendCreditToFriendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gift credits to your loved ones'**
  String get sendCreditToFriendSubtitle;

  /// No description provided for @purchasesRestored.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored'**
  String get purchasesRestored;

  /// No description provided for @solveQuestion.
  ///
  /// In en, this message translates to:
  /// **'Solve Question'**
  String get solveQuestion;

  /// No description provided for @chatGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello! 👋'**
  String get chatGreeting;

  /// No description provided for @chatGreetingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send a photo of your question,\nI\'ll explain the solution to you'**
  String get chatGreetingSubtitle;

  /// No description provided for @receivingQuestion.
  ///
  /// In en, this message translates to:
  /// **'Receiving your question...'**
  String get receivingQuestion;

  /// No description provided for @solvingQuestion.
  ///
  /// In en, this message translates to:
  /// **'Solving your question...'**
  String get solvingQuestion;

  /// No description provided for @errorPhotoSelectionFailed.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while selecting photo: {error}'**
  String errorPhotoSelectionFailed(String error);

  /// No description provided for @photoInputPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Question or photo...'**
  String get photoInputPlaceholder;

  /// No description provided for @selectFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Select from gallery'**
  String get selectFromGallery;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @errorConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection error. Please check your internet connection.'**
  String get errorConnectionFailed;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'Timeout. Please try again.'**
  String get errorTimeout;

  /// No description provided for @errorFunctionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Function not found. Please try again later.'**
  String get errorFunctionNotFound;

  /// No description provided for @errorSolvingQuestion.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while solving the question'**
  String get errorSolvingQuestion;

  /// No description provided for @photoSelected.
  ///
  /// In en, this message translates to:
  /// **'Photo selected'**
  String get photoSelected;

  /// No description provided for @pressSendToSend.
  ///
  /// In en, this message translates to:
  /// **'Press the send button to send'**
  String get pressSendToSend;

  /// No description provided for @cropPhoto.
  ///
  /// In en, this message translates to:
  /// **'Crop Photo'**
  String get cropPhoto;

  /// No description provided for @errorReportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Error report sent. Thank you!'**
  String get errorReportSuccess;

  /// No description provided for @errorReportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send error report'**
  String get errorReportFailed;

  /// No description provided for @aiWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'Bahamut may make mistakes, please check the answers.'**
  String get aiWarningMessage;

  /// No description provided for @giftNote.
  ///
  /// In en, this message translates to:
  /// **'This package is for gifts only. The buyer cannot use it.'**
  String get giftNote;

  /// No description provided for @giftNoteShort.
  ///
  /// In en, this message translates to:
  /// **'Gift only'**
  String get giftNoteShort;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @accountInfo.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInfo;

  /// No description provided for @accountInfoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your phone and email address'**
  String get accountInfoSubtitle;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get faq;

  /// No description provided for @changeName.
  ///
  /// In en, this message translates to:
  /// **'Change Name'**
  String get changeName;

  /// No description provided for @newName.
  ///
  /// In en, this message translates to:
  /// **'New name'**
  String get newName;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @accountInformation.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInformation;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @notSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get notSpecified;

  /// No description provided for @verifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Verify Email'**
  String get verifyEmail;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @privacyPolicyText.
  ///
  /// In en, this message translates to:
  /// **'Bahamut values your privacy. Images you send are processed only for solving questions and are never shared with third parties. All your data is stored securely.'**
  String get privacyPolicyText;

  /// No description provided for @privacyPolicyComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Detailed privacy policy will be added soon.'**
  String get privacyPolicyComingSoon;

  /// No description provided for @termsOfServiceText.
  ///
  /// In en, this message translates to:
  /// **'By using Bahamut, you agree to these terms. The application is for educational purposes and designed to help with your academic work.'**
  String get termsOfServiceText;

  /// No description provided for @termsOfServiceComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Detailed terms of service will be added soon.'**
  String get termsOfServiceComingSoon;

  /// No description provided for @themeSettingsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Theme settings will be added soon'**
  String get themeSettingsComingSoon;

  /// No description provided for @emailVerificationComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Email verification feature will be added soon'**
  String get emailVerificationComingSoon;

  /// No description provided for @welcomeGreeting.
  ///
  /// In en, this message translates to:
  /// **'WELCOME,'**
  String get welcomeGreeting;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM'**
  String get premium;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @gift.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get gift;

  /// No description provided for @giftNow.
  ///
  /// In en, this message translates to:
  /// **'Gift Now'**
  String get giftNow;

  /// No description provided for @giftDescription.
  ///
  /// In en, this message translates to:
  /// **'Share education, celebrate success!'**
  String get giftDescription;

  /// No description provided for @giftSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send a gift right away so your friends can solve the questions they\'re stuck on.'**
  String get giftSubtitle;

  /// No description provided for @recentActivities.
  ///
  /// In en, this message translates to:
  /// **'Recent Activities'**
  String get recentActivities;

  /// No description provided for @noActivitiesYet.
  ///
  /// In en, this message translates to:
  /// **'No activities yet'**
  String get noActivitiesYet;

  /// No description provided for @dailyProgress.
  ///
  /// In en, this message translates to:
  /// **'Daily Progress'**
  String get dailyProgress;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goal;

  /// No description provided for @solved.
  ///
  /// In en, this message translates to:
  /// **'Solved'**
  String get solved;

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// No description provided for @questions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get questions;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal:'**
  String get personal;

  /// No description provided for @giftLabel.
  ///
  /// In en, this message translates to:
  /// **'Gift:'**
  String get giftLabel;

  /// No description provided for @totalQuestions.
  ///
  /// In en, this message translates to:
  /// **'Total: {count} questions'**
  String totalQuestions(int count);

  /// No description provided for @openCameraAndScan.
  ///
  /// In en, this message translates to:
  /// **'Open your camera and scan your question'**
  String get openCameraAndScan;

  /// No description provided for @giftDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get giftDialogTitle;

  /// No description provided for @giftDialogDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your friend\'s phone number or ID and select a gift package'**
  String get giftDialogDescription;

  /// No description provided for @id.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get id;

  /// No description provided for @selectPackage.
  ///
  /// In en, this message translates to:
  /// **'Select Package'**
  String get selectPackage;

  /// No description provided for @enterPhoneOrId.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number or ID'**
  String get enterPhoneOrId;

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'This phone number/ID is not registered'**
  String get userNotFound;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmGiftMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to gift \"{product}\" to \"{name}\" with phone number/ID \"{identifier}\"?'**
  String confirmGiftMessage(String identifier, String name, String product);

  /// No description provided for @yesGift.
  ///
  /// In en, this message translates to:
  /// **'Yes, Gift'**
  String get yesGift;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @todayQuestionsProgress.
  ///
  /// In en, this message translates to:
  /// **'You asked {used} questions today. You can ask {remaining} more questions to reach your goal.'**
  String todayQuestionsProgress(int used, int remaining);

  /// No description provided for @todayGoalReached.
  ///
  /// In en, this message translates to:
  /// **'You asked {used} questions today. You\'ve reached your daily goal! 🎉'**
  String todayGoalReached(int used);

  /// No description provided for @unlimitedQuestionsPro.
  ///
  /// In en, this message translates to:
  /// **'You can ask unlimited questions thanks to your Pro membership'**
  String get unlimitedQuestionsPro;

  /// No description provided for @quotaFullPro.
  ///
  /// In en, this message translates to:
  /// **'Quota is full. You can ask unlimited questions with Pro membership.'**
  String get quotaFullPro;

  /// No description provided for @noGiftPackagesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No gift packages available yet'**
  String get noGiftPackagesAvailable;

  /// No description provided for @userNotFoundByPhone.
  ///
  /// In en, this message translates to:
  /// **'No user found registered with this phone number'**
  String get userNotFoundByPhone;

  /// No description provided for @userNotFoundById.
  ///
  /// In en, this message translates to:
  /// **'No user found registered with this ID'**
  String get userNotFoundById;

  /// No description provided for @noProductsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No products available at the moment'**
  String get noProductsAvailable;

  /// No description provided for @mostPopular.
  ///
  /// In en, this message translates to:
  /// **'Most popular'**
  String get mostPopular;

  /// No description provided for @bestValue.
  ///
  /// In en, this message translates to:
  /// **'Best value'**
  String get bestValue;

  /// No description provided for @mostCredits.
  ///
  /// In en, this message translates to:
  /// **'Most credits'**
  String get mostCredits;

  /// No description provided for @dailyLimitQuestions.
  ///
  /// In en, this message translates to:
  /// **'Daily limit: {limit} questions'**
  String dailyLimitQuestions(int limit);

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @errorProductInfoFailed.
  ///
  /// In en, this message translates to:
  /// **'Product information could not be loaded. Please try again.'**
  String get errorProductInfoFailed;

  /// No description provided for @productPurchased.
  ///
  /// In en, this message translates to:
  /// **'{productName} purchased!'**
  String productPurchased(String productName);

  /// No description provided for @creditsAdded.
  ///
  /// In en, this message translates to:
  /// **'+{amount} credits added'**
  String creditsAdded(int amount);

  /// No description provided for @friendPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Friend\'s Phone Number'**
  String get friendPhoneNumber;

  /// No description provided for @friendId.
  ///
  /// In en, this message translates to:
  /// **'Friend\'s ID'**
  String get friendId;

  /// No description provided for @userIdHint.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userIdHint;

  /// No description provided for @phoneNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter phone number'**
  String get phoneNumberRequired;

  /// No description provided for @idRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter ID'**
  String get idRequired;

  /// No description provided for @credits.
  ///
  /// In en, this message translates to:
  /// **'credits'**
  String get credits;

  /// No description provided for @photoQualityWarning.
  ///
  /// In en, this message translates to:
  /// **'Please ensure the photo is clear and the text is readable before sending.'**
  String get photoQualityWarning;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete My Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'We hope you\'re not here to delete your account 😔'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'If you have any issues, you can send a support request from within the app or email us at huseyinnkc@gmail.com.'**
  String get deleteAccountMessage;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get deleteAccountCancel;

  /// No description provided for @deleteAccountConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Yes, delete my account'**
  String get deleteAccountConfirmButton;

  /// No description provided for @deleteAccountSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted. We\'d love to see you again.'**
  String get deleteAccountSuccess;

  /// No description provided for @deleteAccountError.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while deleting the account'**
  String get deleteAccountError;

  /// No description provided for @deleteAccountNoSession.
  ///
  /// In en, this message translates to:
  /// **'User session not found. Please sign in again.'**
  String get deleteAccountNoSession;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @referralId.
  ///
  /// In en, this message translates to:
  /// **'Referral ID'**
  String get referralId;

  /// No description provided for @referralIdHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your friend\'s ID'**
  String get referralIdHint;

  /// No description provided for @referralIdInfo.
  ///
  /// In en, this message translates to:
  /// **'If you enter a referral ID, your friend will earn 2 credits!'**
  String get referralIdInfo;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcomeTitle;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Thank you for joining the Bahamut family!'**
  String get welcomeMessage;

  /// No description provided for @deleteAccountCountdown.
  ///
  /// In en, this message translates to:
  /// **'Wait'**
  String get deleteAccountCountdown;

  /// No description provided for @termsAcceptancePrefix.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Privacy Policy and Terms of Service.'**
  String get termsAcceptancePrefix;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @privacyPolicyAndTerms.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy and Terms of Service'**
  String get privacyPolicyAndTerms;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign In with Google'**
  String get signInWithGoogle;

  /// No description provided for @signUpWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign Up with Google'**
  String get signUpWithGoogle;

  /// No description provided for @termsAcceptanceForRegister.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Privacy Policy and Terms of Service.'**
  String get termsAcceptanceForRegister;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @accountNotFound.
  ///
  /// In en, this message translates to:
  /// **'Account not found. Please register first.'**
  String get accountNotFound;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Theme updated'**
  String get themeUpdated;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone'**
  String get deleteAccountWarning;

  /// No description provided for @noCreditsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Question Rights Left'**
  String get noCreditsTitle;

  /// No description provided for @noCreditsMessage.
  ///
  /// In en, this message translates to:
  /// **'You have no question rights left, you can check out our advantageous packages from the market if you want.'**
  String get noCreditsMessage;

  /// No description provided for @goToMarket.
  ///
  /// In en, this message translates to:
  /// **'Go to Market'**
  String get goToMarket;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'tr',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
