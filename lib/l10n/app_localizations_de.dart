// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Intelligente Lösungen';

  @override
  String get registerAppBarTitle => 'Registrieren';

  @override
  String get registerTitle => 'Konto erstellen';

  @override
  String get registerSubtitle => 'Tritt Bahamut bei und löse deine Fragen';

  @override
  String get fullNameLabel => 'Vollständiger Name';

  @override
  String get fullNameHint => 'Vor- und Nachname';

  @override
  String get emailLabel => 'E-Mail-Adresse';

  @override
  String get emailHint => 'beispiel@domain.com';

  @override
  String get phoneLabel => 'Telefonnummer';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get passwordHint => 'Passwort eingeben';

  @override
  String get confirmPasswordLabel => 'Passwort bestätigen';

  @override
  String get confirmPasswordHint => 'Passwort erneut eingeben';

  @override
  String get registerButton => 'Registrieren';

  @override
  String get or => 'oder';

  @override
  String get loginTitle => 'Willkommen';

  @override
  String get loginSubtitle => 'Bei Bahamut anmelden';

  @override
  String get loginAppBarTitle => 'Anmelden';

  @override
  String get notRegistered => 'Haben Sie kein Konto?';

  @override
  String get registerLink => 'Registrieren';

  @override
  String get alreadyRegistered => 'Schon registriert?';

  @override
  String get loginWithEmail => 'Mit E-Mail anmelden';

  @override
  String get loginWithPhone => 'Mit Telefon anmelden';

  @override
  String get phoneLoginTitle => 'Mit Telefon anmelden';

  @override
  String get phoneLoginSubtitle =>
      'Geben Sie den an Ihr Telefon gesendeten Code ein';

  @override
  String get sendCode => 'Code senden';

  @override
  String get phoneVerificationTitle => 'Telefonverifizierung';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Geben Sie den an $phoneNumber gesendeten Verifizierungscode ein:';
  }

  @override
  String get newCodeSent => 'Neuer Code gesendet';

  @override
  String get resendCode => 'Code erneut senden';

  @override
  String get sendingCode => 'Wird gesendet...';

  @override
  String get verify => 'Verifizieren';

  @override
  String get otpError => 'Verifizierungscode ist falsch';

  @override
  String get otpExpired =>
      'Verifizierungscode abgelaufen. Bitte fordern Sie einen neuen Code an.';

  @override
  String get otpInvalid => 'Ungültiger Verifizierungscode';

  @override
  String get enter6DigitCode => 'Bitte geben Sie den 6-stelligen Code ein';

  @override
  String get emailLoginTitle => 'Mit E-Mail anmelden';

  @override
  String get emailOnlyLabel => 'E-Mail';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get signIn => 'Anmelden';

  @override
  String get searchCountry => 'Land suchen...';

  @override
  String get snackRegisterStarting => 'Registrierung wird gestartet...';

  @override
  String get snackPhone => 'Telefon';

  @override
  String get snackSigningIn => 'Anmeldung läuft...';

  @override
  String get snackEmail => 'E-Mail';

  @override
  String get validationFullNameRequired =>
      'Vollständiger Name ist erforderlich';

  @override
  String get validationEmailRequired => 'E-Mail ist erforderlich';

  @override
  String get validationEmailInvalid => 'Gültige E-Mail eingeben';

  @override
  String get validationPhoneRequired => 'Telefonnummer ist erforderlich';

  @override
  String get validationPasswordRequired => 'Passwort ist erforderlich';

  @override
  String get validationPasswordMin =>
      'Passwort muss mindestens 6 Zeichen lang sein';

  @override
  String get validationConfirmPasswordRequired => 'Bitte Passwort bestätigen';

  @override
  String get validationPasswordMismatch => 'Passwörter stimmen nicht überein';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get welcomeBack => 'Willkommen zurück';

  @override
  String get dailyQuota => 'Tägliches Nutzungskontingent';

  @override
  String get quotaRemaining => 'Verbleibend';

  @override
  String get quotaUsed => 'Verwendet';

  @override
  String get proMember => 'Pro-Mitglied';

  @override
  String get freeMember => 'Kostenloses Mitglied';

  @override
  String get upgradeToPro => 'Auf Pro upgraden';

  @override
  String get askQuestion => 'Frage stellen';

  @override
  String get myQuestions => 'Meine Fragen';

  @override
  String get reportError => 'Fehler melden';

  @override
  String get support => 'Support';

  @override
  String get settings => 'Einstellungen';

  @override
  String get logout => 'Abmelden';

  @override
  String get logoutConfirm => 'Möchten Sie sich wirklich abmelden?';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get errorLoadingData =>
      'Beim Laden der Daten ist ein Fehler aufgetreten';

  @override
  String get errorPhoneCheckFailed =>
      'Beim Überprüfen der Telefonnummer ist ein Fehler aufgetreten. Bitte versuchen Sie es erneut.';

  @override
  String get errorPhoneNotRegistered =>
      'Diese Telefonnummer ist nicht registriert. Bitte registrieren Sie sich zuerst.';

  @override
  String get errorEmailNotRegistered =>
      'Diese E-Mail-Adresse ist nicht registriert. Bitte registrieren Sie sich zuerst.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Diese E-Mail-Adresse ist bereits registriert. Bitte melden Sie sich an.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Diese Telefonnummer ist bereits registriert. Bitte melden Sie sich an.';

  @override
  String errorCodeNotSent(String error) {
    return 'Code konnte nicht gesendet werden: $error';
  }

  @override
  String get errorEmailEmpty => 'E-Mail-Adresse darf nicht leer sein';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Registrierung abgeschlossen, aber einige Informationen konnten nicht gespeichert werden: $error';
  }

  @override
  String get successLogin => 'Anmeldung erfolgreich!';

  @override
  String get errorPurchaseUnavailable => 'Kauf ist derzeit nicht verfügbar';

  @override
  String errorGeneric(String error) {
    return 'Fehler: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Beim Abmelden ist ein Fehler aufgetreten: $error';
  }

  @override
  String get upgradeToProMarket =>
      'Gehen Sie zur Marktseite für Pro-Mitgliedschaft';

  @override
  String get profileEditComingSoon => 'Profilbearbeitung kommt bald';

  @override
  String get notificationSettingsComingSoon =>
      'Benachrichtigungseinstellungen kommen bald';

  @override
  String get securitySettingsComingSoon =>
      'Sicherheitseinstellungen kommen bald';

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get sendCreditToFriend =>
      'Kredit an Freund senden Funktion kommt bald';

  @override
  String get sendCredit => 'Kredit senden';

  @override
  String get buy => 'Kaufen';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'Glückwunsch!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Credits zu Ihrem Konto hinzugefügt';
  }

  @override
  String get retry => 'Wiederholen';

  @override
  String get detailedStatsComingSoon =>
      'Detaillierte Nutzungsstatistiken kommen bald';

  @override
  String get proMembershipComingSoon => 'Pro-Mitgliedschaft kommt bald';

  @override
  String get retentionDetailsComingSoon => 'Retention-Details kommen bald';

  @override
  String get productivityDetailsComingSoon =>
      'Produktivitätsdetails kommen bald';

  @override
  String opening(String title) {
    return '$title wird geöffnet...';
  }

  @override
  String get remainingCredits => 'Verbleibende Credits';

  @override
  String get scanQuestionNow => 'Jetzt eine Frage scannen';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Tägliches Ziel von 2 Fragen: $used/$total';
  }

  @override
  String get todayUsage => 'Heutige Nutzung';

  @override
  String get retention => 'Retention';

  @override
  String get productivity => 'Produktivität';

  @override
  String get dailyGoal => 'Tägliches Ziel';

  @override
  String get clubs => 'Clubs';

  @override
  String get market => 'Markt';

  @override
  String get profile => 'Profil';

  @override
  String get home => 'Startseite';

  @override
  String get bahamutWorld => 'Bahamut Welt';

  @override
  String get todayWhichLesson => 'Welche Lektion nehmen wir heute in Angriff?';

  @override
  String get chatGreetingSubtitlePart1 => 'Sende ein Foto deiner Frage';

  @override
  String get chatGreetingSubtitlePart2 => 'lassen Sie uns es sofort lösen.';

  @override
  String get errorFileNotFound => 'Ausgewählte Datei nicht gefunden';

  @override
  String get bahamutMember => 'Bahamut-Mitglied';

  @override
  String get proMembershipActive => 'Pro-Mitgliedschaft aktiv';

  @override
  String get freeMembership => 'Kostenlose Mitgliedschaft';

  @override
  String get upgrade => 'Upgraden';

  @override
  String get account => 'Konto';

  @override
  String get myPurchases => 'Meine Käufe';

  @override
  String get accountSettings => 'Kontoeinstellungen';

  @override
  String get editProfileInfo => 'Profilinformationen bearbeiten';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get security => 'Sicherheit';

  @override
  String get restorePurchasesDescription =>
      'Wenn Sie die Anwendung gelöscht und neu installiert haben, drücken Sie diese Schaltfläche, um Ihre Käufe wiederherzustellen.';

  @override
  String get noPurchasesYet => 'Noch keine Käufe';

  @override
  String get creditPackages => 'Kreditpakete';

  @override
  String get sendCreditToFriendTitle => 'Kredit an Freund senden';

  @override
  String get sendCreditToFriendDescription =>
      'Senden Sie Kredit an Ihren Freund';

  @override
  String get sendCreditToFriendSubtitle =>
      'Verschenken Sie Credits an Ihre Liebsten';

  @override
  String get purchasesRestored => 'Käufe wiederhergestellt';

  @override
  String get solveQuestion => 'Frage lösen';

  @override
  String get chatGreeting => 'Hallo! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Senden Sie ein Foto Ihrer Frage,\nich erkläre Ihnen die Lösung';

  @override
  String get receivingQuestion => 'Ihre Frage wird empfangen...';

  @override
  String get solvingQuestion => 'Ihre Frage wird gelöst...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Fehler beim Auswählen des Fotos: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Verwenden Sie die Schaltflächen oben, um ein Foto zu senden';

  @override
  String get selectFromGallery => 'Aus Galerie auswählen';

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get errorConnectionFailed =>
      'Verbindungsfehler. Bitte überprüfen Sie Ihre Internetverbindung.';

  @override
  String get errorTimeout =>
      'Zeitüberschreitung. Bitte versuchen Sie es erneut.';

  @override
  String get errorFunctionNotFound =>
      'Funktion nicht gefunden. Bitte versuchen Sie es später erneut.';

  @override
  String get errorSolvingQuestion =>
      'Beim Lösen der Frage ist ein Fehler aufgetreten';

  @override
  String get photoSelected => 'Foto ausgewählt';

  @override
  String get pressSendToSend => 'Drücken Sie die Senden-Taste zum Senden';

  @override
  String get cropPhoto => 'Foto zuschneiden';

  @override
  String get errorReportSuccess => 'Fehlerbericht gesendet. Vielen Dank!';

  @override
  String get errorReportFailed => 'Fehlerbericht konnte nicht gesendet werden';

  @override
  String get aiWarningMessage =>
      'Bahamut kann Fehler machen, bitte überprüfen Sie die Antworten.';

  @override
  String get giftNote =>
      'Dieses Paket ist nur für Geschenke. Der Käufer kann es nicht verwenden.';

  @override
  String get giftNoteShort => 'Nur Geschenk';

  @override
  String get language => 'Sprache';

  @override
  String get theme => 'Thema';

  @override
  String get accountInfo => 'Kontoinformationen';

  @override
  String get accountInfoSubtitle =>
      'Bestätigen Sie Ihre Telefonnummer und E-Mail-Adresse';

  @override
  String get privacy => 'Datenschutz';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get faq => 'Häufig gestellte Fragen';

  @override
  String get changeName => 'Namen ändern';

  @override
  String get newName => 'Neuer Name';

  @override
  String get save => 'Speichern';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get accountInformation => 'Kontoinformationen';

  @override
  String get email => 'E-Mail';

  @override
  String get phone => 'Telefon';

  @override
  String get notSpecified => 'Nicht angegeben';

  @override
  String get verifyEmail => 'E-Mail bestätigen';

  @override
  String get close => 'Schließen';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get privacyPolicyText =>
      'Bahamut schätzt Ihre Privatsphäre. Die von Ihnen gesendeten Bilder werden nur zur Beantwortung von Fragen verarbeitet und niemals an Dritte weitergegeben. Alle Ihre Daten werden sicher gespeichert.';

  @override
  String get privacyPolicyComingSoon =>
      'Detaillierte Datenschutzrichtlinie wird bald hinzugefügt.';

  @override
  String get termsOfServiceText =>
      'Durch die Nutzung von Bahamut stimmen Sie diesen Bedingungen zu. Die Anwendung dient Bildungszwecken und wurde entwickelt, um Ihnen bei Ihrer akademischen Arbeit zu helfen.';

  @override
  String get termsOfServiceComingSoon =>
      'Detaillierte Nutzungsbedingungen werden bald hinzugefügt.';

  @override
  String get themeSettingsComingSoon =>
      'Theme-Einstellungen werden bald hinzugefügt';

  @override
  String get emailVerificationComingSoon =>
      'E-Mail-Bestätigungsfunktion wird bald hinzugefügt';

  @override
  String get welcomeGreeting => 'WILLKOMMEN,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Alle anzeigen';

  @override
  String get gift => 'Geschenk';

  @override
  String get giftNow => 'Jetzt schenken';

  @override
  String get giftDescription => 'Bildung teilen, Erfolg feiern!';

  @override
  String get giftSubtitle =>
      'Sende sofort ein Geschenk, damit deine Freunde die Fragen lösen können, bei denen sie feststecken.';

  @override
  String get recentActivities => 'Letzte Aktivitäten';

  @override
  String get noActivitiesYet => 'Noch keine Aktivitäten';

  @override
  String get dailyProgress => 'Täglicher Fortschritt';

  @override
  String get today => 'Heute';

  @override
  String get goal => 'Ziel';

  @override
  String get solved => 'Gelöst';

  @override
  String get remaining => 'Verbleibend';

  @override
  String get questions => 'Fragen';

  @override
  String get personal => 'Persönlich:';

  @override
  String get giftLabel => 'Geschenk:';

  @override
  String totalQuestions(int count) {
    return 'Gesamt: $count Fragen';
  }

  @override
  String get openCameraAndScan =>
      'Öffnen Sie Ihre Kamera und scannen Sie Ihre Frage';

  @override
  String get giftDialogTitle => 'Geschenk';

  @override
  String get giftDialogDescription =>
      'Geben Sie die Telefonnummer oder ID Ihres Freundes ein und wählen Sie ein Geschenkpaket';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Paket auswählen';

  @override
  String get enterPhoneOrId => 'Telefonnummer oder ID eingeben';

  @override
  String get userNotFound => 'Diese Telefonnummer/ID ist nicht registriert';

  @override
  String get confirm => 'Bestätigen';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Möchten Sie \"$product\" wirklich an \"$name\" mit Telefonnummer/ID \"$identifier\" schenken?';
  }

  @override
  String get yesGift => 'Ja, schenken';

  @override
  String get user => 'Benutzer';

  @override
  String get level => 'Level';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Sie haben heute $used Fragen gestellt. Sie können noch $remaining Fragen stellen, um Ihr Ziel zu erreichen.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Sie haben heute $used Fragen gestellt. Sie haben Ihr Tagesziel erreicht! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Sie können dank Ihrer Pro-Mitgliedschaft unbegrenzt Fragen stellen';

  @override
  String get quotaFullPro =>
      'Kontingent ist voll. Sie können mit Pro-Mitgliedschaft unbegrenzt Fragen stellen.';

  @override
  String get noGiftPackagesAvailable => 'Noch keine Geschenkpakete verfügbar';

  @override
  String get userNotFoundByPhone =>
      'Kein Benutzer mit dieser Telefonnummer gefunden';

  @override
  String get userNotFoundById => 'Kein Benutzer mit dieser ID gefunden';

  @override
  String get noProductsAvailable => 'Derzeit keine Produkte verfügbar';

  @override
  String get mostPopular => 'Am beliebtesten';

  @override
  String get bestValue => 'Bester Wert';

  @override
  String get mostCredits => 'Meiste Credits';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Tageslimit: $limit Fragen';
  }

  @override
  String get priority => 'Priorität';

  @override
  String get errorProductInfoFailed =>
      'Produktinformationen konnten nicht geladen werden. Bitte versuchen Sie es erneut.';

  @override
  String productPurchased(String productName) {
    return '$productName gekauft!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount Credits hinzugefügt';
  }

  @override
  String get friendPhoneNumber => 'Telefonnummer des Freundes';

  @override
  String get friendId => 'ID des Freundes';

  @override
  String get userIdHint => 'Benutzer-ID';

  @override
  String get phoneNumberRequired => 'Bitte geben Sie die Telefonnummer ein';

  @override
  String get idRequired => 'Bitte geben Sie die ID ein';

  @override
  String get credits => 'Credits';

  @override
  String get photoQualityWarning =>
      'Bitte stellen Sie sicher, dass das Foto klar ist und der Text lesbar ist, bevor Sie es senden.';

  @override
  String get deleteAccount => 'Mein Konto löschen';

  @override
  String get deleteAccountTitle =>
      'Wir hoffen, Sie sind nicht hier, um Ihr Konto zu löschen 😔';

  @override
  String get deleteAccountMessage =>
      'Wenn Sie Probleme haben, können Sie eine Support-Anfrage über die App senden oder uns eine E-Mail an huseyinnkc@gmail.com senden.';

  @override
  String get deleteAccountConfirm =>
      'Sind Sie sicher, dass Sie Ihr Konto löschen möchten?';

  @override
  String get deleteAccountCancel => 'Abbrechen';

  @override
  String get deleteAccountConfirmButton => 'Ja, mein Konto löschen';

  @override
  String get deleteAccountSuccess =>
      'Ihr Konto wurde gelöscht. Wir würden Sie gerne wieder sehen.';

  @override
  String get deleteAccountError =>
      'Beim Löschen des Kontos ist ein Fehler aufgetreten';

  @override
  String get deleteAccountNoSession =>
      'Benutzersitzung nicht gefunden. Bitte melden Sie sich erneut an.';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get referralId => 'Empfehlungs-ID';

  @override
  String get referralIdHint => 'Geben Sie die ID Ihres Freundes ein';

  @override
  String get referralIdInfo =>
      'Wenn Sie eine Empfehlungs-ID eingeben, erhält Ihr Freund 2 Credits!';

  @override
  String get welcomeTitle => 'Willkommen!';

  @override
  String get welcomeMessage =>
      'Vielen Dank, dass Sie der Bahamut-Familie beigetreten sind!';

  @override
  String get deleteAccountCountdown => 'Warten';

  @override
  String get termsAcceptancePrefix =>
      'Ich habe die Datenschutzrichtlinie und die Nutzungsbedingungen gelesen und stimme ihnen zu.';

  @override
  String get and => 'und';

  @override
  String get privacyPolicyAndTerms =>
      'Datenschutzrichtlinie und Nutzungsbedingungen';

  @override
  String get signInWithGoogle => 'Mit Google anmelden';

  @override
  String get signUpWithGoogle => 'Mit Google registrieren';

  @override
  String get termsAcceptanceForRegister =>
      'Ich habe die Datenschutzrichtlinie und die Nutzungsbedingungen gelesen und stimme ihnen zu.';

  @override
  String get optional => 'Optional';

  @override
  String get accountNotFound =>
      'Konto nicht gefunden. Bitte registrieren Sie sich zuerst.';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeSystem => 'System';

  @override
  String get themeUpdated => 'Thema aktualisiert';

  @override
  String get deleteAccountWarning =>
      'Diese Aktion kann nicht rückgängig gemacht werden';

  @override
  String get noCreditsTitle => 'Keine Frageberechtigung mehr';

  @override
  String get noCreditsMessage =>
      'Sie haben keine Frageberechtigung mehr, Sie können unsere vorteilhaften Pakete im Markt ansehen, wenn Sie möchten.';

  @override
  String get goToMarket => 'Zum Markt';
}
