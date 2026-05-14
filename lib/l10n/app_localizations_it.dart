// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Soluzioni Intelligenti';

  @override
  String get registerAppBarTitle => 'Registrati';

  @override
  String get registerTitle => 'Crea account';

  @override
  String get registerSubtitle => 'Unisciti a Bahamut e risolvi le tue domande';

  @override
  String get fullNameLabel => 'Nome completo';

  @override
  String get fullNameHint => 'Nome e cognome';

  @override
  String get emailLabel => 'Indirizzo email';

  @override
  String get emailHint => 'esempio@dominio.com';

  @override
  String get phoneLabel => 'Numero di telefono';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Inserisci la tua password';

  @override
  String get confirmPasswordLabel => 'Conferma password';

  @override
  String get confirmPasswordHint => 'Reinserisci la tua password';

  @override
  String get registerButton => 'Registrati';

  @override
  String get or => 'o';

  @override
  String get loginTitle => 'Benvenuto';

  @override
  String get loginSubtitle => 'Accedi a Bahamut';

  @override
  String get loginAppBarTitle => 'Accedi';

  @override
  String get notRegistered => 'Non hai un account?';

  @override
  String get registerLink => 'Registrati';

  @override
  String get alreadyRegistered => 'Già registrato?';

  @override
  String get loginWithEmail => 'Accedi con email';

  @override
  String get loginWithPhone => 'Accedi con telefono';

  @override
  String get phoneLoginTitle => 'Accedi con telefono';

  @override
  String get phoneLoginSubtitle =>
      'Inserisci il codice inviato al tuo telefono';

  @override
  String get sendCode => 'Invia codice';

  @override
  String get phoneVerificationTitle => 'Verifica telefono';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Inserisci il codice di verifica inviato a $phoneNumber:';
  }

  @override
  String get newCodeSent => 'Nuovo codice inviato';

  @override
  String get resendCode => 'Reinvia codice';

  @override
  String get sendingCode => 'Invio in corso...';

  @override
  String get verify => 'Verifica';

  @override
  String get otpError => 'Il codice di verifica è errato';

  @override
  String get otpExpired =>
      'Il codice di verifica è scaduto. Richiedi un nuovo codice.';

  @override
  String get otpInvalid => 'Codice di verifica non valido';

  @override
  String get enter6DigitCode => 'Inserisci il codice a 6 cifre';

  @override
  String get emailLoginTitle => 'Accedi con email';

  @override
  String get emailOnlyLabel => 'Email';

  @override
  String get cancel => 'Annulla';

  @override
  String get signIn => 'Accedi';

  @override
  String get searchCountry => 'Cerca paese...';

  @override
  String get snackRegisterStarting => 'Registrazione in corso...';

  @override
  String get snackPhone => 'Telefono';

  @override
  String get snackSigningIn => 'Accesso in corso...';

  @override
  String get snackEmail => 'Email';

  @override
  String get validationFullNameRequired => 'Il nome completo è obbligatorio';

  @override
  String get validationEmailRequired => 'L\'email è obbligatoria';

  @override
  String get validationEmailInvalid => 'Inserisci un\'email valida';

  @override
  String get validationPhoneRequired => 'Il numero di telefono è obbligatorio';

  @override
  String get validationPasswordRequired => 'La password è obbligatoria';

  @override
  String get validationPasswordMin =>
      'La password deve contenere almeno 6 caratteri';

  @override
  String get validationConfirmPasswordRequired => 'Conferma la password';

  @override
  String get validationPasswordMismatch => 'Le password non corrispondono';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get welcomeBack => 'Bentornato';

  @override
  String get dailyQuota => 'Quota d\'uso giornaliera';

  @override
  String get quotaRemaining => 'Rimanente';

  @override
  String get quotaUsed => 'Utilizzato';

  @override
  String get proMember => 'Membro Pro';

  @override
  String get freeMember => 'Membro Gratuito';

  @override
  String get upgradeToPro => 'Passa a Pro';

  @override
  String get askQuestion => 'Fai una domanda';

  @override
  String get myQuestions => 'Le mie domande';

  @override
  String get reportError => 'Segnala errore';

  @override
  String get support => 'Supporto';

  @override
  String get settings => 'Impostazioni';

  @override
  String get logout => 'Esci';

  @override
  String get logoutConfirm => 'Sei sicuro di voler uscire?';

  @override
  String get yes => 'Sì';

  @override
  String get no => 'No';

  @override
  String get loading => 'Caricamento...';

  @override
  String get errorLoadingData =>
      'Si è verificato un errore durante il caricamento dei dati';

  @override
  String get errorPhoneCheckFailed =>
      'Si è verificato un errore durante la verifica del numero di telefono. Riprova.';

  @override
  String get errorPhoneNotRegistered =>
      'Questo numero di telefono non è registrato. Registrati prima.';

  @override
  String get errorEmailNotRegistered =>
      'Questo indirizzo email non è registrato. Registrati prima.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Questo indirizzo email è già registrato. Accedi.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Questo numero di telefono è già registrato. Accedi.';

  @override
  String errorCodeNotSent(String error) {
    return 'Il codice non può essere inviato: $error';
  }

  @override
  String get errorEmailEmpty => 'L\'indirizzo email non può essere vuoto';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Registrazione completata ma alcune informazioni non possono essere salvate: $error';
  }

  @override
  String get successLogin => 'Accesso riuscito!';

  @override
  String get errorPurchaseUnavailable =>
      'L\'acquisto non è disponibile al momento';

  @override
  String errorGeneric(String error) {
    return 'Errore: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Si è verificato un errore durante la disconnessione: $error';
  }

  @override
  String get upgradeToProMarket =>
      'Vai alla pagina Mercato per l\'abbonamento Pro';

  @override
  String get profileEditComingSoon => 'Modifica profilo in arrivo';

  @override
  String get notificationSettingsComingSoon =>
      'Impostazioni notifiche in arrivo';

  @override
  String get securitySettingsComingSoon => 'Impostazioni sicurezza in arrivo';

  @override
  String get restorePurchases => 'Ripristina acquisti';

  @override
  String get sendCreditToFriend => 'Funzione invio credito ad amico in arrivo';

  @override
  String get sendCredit => 'Invia credito';

  @override
  String get buy => 'Acquista';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'Congratulazioni!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Crediti aggiunti al tuo account';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get detailedStatsComingSoon =>
      'Statistiche d\'uso dettagliate in arrivo';

  @override
  String get proMembershipComingSoon => 'Abbonamento Pro in arrivo';

  @override
  String get retentionDetailsComingSoon => 'Dettagli retention in arrivo';

  @override
  String get productivityDetailsComingSoon => 'Dettagli produttività in arrivo';

  @override
  String opening(String title) {
    return 'Apertura $title...';
  }

  @override
  String get remainingCredits => 'Crediti rimanenti';

  @override
  String get scanQuestionNow => 'Scansiona una domanda ora';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Obiettivo giornaliero di 2 domande: $used/$total';
  }

  @override
  String get todayUsage => 'Uso di oggi';

  @override
  String get retention => 'Retention';

  @override
  String get productivity => 'Produttività';

  @override
  String get dailyGoal => 'Obiettivo giornaliero';

  @override
  String get clubs => 'Club';

  @override
  String get market => 'Mercato';

  @override
  String get profile => 'Profilo';

  @override
  String get home => 'Home';

  @override
  String get bahamutWorld => 'Mondo Bahamut';

  @override
  String get todayWhichLesson => 'Quale lezione affrontiamo oggi?';

  @override
  String get chatGreetingSubtitlePart1 => 'Invia una foto della tua domanda';

  @override
  String get chatGreetingSubtitlePart2 => 'risolviamola subito.';

  @override
  String get errorFileNotFound => 'File selezionato non trovato';

  @override
  String get bahamutMember => 'Membro Bahamut';

  @override
  String get proMembershipActive => 'Abbonamento Pro attivo';

  @override
  String get freeMembership => 'Abbonamento gratuito';

  @override
  String get upgrade => 'Aggiorna';

  @override
  String get account => 'Account';

  @override
  String get myPurchases => 'I miei acquisti';

  @override
  String get accountSettings => 'Impostazioni account';

  @override
  String get editProfileInfo => 'Modifica informazioni profilo';

  @override
  String get notifications => 'Notifiche';

  @override
  String get security => 'Sicurezza';

  @override
  String get restorePurchasesDescription =>
      'Se hai eliminato e reinstallato l\'applicazione, premi questo pulsante per ripristinare i tuoi acquisti.';

  @override
  String get noPurchasesYet => 'Nessun acquisto ancora';

  @override
  String get creditPackages => 'Pacchetti credito';

  @override
  String get sendCreditToFriendTitle => 'Invia credito ad amico';

  @override
  String get sendCreditToFriendDescription => 'Invia credito al tuo amico';

  @override
  String get sendCreditToFriendSubtitle => 'Regala crediti ai tuoi cari';

  @override
  String get purchasesRestored => 'Acquisti ripristinati';

  @override
  String get solveQuestion => 'Rispondi alla domanda';

  @override
  String get chatGreeting => 'Ciao! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Invia una foto della tua domanda,\nti spiegherò la soluzione';

  @override
  String get receivingQuestion => 'Ricevendo la tua domanda...';

  @override
  String get solvingQuestion => 'Risolvendo la tua domanda...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Errore durante la selezione della foto: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Usa i pulsanti sopra per inviare una foto';

  @override
  String get selectFromGallery => 'Seleziona dalla galleria';

  @override
  String get takePhoto => 'Scatta foto';

  @override
  String get errorConnectionFailed =>
      'Errore di connessione. Controlla la tua connessione internet.';

  @override
  String get errorTimeout => 'Timeout. Riprova.';

  @override
  String get errorFunctionNotFound =>
      'Funzione non trovata. Riprova più tardi.';

  @override
  String get errorSolvingQuestion =>
      'Si è verificato un errore durante la risoluzione della domanda';

  @override
  String get photoSelected => 'Foto selezionata';

  @override
  String get pressSendToSend => 'Premi il pulsante invia per inviare';

  @override
  String get cropPhoto => 'Ritaglia foto';

  @override
  String get errorReportSuccess => 'Segnalazione errore inviata. Grazie!';

  @override
  String get errorReportFailed => 'Impossibile inviare la segnalazione errore';

  @override
  String get aiWarningMessage =>
      'Bahamut può commettere errori, controlla le risposte.';

  @override
  String get giftNote =>
      'Questo pacchetto è solo per regali. L\'acquirente non può usarlo.';

  @override
  String get giftNoteShort => 'Solo regalo';

  @override
  String get language => 'Lingua';

  @override
  String get theme => 'Tema';

  @override
  String get accountInfo => 'Informazioni account';

  @override
  String get accountInfoSubtitle =>
      'Verifica il tuo numero di telefono e indirizzo email';

  @override
  String get privacy => 'Privacy';

  @override
  String get termsOfService => 'Termini di servizio';

  @override
  String get faq => 'Domande frequenti';

  @override
  String get changeName => 'Cambia nome';

  @override
  String get newName => 'Nuovo nome';

  @override
  String get save => 'Salva';

  @override
  String get selectLanguage => 'Seleziona lingua';

  @override
  String get accountInformation => 'Informazioni account';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Telefono';

  @override
  String get notSpecified => 'Non specificato';

  @override
  String get verifyEmail => 'Verifica email';

  @override
  String get close => 'Chiudi';

  @override
  String get privacyPolicy => 'Politica sulla privacy';

  @override
  String get privacyPolicyText =>
      'Bahamut rispetta la tua privacy. Le immagini che invii vengono elaborate solo per risolvere domande e non vengono mai condivise con terze parti. Tutti i tuoi dati sono archiviati in modo sicuro.';

  @override
  String get privacyPolicyComingSoon =>
      'La politica sulla privacy dettagliata sarà aggiunta presto.';

  @override
  String get termsOfServiceText =>
      'Usando Bahamut, accetti questi termini. L\'applicazione è a scopo educativo e progettata per aiutarti nel tuo lavoro accademico.';

  @override
  String get termsOfServiceComingSoon =>
      'I termini di servizio dettagliati saranno aggiunti presto.';

  @override
  String get themeSettingsComingSoon =>
      'Le impostazioni del tema saranno aggiunte presto';

  @override
  String get emailVerificationComingSoon =>
      'La funzione di verifica email sarà aggiunta presto';

  @override
  String get welcomeGreeting => 'BENVENUTO,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Vedi tutto';

  @override
  String get gift => 'Regalo';

  @override
  String get giftNow => 'Regala ora';

  @override
  String get giftDescription => 'Condividi l\'educazione, celebra il successo!';

  @override
  String get giftSubtitle =>
      'Invia un regalo subito così i tuoi amici possono risolvere le domande su cui sono bloccati.';

  @override
  String get recentActivities => 'Attività recenti';

  @override
  String get noActivitiesYet => 'Nessuna attività ancora';

  @override
  String get dailyProgress => 'Progresso giornaliero';

  @override
  String get today => 'Oggi';

  @override
  String get goal => 'Obiettivo';

  @override
  String get solved => 'Risolto';

  @override
  String get remaining => 'Rimanente';

  @override
  String get questions => 'Domande';

  @override
  String get personal => 'Personale:';

  @override
  String get giftLabel => 'Regalo:';

  @override
  String totalQuestions(int count) {
    return 'Totale: $count domande';
  }

  @override
  String get openCameraAndScan =>
      'Apri la tua fotocamera e scansiona la tua domanda';

  @override
  String get giftDialogTitle => 'Regalo';

  @override
  String get giftDialogDescription =>
      'Inserisci il numero di telefono o ID del tuo amico e seleziona un pacchetto regalo';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Seleziona pacchetto';

  @override
  String get enterPhoneOrId => 'Inserisci numero di telefono o ID';

  @override
  String get userNotFound => 'Questo numero di telefono/ID non è registrato';

  @override
  String get confirm => 'Conferma';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Sei sicuro di voler regalare \"$product\" a \"$name\" con numero di telefono/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Sì, regala';

  @override
  String get user => 'Utente';

  @override
  String get level => 'Livello';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Hai fatto $used domande oggi. Puoi fare $remaining domande in più per raggiungere il tuo obiettivo.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Hai fatto $used domande oggi. Hai raggiunto il tuo obiettivo giornaliero! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Puoi fare domande illimitate grazie al tuo abbonamento Pro';

  @override
  String get quotaFullPro =>
      'La quota è piena. Puoi fare domande illimitate con l\'abbonamento Pro.';

  @override
  String get noGiftPackagesAvailable =>
      'Nessun pacchetto regalo disponibile ancora';

  @override
  String get userNotFoundByPhone =>
      'Nessun utente trovato registrato con questo numero di telefono';

  @override
  String get userNotFoundById =>
      'Nessun utente trovato registrato con questo ID';

  @override
  String get noProductsAvailable => 'Nessun prodotto disponibile al momento';

  @override
  String get mostPopular => 'Più popolare';

  @override
  String get bestValue => 'Miglior valore';

  @override
  String get mostCredits => 'Più crediti';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Limite giornaliero: $limit domande';
  }

  @override
  String get priority => 'Priorità';

  @override
  String get errorProductInfoFailed =>
      'Le informazioni sul prodotto non possono essere caricate. Riprova.';

  @override
  String productPurchased(String productName) {
    return '$productName acquistato!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount crediti aggiunti';
  }

  @override
  String get friendPhoneNumber => 'Numero di telefono dell\'amico';

  @override
  String get friendId => 'ID dell\'amico';

  @override
  String get userIdHint => 'ID utente';

  @override
  String get phoneNumberRequired => 'Inserisci il numero di telefono';

  @override
  String get idRequired => 'Inserisci l\'ID';

  @override
  String get credits => 'crediti';

  @override
  String get photoQualityWarning =>
      'Assicurati che la foto sia nitida e il testo leggibile prima di inviare.';

  @override
  String get deleteAccount => 'Elimina Il Mio Account';

  @override
  String get deleteAccountTitle =>
      'Speriamo che tu non sia qui per eliminare il tuo account 😔';

  @override
  String get deleteAccountMessage =>
      'Se hai problemi, puoi inviare una richiesta di supporto dall\'app o inviarci una email a huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm =>
      'Sei sicuro di voler eliminare il tuo account?';

  @override
  String get deleteAccountCancel => 'Annulla';

  @override
  String get deleteAccountConfirmButton => 'Sì, elimina il mio account';

  @override
  String get deleteAccountSuccess =>
      'Il tuo account è stato eliminato. Ci piacerebbe rivederti.';

  @override
  String get deleteAccountError =>
      'Si è verificato un errore durante l\'eliminazione dell\'account';

  @override
  String get deleteAccountNoSession =>
      'Sessione utente non trovata. Accedi di nuovo.';

  @override
  String get copiedToClipboard => 'Copiato negli appunti';

  @override
  String get referralId => 'ID di Riferimento';

  @override
  String get referralIdHint => 'Inserisci l\'ID del tuo amico';

  @override
  String get referralIdInfo =>
      'Se inserisci un ID di riferimento, il tuo amico guadagnerà 2 crediti!';

  @override
  String get welcomeTitle => 'Benvenuto!';

  @override
  String get welcomeMessage =>
      'Grazie per esserti unito alla famiglia Bahamut!';

  @override
  String get deleteAccountCountdown => 'Attendi';

  @override
  String get termsAcceptancePrefix =>
      'Ho letto e accetto l\'Informativa sulla Privacy e i Termini di Servizio.';

  @override
  String get and => 'e';

  @override
  String get privacyPolicyAndTerms =>
      'Informativa sulla Privacy e Termini di Servizio';

  @override
  String get signInWithGoogle => 'Accedi con Google';

  @override
  String get signUpWithGoogle => 'Registrati con Google';

  @override
  String get termsAcceptanceForRegister =>
      'Ho letto e accetto l\'Informativa sulla Privacy e i Termini di Servizio.';

  @override
  String get optional => 'Opzionale';

  @override
  String get accountNotFound =>
      'Account non trovato. Si prega di registrarsi prima.';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeUpdated => 'Tema aggiornato';

  @override
  String get deleteAccountWarning => 'Questa azione non può essere annullata';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
