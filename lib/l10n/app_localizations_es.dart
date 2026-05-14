// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Soluciones inteligentes';

  @override
  String get registerAppBarTitle => 'Registrarse';

  @override
  String get registerTitle => 'Crear cuenta';

  @override
  String get registerSubtitle => 'Únete a Bahamut y resuelve tus preguntas';

  @override
  String get fullNameLabel => 'Nombre completo';

  @override
  String get fullNameHint => 'Tu nombre y apellido';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get emailHint => 'ejemplo@dominio.com';

  @override
  String get phoneLabel => 'Número de teléfono';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get passwordHint => 'Introduce tu contraseña';

  @override
  String get confirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get confirmPasswordHint => 'Vuelve a escribir tu contraseña';

  @override
  String get registerButton => 'Registrarse';

  @override
  String get or => 'o';

  @override
  String get loginTitle => 'Bienvenido';

  @override
  String get loginSubtitle => 'Inicia sesión en Bahamut';

  @override
  String get loginAppBarTitle => 'Iniciar sesión';

  @override
  String get notRegistered => '¿No tienes una cuenta?';

  @override
  String get registerLink => 'Registrarse';

  @override
  String get alreadyRegistered => '¿Ya estás registrado?';

  @override
  String get loginWithEmail => 'Iniciar sesión con correo';

  @override
  String get loginWithPhone => 'Iniciar sesión con teléfono';

  @override
  String get phoneLoginTitle => 'Iniciar sesión con teléfono';

  @override
  String get phoneLoginSubtitle => 'Introduce el código enviado a tu teléfono';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get phoneVerificationTitle => 'Verificación de teléfono';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Introduce el código de verificación enviado a $phoneNumber:';
  }

  @override
  String get newCodeSent => 'Nuevo código enviado';

  @override
  String get resendCode => 'Reenviar código';

  @override
  String get sendingCode => 'Enviando...';

  @override
  String get verify => 'Verificar';

  @override
  String get otpError => 'El código de verificación es incorrecto';

  @override
  String get otpExpired =>
      'El código de verificación ha expirado. Solicita un nuevo código.';

  @override
  String get otpInvalid => 'Código de verificación inválido';

  @override
  String get enter6DigitCode => 'Por favor, introduce el código de 6 dígitos';

  @override
  String get emailLoginTitle => 'Iniciar sesión con correo';

  @override
  String get emailOnlyLabel => 'Correo';

  @override
  String get cancel => 'Cancelar';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get searchCountry => 'Buscar país...';

  @override
  String get snackRegisterStarting => 'Iniciando registro...';

  @override
  String get snackPhone => 'Teléfono';

  @override
  String get snackSigningIn => 'Iniciando sesión...';

  @override
  String get snackEmail => 'Correo';

  @override
  String get validationFullNameRequired => 'El nombre completo es obligatorio';

  @override
  String get validationEmailRequired => 'El correo es obligatorio';

  @override
  String get validationEmailInvalid => 'Introduce un correo válido';

  @override
  String get validationPhoneRequired => 'El teléfono es obligatorio';

  @override
  String get validationPasswordRequired => 'La contraseña es obligatoria';

  @override
  String get validationPasswordMin =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get validationConfirmPasswordRequired => 'Confirma tu contraseña';

  @override
  String get validationPasswordMismatch => 'Las contraseñas no coinciden';

  @override
  String get dashboardTitle => 'Panel';

  @override
  String get welcomeBack => 'Bienvenido de nuevo';

  @override
  String get dailyQuota => 'Cuota de uso diaria';

  @override
  String get quotaRemaining => 'Restante';

  @override
  String get quotaUsed => 'Usado';

  @override
  String get proMember => 'Miembro Pro';

  @override
  String get freeMember => 'Miembro Gratuito';

  @override
  String get upgradeToPro => 'Actualizar a Pro';

  @override
  String get askQuestion => 'Hacer pregunta';

  @override
  String get myQuestions => 'Mis preguntas';

  @override
  String get reportError => 'Reportar error';

  @override
  String get support => 'Soporte';

  @override
  String get settings => 'Configuración';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get logoutConfirm => '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get loading => 'Cargando...';

  @override
  String get errorLoadingData => 'Ocurrió un error al cargar los datos';

  @override
  String get errorPhoneCheckFailed =>
      'Ocurrió un error al verificar el número de teléfono. Por favor, inténtalo de nuevo.';

  @override
  String get errorPhoneNotRegistered =>
      'Este número de teléfono no está registrado. Por favor, regístrate primero.';

  @override
  String get errorEmailNotRegistered =>
      'Esta dirección de correo no está registrada. Por favor, regístrate primero.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Esta dirección de correo ya está registrada. Por favor, inicia sesión.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Este número de teléfono ya está registrado. Por favor, inicia sesión.';

  @override
  String errorCodeNotSent(String error) {
    return 'No se pudo enviar el código: $error';
  }

  @override
  String get errorEmailEmpty => 'La dirección de correo no puede estar vacía';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Registro completado pero no se pudieron guardar algunos datos: $error';
  }

  @override
  String get successLogin => '¡Inicio de sesión exitoso!';

  @override
  String get errorPurchaseUnavailable =>
      'La compra no está disponible en este momento';

  @override
  String errorGeneric(String error) {
    return 'Error: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Ocurrió un error al cerrar sesión: $error';
  }

  @override
  String get upgradeToProMarket =>
      'Ve a la página de Mercado para membresía Pro';

  @override
  String get profileEditComingSoon => 'Edición de perfil próximamente';

  @override
  String get notificationSettingsComingSoon =>
      'Configuración de notificaciones próximamente';

  @override
  String get securitySettingsComingSoon =>
      'Configuración de seguridad próximamente';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get sendCreditToFriend =>
      'Función de enviar crédito a amigo próximamente';

  @override
  String get sendCredit => 'Enviar crédito';

  @override
  String get buy => 'Comprar';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => '¡Felicidades!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Créditos agregados a tu cuenta';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String get detailedStatsComingSoon =>
      'Estadísticas de uso detalladas próximamente';

  @override
  String get proMembershipComingSoon => 'Membresía Pro próximamente';

  @override
  String get retentionDetailsComingSoon => 'Detalles de retención próximamente';

  @override
  String get productivityDetailsComingSoon =>
      'Detalles de productividad próximamente';

  @override
  String opening(String title) {
    return 'Abriendo $title...';
  }

  @override
  String get remainingCredits => 'Créditos restantes';

  @override
  String get scanQuestionNow => 'Escanear una pregunta ahora';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Meta diaria de 2 preguntas: $used/$total';
  }

  @override
  String get todayUsage => 'Uso de hoy';

  @override
  String get retention => 'Retención';

  @override
  String get productivity => 'Productividad';

  @override
  String get dailyGoal => 'Meta diaria';

  @override
  String get clubs => 'Clubes';

  @override
  String get market => 'Mercado';

  @override
  String get profile => 'Perfil';

  @override
  String get home => 'Inicio';

  @override
  String get bahamutWorld => 'Mundo Bahamut';

  @override
  String get todayWhichLesson => '¿Qué lección abordamos hoy?';

  @override
  String get chatGreetingSubtitlePart1 => 'Envía una foto de tu pregunta';

  @override
  String get chatGreetingSubtitlePart2 => 'resolvámosla ahora mismo.';

  @override
  String get errorFileNotFound => 'Archivo seleccionado no encontrado';

  @override
  String get bahamutMember => 'Miembro de Bahamut';

  @override
  String get proMembershipActive => 'Membresía Pro activa';

  @override
  String get freeMembership => 'Membresía gratuita';

  @override
  String get upgrade => 'Actualizar';

  @override
  String get account => 'Cuenta';

  @override
  String get myPurchases => 'Mis compras';

  @override
  String get accountSettings => 'Configuración de cuenta';

  @override
  String get editProfileInfo => 'Editar información del perfil';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get security => 'Seguridad';

  @override
  String get restorePurchasesDescription =>
      'Si has eliminado y reinstalado la aplicación, presiona este botón para restaurar tus compras.';

  @override
  String get noPurchasesYet => 'Aún no hay compras';

  @override
  String get creditPackages => 'Paquetes de crédito';

  @override
  String get sendCreditToFriendTitle => 'Enviar crédito a amigo';

  @override
  String get sendCreditToFriendDescription => 'Envía crédito a tu amigo';

  @override
  String get sendCreditToFriendSubtitle =>
      'Regala créditos a tus seres queridos';

  @override
  String get purchasesRestored => 'Compras restauradas';

  @override
  String get solveQuestion => 'Resolver pregunta';

  @override
  String get chatGreeting => '¡Hola! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Envía una foto de tu pregunta,\nte explicaré la solución';

  @override
  String get receivingQuestion => 'Recibiendo tu pregunta...';

  @override
  String get solvingQuestion => 'Resolviendo tu pregunta...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Error al seleccionar foto: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Usa los botones de arriba para enviar una foto';

  @override
  String get selectFromGallery => 'Seleccionar de galería';

  @override
  String get takePhoto => 'Tomar foto';

  @override
  String get errorConnectionFailed =>
      'Error de conexión. Por favor, verifica tu conexión a internet.';

  @override
  String get errorTimeout =>
      'Tiempo de espera agotado. Por favor, inténtalo de nuevo.';

  @override
  String get errorFunctionNotFound =>
      'Función no encontrada. Por favor, inténtalo más tarde.';

  @override
  String get errorSolvingQuestion => 'Ocurrió un error al resolver la pregunta';

  @override
  String get photoSelected => 'Foto seleccionada';

  @override
  String get pressSendToSend => 'Presiona el botón de enviar para enviar';

  @override
  String get cropPhoto => 'Recortar foto';

  @override
  String get errorReportSuccess => 'Reporte de error enviado. ¡Gracias!';

  @override
  String get errorReportFailed => 'No se pudo enviar el reporte de error';

  @override
  String get aiWarningMessage =>
      'Bahamut puede cometer errores, por favor verifica las respuestas.';

  @override
  String get giftNote =>
      'Este paquete es solo para regalos. El comprador no puede usarlo.';

  @override
  String get giftNoteShort => 'Solo regalo';

  @override
  String get language => 'Idioma';

  @override
  String get theme => 'Tema';

  @override
  String get accountInfo => 'Información de cuenta';

  @override
  String get accountInfoSubtitle =>
      'Verifica tu teléfono y dirección de correo electrónico';

  @override
  String get privacy => 'Privacidad';

  @override
  String get termsOfService => 'Términos de Servicio';

  @override
  String get faq => 'Preguntas Frecuentes';

  @override
  String get changeName => 'Cambiar Nombre';

  @override
  String get newName => 'Nuevo nombre';

  @override
  String get save => 'Guardar';

  @override
  String get selectLanguage => 'Seleccionar Idioma';

  @override
  String get accountInformation => 'Información de Cuenta';

  @override
  String get email => 'Correo electrónico';

  @override
  String get phone => 'Teléfono';

  @override
  String get notSpecified => 'No especificado';

  @override
  String get verifyEmail => 'Verificar Correo';

  @override
  String get close => 'Cerrar';

  @override
  String get privacyPolicy => 'Política de Privacidad';

  @override
  String get privacyPolicyText =>
      'Bahamut valora tu privacidad. Las imágenes que envías se procesan solo para resolver preguntas y nunca se comparten con terceros. Todos tus datos se almacenan de forma segura.';

  @override
  String get privacyPolicyComingSoon =>
      'La política de privacidad detallada se agregará pronto.';

  @override
  String get termsOfServiceText =>
      'Al usar Bahamut, aceptas estos términos. La aplicación es para fines educativos y está diseñada para ayudar con tu trabajo académico.';

  @override
  String get termsOfServiceComingSoon =>
      'Los términos de servicio detallados se agregarán pronto.';

  @override
  String get themeSettingsComingSoon =>
      'La configuración del tema se agregará pronto';

  @override
  String get emailVerificationComingSoon =>
      'La función de verificación de correo electrónico se agregará pronto';

  @override
  String get welcomeGreeting => 'BIENVENIDO,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get gift => 'Regalo';

  @override
  String get giftNow => 'Regalar ahora';

  @override
  String get giftDescription => '¡Comparte educación, celebra el éxito!';

  @override
  String get giftSubtitle =>
      'Envía un regalo de inmediato para que tus amigos puedan resolver las preguntas en las que están atascados.';

  @override
  String get recentActivities => 'Actividades recientes';

  @override
  String get noActivitiesYet => 'Aún no hay actividades';

  @override
  String get dailyProgress => 'Progreso diario';

  @override
  String get today => 'Hoy';

  @override
  String get goal => 'Meta';

  @override
  String get solved => 'Resuelto';

  @override
  String get remaining => 'Restante';

  @override
  String get questions => 'Preguntas';

  @override
  String get personal => 'Personal:';

  @override
  String get giftLabel => 'Regalo:';

  @override
  String totalQuestions(int count) {
    return 'Total: $count preguntas';
  }

  @override
  String get openCameraAndScan => 'Abre tu cámara y escanea tu pregunta';

  @override
  String get giftDialogTitle => 'Regalo';

  @override
  String get giftDialogDescription =>
      'Ingresa el número de teléfono o ID de tu amigo y selecciona un paquete de regalo';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Seleccionar paquete';

  @override
  String get enterPhoneOrId => 'Ingresar número de teléfono o ID';

  @override
  String get userNotFound => 'Este número de teléfono/ID no está registrado';

  @override
  String get confirm => 'Confirmar';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return '¿Estás seguro de que quieres regalar \"$product\" a \"$name\" con número de teléfono/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Sí, regalar';

  @override
  String get user => 'Usuario';

  @override
  String get level => 'Nivel';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Hiciste $used preguntas hoy. Puedes hacer $remaining preguntas más para alcanzar tu meta.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Hiciste $used preguntas hoy. ¡Has alcanzado tu meta diaria! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Puedes hacer preguntas ilimitadas gracias a tu membresía Pro';

  @override
  String get quotaFullPro =>
      'La cuota está llena. Puedes hacer preguntas ilimitadas con membresía Pro.';

  @override
  String get noGiftPackagesAvailable =>
      'Aún no hay paquetes de regalo disponibles';

  @override
  String get userNotFoundByPhone =>
      'No se encontró ningún usuario registrado con este número de teléfono';

  @override
  String get userNotFoundById =>
      'No se encontró ningún usuario registrado con esta ID';

  @override
  String get noProductsAvailable =>
      'No hay productos disponibles en este momento';

  @override
  String get mostPopular => 'Más popular';

  @override
  String get bestValue => 'Mejor valor';

  @override
  String get mostCredits => 'Más créditos';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Límite diario: $limit preguntas';
  }

  @override
  String get priority => 'Prioridad';

  @override
  String get errorProductInfoFailed =>
      'No se pudieron cargar la información del producto. Por favor, inténtalo de nuevo.';

  @override
  String productPurchased(String productName) {
    return '¡$productName comprado!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount créditos agregados';
  }

  @override
  String get friendPhoneNumber => 'Número de teléfono del amigo';

  @override
  String get friendId => 'ID del amigo';

  @override
  String get userIdHint => 'ID de usuario';

  @override
  String get phoneNumberRequired => 'Por favor, ingresa el número de teléfono';

  @override
  String get idRequired => 'Por favor, ingresa la ID';

  @override
  String get credits => 'créditos';

  @override
  String get photoQualityWarning =>
      'Asegúrate de que la foto esté clara y el texto sea legible antes de enviar.';

  @override
  String get deleteAccount => 'Eliminar Mi Cuenta';

  @override
  String get deleteAccountTitle =>
      'Esperamos que no estés aquí para eliminar tu cuenta 😔';

  @override
  String get deleteAccountMessage =>
      'Si tienes algún problema, puedes enviar una solicitud de soporte desde la aplicación o enviarnos un correo electrónico a huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm =>
      '¿Estás seguro de que quieres eliminar tu cuenta?';

  @override
  String get deleteAccountCancel => 'Cancelar';

  @override
  String get deleteAccountConfirmButton => 'Sí, eliminar mi cuenta';

  @override
  String get deleteAccountSuccess =>
      'Tu cuenta ha sido eliminada. Nos encantaría verte de nuevo.';

  @override
  String get deleteAccountError => 'Ocurrió un error al eliminar la cuenta';

  @override
  String get deleteAccountNoSession =>
      'Sesión de usuario no encontrada. Por favor, inicia sesión nuevamente.';

  @override
  String get copiedToClipboard => 'Copiado al portapapeles';

  @override
  String get referralId => 'ID de Referencia';

  @override
  String get referralIdHint => 'Ingresa el ID de tu amigo';

  @override
  String get referralIdInfo =>
      '¡Si ingresas un ID de referencia, tu amigo ganará 2 créditos!';

  @override
  String get welcomeTitle => '¡Bienvenido!';

  @override
  String get welcomeMessage => '¡Gracias por unirte a la familia Bahamut!';

  @override
  String get deleteAccountCountdown => 'Espera';

  @override
  String get termsAcceptancePrefix =>
      'He leído y acepto la Política de Privacidad y los Términos de Servicio.';

  @override
  String get and => 'y';

  @override
  String get privacyPolicyAndTerms =>
      'Política de Privacidad y Términos de Servicio';

  @override
  String get signInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get signUpWithGoogle => 'Registrarse con Google';

  @override
  String get termsAcceptanceForRegister =>
      'He leído y acepto la Política de Privacidad y los Términos de Servicio.';

  @override
  String get optional => 'Opcional';

  @override
  String get accountNotFound =>
      'Cuenta no encontrada. Por favor, regístrate primero.';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeUpdated => 'Tema actualizado';

  @override
  String get deleteAccountWarning => 'Esta acción no se puede deshacer';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
