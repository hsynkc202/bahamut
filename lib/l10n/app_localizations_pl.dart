// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Inteligentne Rozwiązania';

  @override
  String get registerAppBarTitle => 'Zarejestruj się';

  @override
  String get registerTitle => 'Utwórz konto';

  @override
  String get registerSubtitle => 'Dołącz do Bahamut i rozwiąż swoje pytania';

  @override
  String get fullNameLabel => 'Pełne imię';

  @override
  String get fullNameHint => 'Twoje imię i nazwisko';

  @override
  String get emailLabel => 'Adres e-mail';

  @override
  String get emailHint => 'przykład@domena.com';

  @override
  String get phoneLabel => 'Numer telefonu';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Hasło';

  @override
  String get passwordHint => 'Wprowadź hasło';

  @override
  String get confirmPasswordLabel => 'Potwierdź hasło';

  @override
  String get confirmPasswordHint => 'Wprowadź hasło ponownie';

  @override
  String get registerButton => 'Zarejestruj się';

  @override
  String get or => 'lub';

  @override
  String get loginTitle => 'Witamy';

  @override
  String get loginSubtitle => 'Zaloguj się do Bahamut';

  @override
  String get loginAppBarTitle => 'Zaloguj się';

  @override
  String get notRegistered => 'Nie masz konta?';

  @override
  String get registerLink => 'Zarejestruj się';

  @override
  String get alreadyRegistered => 'Już zarejestrowany?';

  @override
  String get loginWithEmail => 'Zaloguj się e-mailem';

  @override
  String get loginWithPhone => 'Zaloguj się telefonem';

  @override
  String get phoneLoginTitle => 'Zaloguj się telefonem';

  @override
  String get phoneLoginSubtitle => 'Wprowadź kod wysłany na Twój telefon';

  @override
  String get sendCode => 'Wyślij kod';

  @override
  String get phoneVerificationTitle => 'Weryfikacja telefonu';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Wprowadź kod weryfikacyjny wysłany na $phoneNumber:';
  }

  @override
  String get newCodeSent => 'Nowy kod wysłany';

  @override
  String get resendCode => 'Wyślij kod ponownie';

  @override
  String get sendingCode => 'Wysyłanie...';

  @override
  String get verify => 'Zweryfikuj';

  @override
  String get otpError => 'Kod weryfikacyjny jest nieprawidłowy';

  @override
  String get otpExpired => 'Kod weryfikacyjny wygasł. Poproś o nowy kod.';

  @override
  String get otpInvalid => 'Nieprawidłowy kod weryfikacyjny';

  @override
  String get enter6DigitCode => 'Wprowadź 6-cyfrowy kod';

  @override
  String get emailLoginTitle => 'Zaloguj się e-mailem';

  @override
  String get emailOnlyLabel => 'E-mail';

  @override
  String get cancel => 'Anuluj';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get searchCountry => 'Szukaj kraju...';

  @override
  String get snackRegisterStarting => 'Rozpoczynanie rejestracji...';

  @override
  String get snackPhone => 'Telefon';

  @override
  String get snackSigningIn => 'Logowanie...';

  @override
  String get snackEmail => 'E-mail';

  @override
  String get validationFullNameRequired => 'Pełne imię jest wymagane';

  @override
  String get validationEmailRequired => 'E-mail jest wymagany';

  @override
  String get validationEmailInvalid => 'Wprowadź prawidłowy adres e-mail';

  @override
  String get validationPhoneRequired => 'Numer telefonu jest wymagany';

  @override
  String get validationPasswordRequired => 'Hasło jest wymagane';

  @override
  String get validationPasswordMin => 'Hasło musi mieć co najmniej 6 znaków';

  @override
  String get validationConfirmPasswordRequired => 'Potwierdź hasło';

  @override
  String get validationPasswordMismatch => 'Hasła nie pasują do siebie';

  @override
  String get dashboardTitle => 'Panel';

  @override
  String get welcomeBack => 'Witamy z powrotem';

  @override
  String get dailyQuota => 'Dzienny limit użycia';

  @override
  String get quotaRemaining => 'Pozostało';

  @override
  String get quotaUsed => 'Użyto';

  @override
  String get proMember => 'Członek Pro';

  @override
  String get freeMember => 'Darmowy członek';

  @override
  String get upgradeToPro => 'Przejdź na Pro';

  @override
  String get askQuestion => 'Zadaj pytanie';

  @override
  String get myQuestions => 'Moje pytania';

  @override
  String get reportError => 'Zgłoś błąd';

  @override
  String get support => 'Wsparcie';

  @override
  String get settings => 'Ustawienia';

  @override
  String get logout => 'Wyloguj się';

  @override
  String get logoutConfirm => 'Czy na pewno chcesz się wylogować?';

  @override
  String get yes => 'Tak';

  @override
  String get no => 'Nie';

  @override
  String get loading => 'Ładowanie...';

  @override
  String get errorLoadingData => 'Wystąpił błąd podczas ładowania danych';

  @override
  String get errorPhoneCheckFailed =>
      'Wystąpił błąd podczas sprawdzania numeru telefonu. Spróbuj ponownie.';

  @override
  String get errorPhoneNotRegistered =>
      'Ten numer telefonu nie jest zarejestrowany. Najpierw się zarejestruj.';

  @override
  String get errorEmailNotRegistered =>
      'Ten adres e-mail nie jest zarejestrowany. Najpierw się zarejestruj.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Ten adres e-mail jest już zarejestrowany. Zaloguj się.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Ten numer telefonu jest już zarejestrowany. Zaloguj się.';

  @override
  String errorCodeNotSent(String error) {
    return 'Nie można wysłać kodu: $error';
  }

  @override
  String get errorEmailEmpty => 'Adres e-mail nie może być pusty';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Rejestracja zakończona, ale niektóre informacje nie mogły zostać zapisane: $error';
  }

  @override
  String get successLogin => 'Logowanie udane!';

  @override
  String get errorPurchaseUnavailable => 'Zakup jest obecnie niedostępny';

  @override
  String errorGeneric(String error) {
    return 'Błąd: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Wystąpił błąd podczas wylogowywania: $error';
  }

  @override
  String get upgradeToProMarket =>
      'Przejdź do strony Sklepu dla członkostwa Pro';

  @override
  String get profileEditComingSoon => 'Edycja profilu wkrótce';

  @override
  String get notificationSettingsComingSoon => 'Ustawienia powiadomień wkrótce';

  @override
  String get securitySettingsComingSoon => 'Ustawienia bezpieczeństwa wkrótce';

  @override
  String get restorePurchases => 'Przywróć zakupy';

  @override
  String get sendCreditToFriend =>
      'Funkcja wysyłania kredytów do znajomego wkrótce';

  @override
  String get sendCredit => 'Wyślij kredyt';

  @override
  String get buy => 'Kup';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'Gratulacje!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Kredytów dodano do Twojego konta';
  }

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get detailedStatsComingSoon => 'Szczegółowe statystyki użycia wkrótce';

  @override
  String get proMembershipComingSoon => 'Członkostwo Pro wkrótce';

  @override
  String get retentionDetailsComingSoon => 'Szczegóły retencji wkrótce';

  @override
  String get productivityDetailsComingSoon =>
      'Szczegóły produktywności wkrótce';

  @override
  String opening(String title) {
    return 'Otwieranie $title...';
  }

  @override
  String get remainingCredits => 'Pozostałe kredyty';

  @override
  String get scanQuestionNow => 'Skanuj pytanie teraz';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Dzienny cel 2 pytań: $used/$total';
  }

  @override
  String get todayUsage => 'Dzisiejsze użycie';

  @override
  String get retention => 'Retencja';

  @override
  String get productivity => 'Produktywność';

  @override
  String get dailyGoal => 'Dzienny cel';

  @override
  String get clubs => 'Kluby';

  @override
  String get market => 'Sklep';

  @override
  String get profile => 'Profil';

  @override
  String get home => 'Strona główna';

  @override
  String get bahamutWorld => 'Świat Bahamut';

  @override
  String get todayWhichLesson => 'Jaką lekcję dzisiaj podejmujemy?';

  @override
  String get chatGreetingSubtitlePart1 => 'Wyślij zdjęcie swojego pytania';

  @override
  String get chatGreetingSubtitlePart2 => 'rozwiążmy to od razu.';

  @override
  String get errorFileNotFound => 'Wybrany plik nie został znaleziony';

  @override
  String get bahamutMember => 'Członek Bahamut';

  @override
  String get proMembershipActive => 'Członkostwo Pro aktywne';

  @override
  String get freeMembership => 'Darmowe członkostwo';

  @override
  String get upgrade => 'Ulepsz';

  @override
  String get account => 'Konto';

  @override
  String get myPurchases => 'Moje zakupy';

  @override
  String get accountSettings => 'Ustawienia konta';

  @override
  String get editProfileInfo => 'Edytuj informacje profilu';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get security => 'Bezpieczeństwo';

  @override
  String get restorePurchasesDescription =>
      'Jeśli usunąłeś i ponownie zainstalowałeś aplikację, naciśnij ten przycisk, aby przywrócić swoje zakupy.';

  @override
  String get noPurchasesYet => 'Brak zakupów';

  @override
  String get creditPackages => 'Pakiety kredytów';

  @override
  String get sendCreditToFriendTitle => 'Wyślij kredyt do znajomego';

  @override
  String get sendCreditToFriendDescription => 'Wyślij kredyt do znajomego';

  @override
  String get sendCreditToFriendSubtitle => 'Podaruj kredyty swoim bliskim';

  @override
  String get purchasesRestored => 'Zakupy przywrócone';

  @override
  String get solveQuestion => 'Rozwiąż pytanie';

  @override
  String get chatGreeting => 'Cześć! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Wyślij zdjęcie swojego pytania,\nwyjaśnię Ci rozwiązanie';

  @override
  String get receivingQuestion => 'Odbieranie Twojego pytania...';

  @override
  String get solvingQuestion => 'Rozwiązywanie Twojego pytania...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Wystąpił błąd podczas wybierania zdjęcia: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Użyj przycisków powyżej, aby wysłać zdjęcie';

  @override
  String get selectFromGallery => 'Wybierz z galerii';

  @override
  String get takePhoto => 'Zrób zdjęcie';

  @override
  String get errorConnectionFailed =>
      'Błąd połączenia. Sprawdź swoje połączenie internetowe.';

  @override
  String get errorTimeout => 'Przekroczono limit czasu. Spróbuj ponownie.';

  @override
  String get errorFunctionNotFound =>
      'Funkcja nie została znaleziona. Spróbuj ponownie później.';

  @override
  String get errorSolvingQuestion =>
      'Wystąpił błąd podczas rozwiązywania pytania';

  @override
  String get photoSelected => 'Zdjęcie wybrane';

  @override
  String get pressSendToSend => 'Naciśnij przycisk wyślij, aby wysłać';

  @override
  String get cropPhoto => 'Przytnij zdjęcie';

  @override
  String get errorReportSuccess => 'Raport błędu wysłany. Dziękujemy!';

  @override
  String get errorReportFailed => 'Nie udało się wysłać raportu błędu';

  @override
  String get aiWarningMessage =>
      'Bahamut może popełniać błędy, sprawdź odpowiedzi.';

  @override
  String get giftNote =>
      'Ten pakiet jest tylko na prezenty. Kupujący nie może go użyć.';

  @override
  String get giftNoteShort => 'Tylko prezent';

  @override
  String get language => 'Język';

  @override
  String get theme => 'Motyw';

  @override
  String get accountInfo => 'Informacje o koncie';

  @override
  String get accountInfoSubtitle => 'Zweryfikuj swój telefon i adres e-mail';

  @override
  String get privacy => 'Prywatność';

  @override
  String get termsOfService => 'Warunki korzystania z usługi';

  @override
  String get faq => 'Często zadawane pytania';

  @override
  String get changeName => 'Zmień imię';

  @override
  String get newName => 'Nowe imię';

  @override
  String get save => 'Zapisz';

  @override
  String get selectLanguage => 'Wybierz język';

  @override
  String get accountInformation => 'Informacje o koncie';

  @override
  String get email => 'E-mail';

  @override
  String get phone => 'Telefon';

  @override
  String get notSpecified => 'Nie określono';

  @override
  String get verifyEmail => 'Zweryfikuj e-mail';

  @override
  String get close => 'Zamknij';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get privacyPolicyText =>
      'Bahamut ceni Twoją prywatność. Obrazy, które wysyłasz, są przetwarzane tylko w celu rozwiązywania pytań i nigdy nie są udostępniane stronom trzecim. Wszystkie Twoje dane są bezpiecznie przechowywane.';

  @override
  String get privacyPolicyComingSoon =>
      'Szczegółowa polityka prywatności zostanie wkrótce dodana.';

  @override
  String get termsOfServiceText =>
      'Korzystając z Bahamut, akceptujesz te warunki. Aplikacja jest przeznaczona do celów edukacyjnych i zaprojektowana, aby pomóc w Twojej pracy akademickiej.';

  @override
  String get termsOfServiceComingSoon =>
      'Szczegółowe warunki korzystania z usługi zostaną wkrótce dodane.';

  @override
  String get themeSettingsComingSoon =>
      'Ustawienia motywu zostaną wkrótce dodane';

  @override
  String get emailVerificationComingSoon =>
      'Funkcja weryfikacji e-mail zostanie wkrótce dodana';

  @override
  String get welcomeGreeting => 'WITAMY,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Zobacz wszystko';

  @override
  String get gift => 'Prezent';

  @override
  String get giftNow => 'Podaruj teraz';

  @override
  String get giftDescription => 'Dziel się edukacją, świętuj sukces!';

  @override
  String get giftSubtitle =>
      'Wyślij prezent od razu, aby Twoi znajomi mogli rozwiązać pytania, na których utknęli.';

  @override
  String get recentActivities => 'Ostatnie aktywności';

  @override
  String get noActivitiesYet => 'Brak aktywności';

  @override
  String get dailyProgress => 'Dzienny postęp';

  @override
  String get today => 'Dzisiaj';

  @override
  String get goal => 'Cel';

  @override
  String get solved => 'Rozwiązane';

  @override
  String get remaining => 'Pozostało';

  @override
  String get questions => 'Pytania';

  @override
  String get personal => 'Osobiste:';

  @override
  String get giftLabel => 'Prezent:';

  @override
  String totalQuestions(int count) {
    return 'Łącznie: $count pytań';
  }

  @override
  String get openCameraAndScan => 'Otwórz aparat i zeskanuj swoje pytanie';

  @override
  String get giftDialogTitle => 'Prezent';

  @override
  String get giftDialogDescription =>
      'Wprowadź numer telefonu lub ID znajomego i wybierz pakiet prezentowy';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Wybierz pakiet';

  @override
  String get enterPhoneOrId => 'Wprowadź numer telefonu lub ID';

  @override
  String get userNotFound => 'Ten numer telefonu/ID nie jest zarejestrowany';

  @override
  String get confirm => 'Potwierdź';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Czy na pewno chcesz podarować \"$product\" dla \"$name\" z numerem telefonu/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Tak, podaruj';

  @override
  String get user => 'Użytkownik';

  @override
  String get level => 'Poziom';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Zadałeś dzisiaj $used pytań. Możesz zadać jeszcze $remaining pytań, aby osiągnąć swój cel.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Zadałeś dzisiaj $used pytań. Osiągnąłeś swój dzienny cel! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Dzięki członkostwu Pro możesz zadawać nieograniczoną liczbę pytań';

  @override
  String get quotaFullPro =>
      'Limit jest pełny. Z członkostwem Pro możesz zadawać nieograniczoną liczbę pytań.';

  @override
  String get noGiftPackagesAvailable => 'Brak dostępnych pakietów prezentowych';

  @override
  String get userNotFoundByPhone =>
      'Nie znaleziono użytkownika zarejestrowanego z tym numerem telefonu';

  @override
  String get userNotFoundById =>
      'Nie znaleziono użytkownika zarejestrowanego z tym ID';

  @override
  String get noProductsAvailable => 'Brak dostępnych produktów w tym momencie';

  @override
  String get mostPopular => 'Najpopularniejsze';

  @override
  String get bestValue => 'Najlepsza wartość';

  @override
  String get mostCredits => 'Najwięcej kredytów';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Dzienny limit: $limit pytań';
  }

  @override
  String get priority => 'Priorytet';

  @override
  String get errorProductInfoFailed =>
      'Nie można załadować informacji o produkcie. Spróbuj ponownie.';

  @override
  String productPurchased(String productName) {
    return '$productName zakupione!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount kredytów dodano';
  }

  @override
  String get friendPhoneNumber => 'Numer telefonu znajomego';

  @override
  String get friendId => 'ID znajomego';

  @override
  String get userIdHint => 'ID użytkownika';

  @override
  String get phoneNumberRequired => 'Wprowadź numer telefonu';

  @override
  String get idRequired => 'Wprowadź ID';

  @override
  String get credits => 'kredyty';

  @override
  String get photoQualityWarning =>
      'Upewnij się, że zdjęcie jest wyraźne i tekst jest czytelny przed wysłaniem.';

  @override
  String get deleteAccount => 'Usuń Moje Konto';

  @override
  String get deleteAccountTitle =>
      'Mamy nadzieję, że nie jesteś tutaj, aby usunąć swoje konto 😔';

  @override
  String get deleteAccountMessage =>
      'Jeśli masz jakieś problemy, możesz wysłać prośbę o wsparcie z aplikacji lub wysłać do nas e-mail na adres huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm => 'Czy na pewno chcesz usunąć swoje konto?';

  @override
  String get deleteAccountCancel => 'Anuluj';

  @override
  String get deleteAccountConfirmButton => 'Tak, usuń moje konto';

  @override
  String get deleteAccountSuccess =>
      'Twoje konto zostało usunięte. Chcielibyśmy Cię zobaczyć ponownie.';

  @override
  String get deleteAccountError => 'Wystąpił błąd podczas usuwania konta';

  @override
  String get deleteAccountNoSession =>
      'Nie znaleziono sesji użytkownika. Zaloguj się ponownie.';

  @override
  String get copiedToClipboard => 'Skopiowano do schowka';

  @override
  String get referralId => 'ID Polecającego';

  @override
  String get referralIdHint => 'Wprowadź ID swojego znajomego';

  @override
  String get referralIdInfo =>
      'Jeśli wprowadzisz ID polecającego, twój znajomy otrzyma 2 kredyty!';

  @override
  String get welcomeTitle => 'Witamy!';

  @override
  String get welcomeMessage => 'Dziękujemy za dołączenie do rodziny Bahamut!';

  @override
  String get deleteAccountCountdown => 'Czekaj';

  @override
  String get termsAcceptancePrefix =>
      'Przeczytałem i akceptuję Politykę Prywatności i Warunki Usługi.';

  @override
  String get and => 'i';

  @override
  String get privacyPolicyAndTerms => 'Polityka Prywatności i Warunki Usługi';

  @override
  String get signInWithGoogle => 'Zaloguj się przez Google';

  @override
  String get signUpWithGoogle => 'Zarejestruj się przez Google';

  @override
  String get termsAcceptanceForRegister =>
      'Przeczytałem i akceptuję Politykę Prywatności i Warunki Usługi.';

  @override
  String get optional => 'Opcjonalne';

  @override
  String get accountNotFound =>
      'Nie znaleziono konta. Proszę najpierw się zarejestrować.';

  @override
  String get themeDark => 'Ciemny';

  @override
  String get themeLight => 'Jasny';

  @override
  String get themeSystem => 'Systemowy';

  @override
  String get themeUpdated => 'Motyw zaktualizowany';

  @override
  String get deleteAccountWarning => 'Tej akcji nie można cofnąć';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
