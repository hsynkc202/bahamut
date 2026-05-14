// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Solutions intelligentes';

  @override
  String get registerAppBarTitle => 'S’inscrire';

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get registerSubtitle => 'Rejoins Bahamut et résous tes questions';

  @override
  String get fullNameLabel => 'Nom complet';

  @override
  String get fullNameHint => 'Prénom et nom';

  @override
  String get emailLabel => 'Adresse e-mail';

  @override
  String get emailHint => 'exemple@domaine.com';

  @override
  String get phoneLabel => 'Numéro de téléphone';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get passwordHint => 'Saisis ton mot de passe';

  @override
  String get confirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get confirmPasswordHint => 'Ressaisis ton mot de passe';

  @override
  String get registerButton => 'S’inscrire';

  @override
  String get or => 'ou';

  @override
  String get loginTitle => 'Bienvenue';

  @override
  String get loginSubtitle => 'Connectez-vous à Bahamut';

  @override
  String get loginAppBarTitle => 'Connexion';

  @override
  String get notRegistered => 'Vous n\'avez pas de compte?';

  @override
  String get registerLink => 'S\'inscrire';

  @override
  String get alreadyRegistered => 'Déjà inscrit ?';

  @override
  String get loginWithEmail => 'Se connecter avec e-mail';

  @override
  String get loginWithPhone => 'Se connecter avec téléphone';

  @override
  String get phoneLoginTitle => 'Connexion par téléphone';

  @override
  String get phoneLoginSubtitle => 'Entrez le code envoyé à votre téléphone';

  @override
  String get sendCode => 'Envoyer le code';

  @override
  String get phoneVerificationTitle => 'Vérification téléphonique';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Entrez le code de vérification envoyé à $phoneNumber:';
  }

  @override
  String get newCodeSent => 'Nouveau code envoyé';

  @override
  String get resendCode => 'Renvoyer le code';

  @override
  String get sendingCode => 'Envoi en cours...';

  @override
  String get verify => 'Vérifier';

  @override
  String get otpError => 'Le code de vérification est incorrect';

  @override
  String get otpExpired =>
      'Le code de vérification a expiré. Veuillez demander un nouveau code.';

  @override
  String get otpInvalid => 'Code de vérification invalide';

  @override
  String get enter6DigitCode => 'Veuillez entrer le code à 6 chiffres';

  @override
  String get emailLoginTitle => 'Connexion par e-mail';

  @override
  String get emailOnlyLabel => 'E-mail';

  @override
  String get cancel => 'Annuler';

  @override
  String get signIn => 'Se connecter';

  @override
  String get searchCountry => 'Rechercher un pays...';

  @override
  String get snackRegisterStarting => 'Démarrage de l’inscription...';

  @override
  String get snackPhone => 'Téléphone';

  @override
  String get snackSigningIn => 'Connexion en cours...';

  @override
  String get snackEmail => 'E-mail';

  @override
  String get validationFullNameRequired => 'Le nom complet est requis';

  @override
  String get validationEmailRequired => 'L’e-mail est requis';

  @override
  String get validationEmailInvalid => 'Saisis un e-mail valide';

  @override
  String get validationPhoneRequired => 'Le numéro de téléphone est requis';

  @override
  String get validationPasswordRequired => 'Le mot de passe est requis';

  @override
  String get validationPasswordMin =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get validationConfirmPasswordRequired =>
      'Veuillez confirmer votre mot de passe';

  @override
  String get validationPasswordMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get dashboardTitle => 'Tableau de bord';

  @override
  String get welcomeBack => 'Bon retour';

  @override
  String get dailyQuota => 'Quota d\'utilisation quotidien';

  @override
  String get quotaRemaining => 'Restant';

  @override
  String get quotaUsed => 'Utilisé';

  @override
  String get proMember => 'Membre Pro';

  @override
  String get freeMember => 'Membre gratuit';

  @override
  String get upgradeToPro => 'Passer à Pro';

  @override
  String get askQuestion => 'Poser une question';

  @override
  String get myQuestions => 'Mes questions';

  @override
  String get reportError => 'Signaler une erreur';

  @override
  String get support => 'Support';

  @override
  String get settings => 'Paramètres';

  @override
  String get logout => 'Déconnexion';

  @override
  String get logoutConfirm => 'Êtes-vous sûr de vouloir vous déconnecter?';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get loading => 'Chargement...';

  @override
  String get errorLoadingData =>
      'Une erreur s\'est produite lors du chargement des données';

  @override
  String get errorPhoneCheckFailed =>
      'Une erreur s\'est produite lors de la vérification du numéro de téléphone. Veuillez réessayer.';

  @override
  String get errorPhoneNotRegistered =>
      'Ce numéro de téléphone n\'est pas enregistré. Veuillez vous inscrire d\'abord.';

  @override
  String get errorEmailNotRegistered =>
      'Cette adresse e-mail n\'est pas enregistrée. Veuillez vous inscrire d\'abord.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Cette adresse e-mail est déjà enregistrée. Veuillez vous connecter.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Ce numéro de téléphone est déjà enregistré. Veuillez vous connecter.';

  @override
  String errorCodeNotSent(String error) {
    return 'Le code n\'a pas pu être envoyé: $error';
  }

  @override
  String get errorEmailEmpty => 'L\'adresse e-mail ne peut pas être vide';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Inscription terminée mais certaines informations n\'ont pas pu être enregistrées: $error';
  }

  @override
  String get successLogin => 'Connexion réussie!';

  @override
  String get errorPurchaseUnavailable =>
      'L\'achat n\'est pas disponible pour le moment';

  @override
  String errorGeneric(String error) {
    return 'Erreur: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Une erreur s\'est produite lors de la déconnexion: $error';
  }

  @override
  String get upgradeToProMarket =>
      'Allez à la page Marché pour l\'adhésion Pro';

  @override
  String get profileEditComingSoon => 'Modification du profil à venir';

  @override
  String get notificationSettingsComingSoon =>
      'Paramètres de notification à venir';

  @override
  String get securitySettingsComingSoon => 'Paramètres de sécurité à venir';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get sendCreditToFriend =>
      'Fonction d\'envoi de crédit à un ami à venir';

  @override
  String get sendCredit => 'Envoyer un crédit';

  @override
  String get buy => 'Acheter';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'Félicitations!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Crédits ajoutés à votre compte';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get detailedStatsComingSoon =>
      'Statistiques d\'utilisation détaillées à venir';

  @override
  String get proMembershipComingSoon => 'Adhésion Pro à venir';

  @override
  String get retentionDetailsComingSoon => 'Détails de rétention à venir';

  @override
  String get productivityDetailsComingSoon => 'Détails de productivité à venir';

  @override
  String opening(String title) {
    return 'Ouverture de $title...';
  }

  @override
  String get remainingCredits => 'Crédits restants';

  @override
  String get scanQuestionNow => 'Scannez une question maintenant';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Objectif quotidien de 2 questions: $used/$total';
  }

  @override
  String get todayUsage => 'Utilisation d\'aujourd\'hui';

  @override
  String get retention => 'Rétention';

  @override
  String get productivity => 'Productivité';

  @override
  String get dailyGoal => 'Objectif quotidien';

  @override
  String get clubs => 'Clubs';

  @override
  String get market => 'Marché';

  @override
  String get profile => 'Profil';

  @override
  String get home => 'Accueil';

  @override
  String get bahamutWorld => 'Monde Bahamut';

  @override
  String get todayWhichLesson => 'Quelle leçon abordons-nous aujourd\'hui?';

  @override
  String get chatGreetingSubtitlePart1 => 'Envoyez une photo de votre question';

  @override
  String get chatGreetingSubtitlePart2 => 'résolvons-la tout de suite.';

  @override
  String get errorFileNotFound => 'Fichier sélectionné introuvable';

  @override
  String get bahamutMember => 'Membre Bahamut';

  @override
  String get proMembershipActive => 'Adhésion Pro active';

  @override
  String get freeMembership => 'Adhésion gratuite';

  @override
  String get upgrade => 'Mettre à niveau';

  @override
  String get account => 'Compte';

  @override
  String get myPurchases => 'Mes achats';

  @override
  String get accountSettings => 'Paramètres du compte';

  @override
  String get editProfileInfo => 'Modifier les informations du profil';

  @override
  String get notifications => 'Notifications';

  @override
  String get security => 'Sécurité';

  @override
  String get restorePurchasesDescription =>
      'Si vous avez supprimé et réinstallé l\'application, appuyez sur ce bouton pour restaurer vos achats.';

  @override
  String get noPurchasesYet => 'Aucun achat pour le moment';

  @override
  String get creditPackages => 'Forfaits de crédit';

  @override
  String get sendCreditToFriendTitle => 'Envoyer un crédit à un ami';

  @override
  String get sendCreditToFriendDescription => 'Envoyez un crédit à votre ami';

  @override
  String get sendCreditToFriendSubtitle => 'Offrez des crédits à vos proches';

  @override
  String get purchasesRestored => 'Achats restaurés';

  @override
  String get solveQuestion => 'Résoudre la question';

  @override
  String get chatGreeting => 'Bonjour! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Envoyez une photo de votre question,\nje vous expliquerai la solution';

  @override
  String get receivingQuestion => 'Réception de votre question...';

  @override
  String get solvingQuestion => 'Résolution de votre question...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Erreur lors de la sélection de la photo: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Utilisez les boutons ci-dessus pour envoyer une photo';

  @override
  String get selectFromGallery => 'Sélectionner dans la galerie';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get errorConnectionFailed =>
      'Erreur de connexion. Veuillez vérifier votre connexion Internet.';

  @override
  String get errorTimeout => 'Délai d\'attente dépassé. Veuillez réessayer.';

  @override
  String get errorFunctionNotFound =>
      'Fonction introuvable. Veuillez réessayer plus tard.';

  @override
  String get errorSolvingQuestion =>
      'Une erreur s\'est produite lors de la résolution de la question';

  @override
  String get photoSelected => 'Photo sélectionnée';

  @override
  String get pressSendToSend => 'Appuyez sur le bouton d\'envoi pour envoyer';

  @override
  String get cropPhoto => 'Recadrer la photo';

  @override
  String get errorReportSuccess => 'Rapport d\'erreur envoyé. Merci!';

  @override
  String get errorReportFailed => 'Échec de l\'envoi du rapport d\'erreur';

  @override
  String get aiWarningMessage =>
      'Bahamut peut faire des erreurs, veuillez vérifier les réponses.';

  @override
  String get giftNote =>
      'Ce paquet est uniquement pour les cadeaux. L\'acheteur ne peut pas l\'utiliser.';

  @override
  String get giftNoteShort => 'Cadeau uniquement';

  @override
  String get language => 'Langue';

  @override
  String get theme => 'Thème';

  @override
  String get accountInfo => 'Informations du compte';

  @override
  String get accountInfoSubtitle =>
      'Vérifiez votre numéro de téléphone et votre adresse e-mail';

  @override
  String get privacy => 'Confidentialité';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get faq => 'Questions fréquemment posées';

  @override
  String get changeName => 'Changer le nom';

  @override
  String get newName => 'Nouveau nom';

  @override
  String get save => 'Enregistrer';

  @override
  String get selectLanguage => 'Sélectionner la langue';

  @override
  String get accountInformation => 'Informations du compte';

  @override
  String get email => 'E-mail';

  @override
  String get phone => 'Téléphone';

  @override
  String get notSpecified => 'Non spécifié';

  @override
  String get verifyEmail => 'Vérifier l\'e-mail';

  @override
  String get close => 'Fermer';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get privacyPolicyText =>
      'Bahamut accorde de l\'importance à votre vie privée. Les images que vous envoyez sont traitées uniquement pour résoudre des questions et ne sont jamais partagées avec des tiers. Toutes vos données sont stockées en toute sécurité.';

  @override
  String get privacyPolicyComingSoon =>
      'La politique de confidentialité détaillée sera ajoutée prochainement.';

  @override
  String get termsOfServiceText =>
      'En utilisant Bahamut, vous acceptez ces conditions. L\'application est à des fins éducatives et conçue pour vous aider dans votre travail académique.';

  @override
  String get termsOfServiceComingSoon =>
      'Les conditions d\'utilisation détaillées seront ajoutées prochainement.';

  @override
  String get themeSettingsComingSoon =>
      'Les paramètres du thème seront ajoutés prochainement';

  @override
  String get emailVerificationComingSoon =>
      'La fonction de vérification par e-mail sera ajoutée prochainement';

  @override
  String get welcomeGreeting => 'BIENVENUE,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get gift => 'Cadeau';

  @override
  String get giftNow => 'Offrir maintenant';

  @override
  String get giftDescription => 'Partagez l\'éducation, célébrez le succès!';

  @override
  String get giftSubtitle =>
      'Envoyez un cadeau tout de suite pour que vos amis puissent résoudre les questions sur lesquelles ils sont bloqués.';

  @override
  String get recentActivities => 'Activités récentes';

  @override
  String get noActivitiesYet => 'Aucune activité pour le moment';

  @override
  String get dailyProgress => 'Progrès quotidien';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get goal => 'Objectif';

  @override
  String get solved => 'Résolu';

  @override
  String get remaining => 'Restant';

  @override
  String get questions => 'Questions';

  @override
  String get personal => 'Personnel:';

  @override
  String get giftLabel => 'Cadeau:';

  @override
  String totalQuestions(int count) {
    return 'Total: $count questions';
  }

  @override
  String get openCameraAndScan =>
      'Ouvrez votre appareil photo et scannez votre question';

  @override
  String get giftDialogTitle => 'Cadeau';

  @override
  String get giftDialogDescription =>
      'Entrez le numéro de téléphone ou l\'ID de votre ami et sélectionnez un paquet cadeau';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Sélectionner un paquet';

  @override
  String get enterPhoneOrId => 'Entrer le numéro de téléphone ou l\'ID';

  @override
  String get userNotFound => 'Ce numéro de téléphone/ID n\'est pas enregistré';

  @override
  String get confirm => 'Confirmer';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Êtes-vous sûr de vouloir offrir \"$product\" à \"$name\" avec le numéro de téléphone/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Oui, offrir';

  @override
  String get user => 'Utilisateur';

  @override
  String get level => 'Niveau';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Vous avez posé $used questions aujourd\'hui. Vous pouvez poser $remaining questions de plus pour atteindre votre objectif.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Vous avez posé $used questions aujourd\'hui. Vous avez atteint votre objectif quotidien! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Vous pouvez poser des questions illimitées grâce à votre adhésion Pro';

  @override
  String get quotaFullPro =>
      'Le quota est plein. Vous pouvez poser des questions illimitées avec l\'adhésion Pro.';

  @override
  String get noGiftPackagesAvailable =>
      'Aucun paquet cadeau disponible pour le moment';

  @override
  String get userNotFoundByPhone =>
      'Aucun utilisateur trouvé enregistré avec ce numéro de téléphone';

  @override
  String get userNotFoundById =>
      'Aucun utilisateur trouvé enregistré avec cet ID';

  @override
  String get noProductsAvailable => 'Aucun produit disponible pour le moment';

  @override
  String get mostPopular => 'Le plus populaire';

  @override
  String get bestValue => 'Meilleure valeur';

  @override
  String get mostCredits => 'Plus de crédits';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Limite quotidienne: $limit questions';
  }

  @override
  String get priority => 'Priorité';

  @override
  String get errorProductInfoFailed =>
      'Les informations sur le produit n\'ont pas pu être chargées. Veuillez réessayer.';

  @override
  String productPurchased(String productName) {
    return '$productName acheté!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount crédits ajoutés';
  }

  @override
  String get friendPhoneNumber => 'Numéro de téléphone de l\'ami';

  @override
  String get friendId => 'ID de l\'ami';

  @override
  String get userIdHint => 'ID utilisateur';

  @override
  String get phoneNumberRequired => 'Veuillez entrer le numéro de téléphone';

  @override
  String get idRequired => 'Veuillez entrer l\'ID';

  @override
  String get credits => 'crédits';

  @override
  String get photoQualityWarning =>
      'Assurez-vous que la photo est claire et que le texte est lisible avant d\'envoyer.';

  @override
  String get deleteAccount => 'Supprimer Mon Compte';

  @override
  String get deleteAccountTitle =>
      'Nous espérons que vous n\'êtes pas ici pour supprimer votre compte 😔';

  @override
  String get deleteAccountMessage =>
      'Si vous avez des problèmes, vous pouvez envoyer une demande de support depuis l\'application ou nous envoyer un e-mail à huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm =>
      'Êtes-vous sûr de vouloir supprimer votre compte?';

  @override
  String get deleteAccountCancel => 'Annuler';

  @override
  String get deleteAccountConfirmButton => 'Oui, supprimer mon compte';

  @override
  String get deleteAccountSuccess =>
      'Votre compte a été supprimé. Nous aimerions vous revoir.';

  @override
  String get deleteAccountError =>
      'Une erreur s\'est produite lors de la suppression du compte';

  @override
  String get deleteAccountNoSession =>
      'Session utilisateur introuvable. Veuillez vous reconnecter.';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get referralId => 'ID de Parrainage';

  @override
  String get referralIdHint => 'Entrez l\'ID de votre ami';

  @override
  String get referralIdInfo =>
      'Si vous entrez un ID de parrainage, votre ami gagnera 2 crédits!';

  @override
  String get welcomeTitle => 'Bienvenue!';

  @override
  String get welcomeMessage => 'Merci d\'avoir rejoint la famille Bahamut!';

  @override
  String get deleteAccountCountdown => 'Attendre';

  @override
  String get termsAcceptancePrefix =>
      'J\'ai lu et j\'accepte la Politique de Confidentialité et les Conditions d\'Utilisation.';

  @override
  String get and => 'et';

  @override
  String get privacyPolicyAndTerms =>
      'Politique de Confidentialité et Conditions d\'Utilisation';

  @override
  String get signInWithGoogle => 'Se connecter avec Google';

  @override
  String get signUpWithGoogle => 'S\'inscrire avec Google';

  @override
  String get termsAcceptanceForRegister =>
      'J\'ai lu et j\'accepte la Politique de Confidentialité et les Conditions d\'Utilisation.';

  @override
  String get optional => 'Optionnel';

  @override
  String get accountNotFound =>
      'Compte introuvable. Veuillez d\'abord vous inscrire.';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeUpdated => 'Thème mis à jour';

  @override
  String get deleteAccountWarning => 'Cette action ne peut pas être annulée';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
