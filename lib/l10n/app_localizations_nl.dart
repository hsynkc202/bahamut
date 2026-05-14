// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Slimme Oplossingen';

  @override
  String get registerAppBarTitle => 'Registreren';

  @override
  String get registerTitle => 'Account aanmaken';

  @override
  String get registerSubtitle => 'Word lid van Bahamut en los je vragen op';

  @override
  String get fullNameLabel => 'Volledige naam';

  @override
  String get fullNameHint => 'Je voornaam en achternaam';

  @override
  String get emailLabel => 'E-mailadres';

  @override
  String get emailHint => 'voorbeeld@domein.com';

  @override
  String get phoneLabel => 'Telefoonnummer';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Wachtwoord';

  @override
  String get passwordHint => 'Voer je wachtwoord in';

  @override
  String get confirmPasswordLabel => 'Bevestig wachtwoord';

  @override
  String get confirmPasswordHint => 'Voer je wachtwoord opnieuw in';

  @override
  String get registerButton => 'Registreren';

  @override
  String get or => 'of';

  @override
  String get loginTitle => 'Welkom';

  @override
  String get loginSubtitle => 'Log in op Bahamut';

  @override
  String get loginAppBarTitle => 'Inloggen';

  @override
  String get notRegistered => 'Heb je geen account?';

  @override
  String get registerLink => 'Registreren';

  @override
  String get alreadyRegistered => 'Al geregistreerd?';

  @override
  String get loginWithEmail => 'Inloggen met e-mail';

  @override
  String get loginWithPhone => 'Inloggen met telefoon';

  @override
  String get phoneLoginTitle => 'Inloggen met telefoon';

  @override
  String get phoneLoginSubtitle =>
      'Voer de code in die naar je telefoon is verzonden';

  @override
  String get sendCode => 'Code verzenden';

  @override
  String get phoneVerificationTitle => 'Telefoonverificatie';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Voer de verificatiecode in die naar $phoneNumber is verzonden:';
  }

  @override
  String get newCodeSent => 'Nieuwe code verzonden';

  @override
  String get resendCode => 'Code opnieuw verzenden';

  @override
  String get sendingCode => 'Verzenden...';

  @override
  String get verify => 'Verifiëren';

  @override
  String get otpError => 'Verificatiecode is onjuist';

  @override
  String get otpExpired =>
      'Verificatiecode is verlopen. Vraag een nieuwe code aan.';

  @override
  String get otpInvalid => 'Ongeldige verificatiecode';

  @override
  String get enter6DigitCode => 'Voer de 6-cijferige code in';

  @override
  String get emailLoginTitle => 'Inloggen met e-mail';

  @override
  String get emailOnlyLabel => 'E-mail';

  @override
  String get cancel => 'Annuleren';

  @override
  String get signIn => 'Inloggen';

  @override
  String get searchCountry => 'Land zoeken...';

  @override
  String get snackRegisterStarting => 'Registratie starten...';

  @override
  String get snackPhone => 'Telefoon';

  @override
  String get snackSigningIn => 'Inloggen...';

  @override
  String get snackEmail => 'E-mail';

  @override
  String get validationFullNameRequired => 'Volledige naam is verplicht';

  @override
  String get validationEmailRequired => 'E-mail is verplicht';

  @override
  String get validationEmailInvalid => 'Voer een geldig e-mailadres in';

  @override
  String get validationPhoneRequired => 'Telefoonnummer is verplicht';

  @override
  String get validationPasswordRequired => 'Wachtwoord is verplicht';

  @override
  String get validationPasswordMin =>
      'Wachtwoord moet minimaal 6 tekens lang zijn';

  @override
  String get validationConfirmPasswordRequired => 'Bevestig je wachtwoord';

  @override
  String get validationPasswordMismatch => 'Wachtwoorden komen niet overeen';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get welcomeBack => 'Welkom terug';

  @override
  String get dailyQuota => 'Dagelijkse gebruiksquota';

  @override
  String get quotaRemaining => 'Resterend';

  @override
  String get quotaUsed => 'Gebruikt';

  @override
  String get proMember => 'Pro Lid';

  @override
  String get freeMember => 'Gratis Lid';

  @override
  String get upgradeToPro => 'Upgraden naar Pro';

  @override
  String get askQuestion => 'Vraag stellen';

  @override
  String get myQuestions => 'Mijn vragen';

  @override
  String get reportError => 'Fout melden';

  @override
  String get support => 'Ondersteuning';

  @override
  String get settings => 'Instellingen';

  @override
  String get logout => 'Uitloggen';

  @override
  String get logoutConfirm => 'Weet je zeker dat je wilt uitloggen?';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get loading => 'Laden...';

  @override
  String get errorLoadingData =>
      'Er is een fout opgetreden bij het laden van gegevens';

  @override
  String get errorPhoneCheckFailed =>
      'Er is een fout opgetreden bij het controleren van het telefoonnummer. Probeer het opnieuw.';

  @override
  String get errorPhoneNotRegistered =>
      'Dit telefoonnummer is niet geregistreerd. Registreer je eerst.';

  @override
  String get errorEmailNotRegistered =>
      'Dit e-mailadres is niet geregistreerd. Registreer je eerst.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Dit e-mailadres is al geregistreerd. Log in.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Dit telefoonnummer is al geregistreerd. Log in.';

  @override
  String errorCodeNotSent(String error) {
    return 'Code kon niet worden verzonden: $error';
  }

  @override
  String get errorEmailEmpty => 'E-mailadres kan niet leeg zijn';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Registratie voltooid, maar sommige informatie kon niet worden opgeslagen: $error';
  }

  @override
  String get successLogin => 'Inloggen succesvol!';

  @override
  String get errorPurchaseUnavailable =>
      'Aankoop is momenteel niet beschikbaar';

  @override
  String errorGeneric(String error) {
    return 'Fout: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Er is een fout opgetreden bij het uitloggen: $error';
  }

  @override
  String get upgradeToProMarket =>
      'Ga naar de Markt pagina voor Pro lidmaatschap';

  @override
  String get profileEditComingSoon => 'Profiel bewerken binnenkort';

  @override
  String get notificationSettingsComingSoon =>
      'Meldingsinstellingen binnenkort';

  @override
  String get securitySettingsComingSoon =>
      'Beveiligingsinstellingen binnenkort';

  @override
  String get restorePurchases => 'Aankopen herstellen';

  @override
  String get sendCreditToFriend =>
      'Functie om krediet naar vriend te sturen binnenkort';

  @override
  String get sendCredit => 'Krediet verzenden';

  @override
  String get buy => 'Kopen';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'Gefeliciteerd!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Kredieten toegevoegd aan je account';
  }

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get detailedStatsComingSoon =>
      'Gedetailleerde gebruiksstatistieken binnenkort';

  @override
  String get proMembershipComingSoon => 'Pro lidmaatschap binnenkort';

  @override
  String get retentionDetailsComingSoon => 'Retentiedetails binnenkort';

  @override
  String get productivityDetailsComingSoon =>
      'Productiviteitsdetails binnenkort';

  @override
  String opening(String title) {
    return '$title openen...';
  }

  @override
  String get remainingCredits => 'Resterende kredieten';

  @override
  String get scanQuestionNow => 'Scan nu een vraag';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Dagelijks doel van 2 vragen: $used/$total';
  }

  @override
  String get todayUsage => 'Gebruik van vandaag';

  @override
  String get retention => 'Retentie';

  @override
  String get productivity => 'Productiviteit';

  @override
  String get dailyGoal => 'Dagelijks doel';

  @override
  String get clubs => 'Clubs';

  @override
  String get market => 'Markt';

  @override
  String get profile => 'Profiel';

  @override
  String get home => 'Home';

  @override
  String get bahamutWorld => 'Bahamut Wereld';

  @override
  String get todayWhichLesson => 'Welke les pakken we vandaag aan?';

  @override
  String get chatGreetingSubtitlePart1 => 'Stuur een foto van je vraag';

  @override
  String get chatGreetingSubtitlePart2 => 'laten we het meteen oplossen.';

  @override
  String get errorFileNotFound => 'Geselecteerd bestand niet gevonden';

  @override
  String get bahamutMember => 'Bahamut Lid';

  @override
  String get proMembershipActive => 'Pro Lidmaatschap Actief';

  @override
  String get freeMembership => 'Gratis Lidmaatschap';

  @override
  String get upgrade => 'Upgraden';

  @override
  String get account => 'Account';

  @override
  String get myPurchases => 'Mijn aankopen';

  @override
  String get accountSettings => 'Accountinstellingen';

  @override
  String get editProfileInfo => 'Profielinformatie bewerken';

  @override
  String get notifications => 'Meldingen';

  @override
  String get security => 'Beveiliging';

  @override
  String get restorePurchasesDescription =>
      'Als je de app hebt verwijderd en opnieuw hebt geïnstalleerd, druk op deze knop om je aankopen te herstellen.';

  @override
  String get noPurchasesYet => 'Nog geen aankopen';

  @override
  String get creditPackages => 'Kredietpakketten';

  @override
  String get sendCreditToFriendTitle => 'Krediet naar vriend verzenden';

  @override
  String get sendCreditToFriendDescription => 'Stuur krediet naar je vriend';

  @override
  String get sendCreditToFriendSubtitle =>
      'Geef kredieten cadeau aan je dierbaren';

  @override
  String get purchasesRestored => 'Aankopen hersteld';

  @override
  String get solveQuestion => 'Vraag oplossen';

  @override
  String get chatGreeting => 'Hallo! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Stuur een foto van je vraag,\nIk leg je de oplossing uit';

  @override
  String get receivingQuestion => 'Je vraag ontvangen...';

  @override
  String get solvingQuestion => 'Je vraag oplossen...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Fout bij het selecteren van foto: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Gebruik de knoppen hierboven om een foto te verzenden';

  @override
  String get selectFromGallery => 'Selecteren uit galerij';

  @override
  String get takePhoto => 'Foto maken';

  @override
  String get errorConnectionFailed =>
      'Verbindingsfout. Controleer je internetverbinding.';

  @override
  String get errorTimeout => 'Time-out. Probeer het opnieuw.';

  @override
  String get errorFunctionNotFound =>
      'Functie niet gevonden. Probeer het later opnieuw.';

  @override
  String get errorSolvingQuestion =>
      'Er is een fout opgetreden bij het oplossen van de vraag';

  @override
  String get photoSelected => 'Foto geselecteerd';

  @override
  String get pressSendToSend => 'Druk op de verzendknop om te verzenden';

  @override
  String get cropPhoto => 'Foto bijsnijden';

  @override
  String get errorReportSuccess => 'Foutrapport verzonden. Bedankt!';

  @override
  String get errorReportFailed => 'Foutrapport verzenden mislukt';

  @override
  String get aiWarningMessage =>
      'Bahamut kan fouten maken, controleer de antwoorden.';

  @override
  String get giftNote =>
      'Dit pakket is alleen voor cadeaus. De koper kan het niet gebruiken.';

  @override
  String get giftNoteShort => 'Alleen cadeau';

  @override
  String get language => 'Taal';

  @override
  String get theme => 'Thema';

  @override
  String get accountInfo => 'Accountinformatie';

  @override
  String get accountInfoSubtitle => 'Verifieer je telefoon en e-mailadres';

  @override
  String get privacy => 'Privacy';

  @override
  String get termsOfService => 'Servicevoorwaarden';

  @override
  String get faq => 'Veelgestelde vragen';

  @override
  String get changeName => 'Naam wijzigen';

  @override
  String get newName => 'Nieuwe naam';

  @override
  String get save => 'Opslaan';

  @override
  String get selectLanguage => 'Taal selecteren';

  @override
  String get accountInformation => 'Accountinformatie';

  @override
  String get email => 'E-mail';

  @override
  String get phone => 'Telefoon';

  @override
  String get notSpecified => 'Niet gespecificeerd';

  @override
  String get verifyEmail => 'E-mail verifiëren';

  @override
  String get close => 'Sluiten';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get privacyPolicyText =>
      'Bahamut waardeert je privacy. Afbeeldingen die je verzendt worden alleen verwerkt voor het oplossen van vragen en worden nooit gedeeld met derden. Al je gegevens worden veilig opgeslagen.';

  @override
  String get privacyPolicyComingSoon =>
      'Gedetailleerd privacybeleid wordt binnenkort toegevoegd.';

  @override
  String get termsOfServiceText =>
      'Door Bahamut te gebruiken, ga je akkoord met deze voorwaarden. De applicatie is voor educatieve doeleinden en is ontworpen om te helpen bij je academische werk.';

  @override
  String get termsOfServiceComingSoon =>
      'Gedetailleerde servicevoorwaarden worden binnenkort toegevoegd.';

  @override
  String get themeSettingsComingSoon =>
      'Thema-instellingen worden binnenkort toegevoegd';

  @override
  String get emailVerificationComingSoon =>
      'E-mailverificatiefunctie wordt binnenkort toegevoegd';

  @override
  String get welcomeGreeting => 'WELKOM,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Alles bekijken';

  @override
  String get gift => 'Cadeau';

  @override
  String get giftNow => 'Nu cadeau geven';

  @override
  String get giftDescription => 'Deel onderwijs, vier succes!';

  @override
  String get giftSubtitle =>
      'Stuur meteen een cadeau zodat je vrienden de vragen kunnen oplossen waar ze vastzitten.';

  @override
  String get recentActivities => 'Recente activiteiten';

  @override
  String get noActivitiesYet => 'Nog geen activiteiten';

  @override
  String get dailyProgress => 'Dagelijkse voortgang';

  @override
  String get today => 'Vandaag';

  @override
  String get goal => 'Doel';

  @override
  String get solved => 'Opgelost';

  @override
  String get remaining => 'Resterend';

  @override
  String get questions => 'Vragen';

  @override
  String get personal => 'Persoonlijk:';

  @override
  String get giftLabel => 'Cadeau:';

  @override
  String totalQuestions(int count) {
    return 'Totaal: $count vragen';
  }

  @override
  String get openCameraAndScan => 'Open je camera en scan je vraag';

  @override
  String get giftDialogTitle => 'Cadeau';

  @override
  String get giftDialogDescription =>
      'Voer het telefoonnummer of ID van je vriend in en selecteer een cadeaupakket';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Pakket selecteren';

  @override
  String get enterPhoneOrId => 'Voer telefoonnummer of ID in';

  @override
  String get userNotFound => 'Dit telefoonnummer/ID is niet geregistreerd';

  @override
  String get confirm => 'Bevestigen';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Weet je zeker dat je \"$product\" wilt cadeau geven aan \"$name\" met telefoonnummer/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Ja, cadeau geven';

  @override
  String get user => 'Gebruiker';

  @override
  String get level => 'Niveau';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Je hebt vandaag $used vragen gesteld. Je kunt nog $remaining vragen stellen om je doel te bereiken.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Je hebt vandaag $used vragen gesteld. Je hebt je dagelijkse doel bereikt! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Je kunt onbeperkt vragen stellen dankzij je Pro lidmaatschap';

  @override
  String get quotaFullPro =>
      'Quota is vol. Je kunt onbeperkt vragen stellen met Pro lidmaatschap.';

  @override
  String get noGiftPackagesAvailable => 'Nog geen cadeaupakketten beschikbaar';

  @override
  String get userNotFoundByPhone =>
      'Geen gebruiker gevonden geregistreerd met dit telefoonnummer';

  @override
  String get userNotFoundById =>
      'Geen gebruiker gevonden geregistreerd met dit ID';

  @override
  String get noProductsAvailable => 'Momenteel geen producten beschikbaar';

  @override
  String get mostPopular => 'Meest populair';

  @override
  String get bestValue => 'Beste waarde';

  @override
  String get mostCredits => 'Meeste kredieten';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Dagelijkse limiet: $limit vragen';
  }

  @override
  String get priority => 'Prioriteit';

  @override
  String get errorProductInfoFailed =>
      'Productinformatie kon niet worden geladen. Probeer het opnieuw.';

  @override
  String productPurchased(String productName) {
    return '$productName gekocht!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount kredieten toegevoegd';
  }

  @override
  String get friendPhoneNumber => 'Telefoonnummer van vriend';

  @override
  String get friendId => 'ID van vriend';

  @override
  String get userIdHint => 'Gebruikers-ID';

  @override
  String get phoneNumberRequired => 'Voer telefoonnummer in';

  @override
  String get idRequired => 'Voer ID in';

  @override
  String get credits => 'kredieten';

  @override
  String get photoQualityWarning =>
      'Zorg ervoor dat de foto duidelijk is en de tekst leesbaar is voordat u verzendt.';

  @override
  String get deleteAccount => 'Mijn Account Verwijderen';

  @override
  String get deleteAccountTitle =>
      'We hopen dat je hier niet bent om je account te verwijderen 😔';

  @override
  String get deleteAccountMessage =>
      'Als je problemen hebt, kun je een ondersteuningsverzoek verzenden vanuit de app of ons een e-mail sturen naar huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm =>
      'Weet je zeker dat je je account wilt verwijderen?';

  @override
  String get deleteAccountCancel => 'Annuleren';

  @override
  String get deleteAccountConfirmButton => 'Ja, verwijder mijn account';

  @override
  String get deleteAccountSuccess =>
      'Je account is verwijderd. We zouden je graag weer zien.';

  @override
  String get deleteAccountError =>
      'Er is een fout opgetreden bij het verwijderen van het account';

  @override
  String get deleteAccountNoSession =>
      'Gebruikerssessie niet gevonden. Log opnieuw in.';

  @override
  String get copiedToClipboard => 'Gekopieerd naar klembord';

  @override
  String get referralId => 'Verwijzings-ID';

  @override
  String get referralIdHint => 'Voer het ID van je vriend in';

  @override
  String get referralIdInfo =>
      'Als je een verwijzings-ID invoert, krijgt je vriend 2 credits!';

  @override
  String get welcomeTitle => 'Welkom!';

  @override
  String get welcomeMessage =>
      'Bedankt voor het lid worden van de Bahamut-familie!';

  @override
  String get deleteAccountCountdown => 'Wachten';

  @override
  String get termsAcceptancePrefix =>
      'Ik heb het Privacybeleid en de Servicevoorwaarden gelezen en ga ermee akkoord.';

  @override
  String get and => 'en';

  @override
  String get privacyPolicyAndTerms => 'Privacybeleid en Servicevoorwaarden';

  @override
  String get signInWithGoogle => 'Inloggen met Google';

  @override
  String get signUpWithGoogle => 'Registreren met Google';

  @override
  String get termsAcceptanceForRegister =>
      'Ik heb het Privacybeleid en de Servicevoorwaarden gelezen en ga ermee akkoord.';

  @override
  String get optional => 'Optioneel';

  @override
  String get accountNotFound => 'Account niet gevonden. Registreer u eerst.';

  @override
  String get themeDark => 'Donker';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeSystem => 'Systeem';

  @override
  String get themeUpdated => 'Thema bijgewerkt';

  @override
  String get deleteAccountWarning =>
      'Deze actie kan niet ongedaan worden gemaakt';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
