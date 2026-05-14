// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Soluções Inteligentes';

  @override
  String get registerAppBarTitle => 'Cadastrar';

  @override
  String get registerTitle => 'Criar conta';

  @override
  String get registerSubtitle => 'Junte-se ao Bahamut e resolva suas perguntas';

  @override
  String get fullNameLabel => 'Nome completo';

  @override
  String get fullNameHint => 'Seu nome e sobrenome';

  @override
  String get emailLabel => 'Endereço de e-mail';

  @override
  String get emailHint => 'exemplo@dominio.com';

  @override
  String get phoneLabel => 'Número de telefone';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get passwordHint => 'Digite sua senha';

  @override
  String get confirmPasswordLabel => 'Confirmar senha';

  @override
  String get confirmPasswordHint => 'Digite sua senha novamente';

  @override
  String get registerButton => 'Cadastrar';

  @override
  String get or => 'ou';

  @override
  String get loginTitle => 'Bem-vindo';

  @override
  String get loginSubtitle => 'Entre no Bahamut';

  @override
  String get loginAppBarTitle => 'Entrar';

  @override
  String get notRegistered => 'Não tem uma conta?';

  @override
  String get registerLink => 'Cadastrar';

  @override
  String get alreadyRegistered => 'Já está cadastrado?';

  @override
  String get loginWithEmail => 'Entrar com e-mail';

  @override
  String get loginWithPhone => 'Entrar com telefone';

  @override
  String get phoneLoginTitle => 'Entrar com telefone';

  @override
  String get phoneLoginSubtitle => 'Digite o código enviado para seu telefone';

  @override
  String get sendCode => 'Enviar código';

  @override
  String get phoneVerificationTitle => 'Verificação de telefone';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Digite o código de verificação enviado para $phoneNumber:';
  }

  @override
  String get newCodeSent => 'Novo código enviado';

  @override
  String get resendCode => 'Reenviar código';

  @override
  String get sendingCode => 'Enviando...';

  @override
  String get verify => 'Verificar';

  @override
  String get otpError => 'Código de verificação incorreto';

  @override
  String get otpExpired =>
      'Código de verificação expirado. Solicite um novo código.';

  @override
  String get otpInvalid => 'Código de verificação inválido';

  @override
  String get enter6DigitCode => 'Digite o código de 6 dígitos';

  @override
  String get emailLoginTitle => 'Entrar com e-mail';

  @override
  String get emailOnlyLabel => 'E-mail';

  @override
  String get cancel => 'Cancelar';

  @override
  String get signIn => 'Entrar';

  @override
  String get searchCountry => 'Buscar país...';

  @override
  String get snackRegisterStarting => 'Iniciando cadastro...';

  @override
  String get snackPhone => 'Telefone';

  @override
  String get snackSigningIn => 'Entrando...';

  @override
  String get snackEmail => 'E-mail';

  @override
  String get validationFullNameRequired => 'Nome completo é obrigatório';

  @override
  String get validationEmailRequired => 'E-mail é obrigatório';

  @override
  String get validationEmailInvalid => 'Digite um e-mail válido';

  @override
  String get validationPhoneRequired => 'Número de telefone é obrigatório';

  @override
  String get validationPasswordRequired => 'Senha é obrigatória';

  @override
  String get validationPasswordMin =>
      'A senha deve ter pelo menos 6 caracteres';

  @override
  String get validationConfirmPasswordRequired => 'Confirme sua senha';

  @override
  String get validationPasswordMismatch => 'As senhas não coincidem';

  @override
  String get dashboardTitle => 'Painel';

  @override
  String get welcomeBack => 'Bem-vindo de volta';

  @override
  String get dailyQuota => 'Cota de uso diária';

  @override
  String get quotaRemaining => 'Restante';

  @override
  String get quotaUsed => 'Usado';

  @override
  String get proMember => 'Membro Pro';

  @override
  String get freeMember => 'Membro Gratuito';

  @override
  String get upgradeToPro => 'Atualizar para Pro';

  @override
  String get askQuestion => 'Fazer pergunta';

  @override
  String get myQuestions => 'Minhas perguntas';

  @override
  String get reportError => 'Reportar erro';

  @override
  String get support => 'Suporte';

  @override
  String get settings => 'Configurações';

  @override
  String get logout => 'Sair';

  @override
  String get logoutConfirm => 'Tem certeza de que deseja sair?';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get loading => 'Carregando...';

  @override
  String get errorLoadingData => 'Ocorreu um erro ao carregar os dados';

  @override
  String get errorPhoneCheckFailed =>
      'Ocorreu um erro ao verificar o número de telefone. Tente novamente.';

  @override
  String get errorPhoneNotRegistered =>
      'Este número de telefone não está cadastrado. Cadastre-se primeiro.';

  @override
  String get errorEmailNotRegistered =>
      'Este endereço de e-mail não está cadastrado. Cadastre-se primeiro.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Este endereço de e-mail já está cadastrado. Entre.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Este número de telefone já está cadastrado. Entre.';

  @override
  String errorCodeNotSent(String error) {
    return 'O código não pôde ser enviado: $error';
  }

  @override
  String get errorEmailEmpty => 'O endereço de e-mail não pode estar vazio';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Cadastro concluído, mas algumas informações não puderam ser salvas: $error';
  }

  @override
  String get successLogin => 'Login bem-sucedido!';

  @override
  String get errorPurchaseUnavailable =>
      'A compra não está disponível no momento';

  @override
  String errorGeneric(String error) {
    return 'Erro: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Ocorreu um erro ao sair: $error';
  }

  @override
  String get upgradeToProMarket =>
      'Vá para a página do Mercado para assinatura Pro';

  @override
  String get profileEditComingSoon => 'Edição de perfil em breve';

  @override
  String get notificationSettingsComingSoon =>
      'Configurações de notificação em breve';

  @override
  String get securitySettingsComingSoon =>
      'Configurações de segurança em breve';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get sendCreditToFriend =>
      'Função de enviar crédito para amigo em breve';

  @override
  String get sendCredit => 'Enviar crédito';

  @override
  String get buy => 'Comprar';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'Parabéns!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Créditos adicionados à sua conta';
  }

  @override
  String get retry => 'Tentar novamente';

  @override
  String get detailedStatsComingSoon =>
      'Estatísticas de uso detalhadas em breve';

  @override
  String get proMembershipComingSoon => 'Assinatura Pro em breve';

  @override
  String get retentionDetailsComingSoon => 'Detalhes de retenção em breve';

  @override
  String get productivityDetailsComingSoon =>
      'Detalhes de produtividade em breve';

  @override
  String opening(String title) {
    return 'Abrindo $title...';
  }

  @override
  String get remainingCredits => 'Créditos restantes';

  @override
  String get scanQuestionNow => 'Escaneie uma pergunta agora';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Meta diária de 2 perguntas: $used/$total';
  }

  @override
  String get todayUsage => 'Uso de hoje';

  @override
  String get retention => 'Retenção';

  @override
  String get productivity => 'Produtividade';

  @override
  String get dailyGoal => 'Meta diária';

  @override
  String get clubs => 'Clubes';

  @override
  String get market => 'Mercado';

  @override
  String get profile => 'Perfil';

  @override
  String get home => 'Início';

  @override
  String get bahamutWorld => 'Mundo Bahamut';

  @override
  String get todayWhichLesson => 'Qual lição vamos abordar hoje?';

  @override
  String get chatGreetingSubtitlePart1 => 'Envie uma foto da sua pergunta';

  @override
  String get chatGreetingSubtitlePart2 => 'vamos resolver agora mesmo.';

  @override
  String get errorFileNotFound => 'Arquivo selecionado não encontrado';

  @override
  String get bahamutMember => 'Membro Bahamut';

  @override
  String get proMembershipActive => 'Assinatura Pro ativa';

  @override
  String get freeMembership => 'Assinatura gratuita';

  @override
  String get upgrade => 'Atualizar';

  @override
  String get account => 'Conta';

  @override
  String get myPurchases => 'Minhas compras';

  @override
  String get accountSettings => 'Configurações da conta';

  @override
  String get editProfileInfo => 'Editar informações do perfil';

  @override
  String get notifications => 'Notificações';

  @override
  String get security => 'Segurança';

  @override
  String get restorePurchasesDescription =>
      'Se você excluiu e reinstalou o aplicativo, pressione este botão para restaurar suas compras.';

  @override
  String get noPurchasesYet => 'Nenhuma compra ainda';

  @override
  String get creditPackages => 'Pacotes de crédito';

  @override
  String get sendCreditToFriendTitle => 'Enviar crédito para amigo';

  @override
  String get sendCreditToFriendDescription => 'Envie crédito para seu amigo';

  @override
  String get sendCreditToFriendSubtitle =>
      'Presenteie créditos para seus entes queridos';

  @override
  String get purchasesRestored => 'Compras restauradas';

  @override
  String get solveQuestion => 'Resolver pergunta';

  @override
  String get chatGreeting => 'Olá! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Envie uma foto da sua pergunta,\nVou explicar a solução para você';

  @override
  String get receivingQuestion => 'Recebendo sua pergunta...';

  @override
  String get solvingQuestion => 'Resolvendo sua pergunta...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Erro ao selecionar foto: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Use os botões acima para enviar uma foto';

  @override
  String get selectFromGallery => 'Selecionar da galeria';

  @override
  String get takePhoto => 'Tirar foto';

  @override
  String get errorConnectionFailed =>
      'Erro de conexão. Verifique sua conexão com a internet.';

  @override
  String get errorTimeout => 'Tempo esgotado. Tente novamente.';

  @override
  String get errorFunctionNotFound =>
      'Função não encontrada. Tente novamente mais tarde.';

  @override
  String get errorSolvingQuestion => 'Ocorreu um erro ao resolver a pergunta';

  @override
  String get photoSelected => 'Foto selecionada';

  @override
  String get pressSendToSend => 'Pressione o botão enviar para enviar';

  @override
  String get cropPhoto => 'Cortar foto';

  @override
  String get errorReportSuccess => 'Relatório de erro enviado. Obrigado!';

  @override
  String get errorReportFailed => 'Falha ao enviar relatório de erro';

  @override
  String get aiWarningMessage =>
      'Bahamut pode cometer erros, verifique as respostas.';

  @override
  String get giftNote =>
      'Este pacote é apenas para presentes. O comprador não pode usá-lo.';

  @override
  String get giftNoteShort => 'Apenas presente';

  @override
  String get language => 'Idioma';

  @override
  String get theme => 'Tema';

  @override
  String get accountInfo => 'Informações da conta';

  @override
  String get accountInfoSubtitle =>
      'Verifique seu telefone e endereço de e-mail';

  @override
  String get privacy => 'Privacidade';

  @override
  String get termsOfService => 'Termos de Serviço';

  @override
  String get faq => 'Perguntas Frequentes';

  @override
  String get changeName => 'Alterar Nome';

  @override
  String get newName => 'Novo nome';

  @override
  String get save => 'Salvar';

  @override
  String get selectLanguage => 'Selecionar Idioma';

  @override
  String get accountInformation => 'Informações da Conta';

  @override
  String get email => 'E-mail';

  @override
  String get phone => 'Telefone';

  @override
  String get notSpecified => 'Não especificado';

  @override
  String get verifyEmail => 'Verificar E-mail';

  @override
  String get close => 'Fechar';

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String get privacyPolicyText =>
      'Bahamut valoriza sua privacidade. As imagens que você envia são processadas apenas para resolver perguntas e nunca são compartilhadas com terceiros. Todos os seus dados são armazenados com segurança.';

  @override
  String get privacyPolicyComingSoon =>
      'A política de privacidade detalhada será adicionada em breve.';

  @override
  String get termsOfServiceText =>
      'Ao usar Bahamut, você concorda com estes termos. O aplicativo é para fins educacionais e projetado para ajudar com seu trabalho acadêmico.';

  @override
  String get termsOfServiceComingSoon =>
      'Os termos de serviço detalhados serão adicionados em breve.';

  @override
  String get themeSettingsComingSoon =>
      'As configurações do tema serão adicionadas em breve';

  @override
  String get emailVerificationComingSoon =>
      'A função de verificação de e-mail será adicionada em breve';

  @override
  String get welcomeGreeting => 'BEM-VINDO,';

  @override
  String get premium => 'PREMIUM';

  @override
  String get seeAll => 'Ver tudo';

  @override
  String get gift => 'Presente';

  @override
  String get giftNow => 'Presentear agora';

  @override
  String get giftDescription => 'Compartilhe educação, celebre o sucesso!';

  @override
  String get giftSubtitle =>
      'Envie um presente imediatamente para que seus amigos possam resolver as perguntas em que estão presos.';

  @override
  String get recentActivities => 'Atividades recentes';

  @override
  String get noActivitiesYet => 'Nenhuma atividade ainda';

  @override
  String get dailyProgress => 'Progresso diário';

  @override
  String get today => 'Hoje';

  @override
  String get goal => 'Meta';

  @override
  String get solved => 'Resolvido';

  @override
  String get remaining => 'Restante';

  @override
  String get questions => 'Perguntas';

  @override
  String get personal => 'Pessoal:';

  @override
  String get giftLabel => 'Presente:';

  @override
  String totalQuestions(int count) {
    return 'Total: $count perguntas';
  }

  @override
  String get openCameraAndScan => 'Abra sua câmera e escaneie sua pergunta';

  @override
  String get giftDialogTitle => 'Presente';

  @override
  String get giftDialogDescription =>
      'Digite o número de telefone ou ID do seu amigo e selecione um pacote de presente';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Selecionar pacote';

  @override
  String get enterPhoneOrId => 'Digite o número de telefone ou ID';

  @override
  String get userNotFound => 'Este número de telefone/ID não está cadastrado';

  @override
  String get confirm => 'Confirmar';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Tem certeza de que deseja presentear \"$product\" para \"$name\" com número de telefone/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Sim, presentear';

  @override
  String get user => 'Usuário';

  @override
  String get level => 'Nível';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Você fez $used perguntas hoje. Você pode fazer $remaining perguntas a mais para atingir sua meta.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Você fez $used perguntas hoje. Você atingiu sua meta diária! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Você pode fazer perguntas ilimitadas graças à sua assinatura Pro';

  @override
  String get quotaFullPro =>
      'A cota está cheia. Você pode fazer perguntas ilimitadas com assinatura Pro.';

  @override
  String get noGiftPackagesAvailable =>
      'Nenhum pacote de presente disponível ainda';

  @override
  String get userNotFoundByPhone =>
      'Nenhum usuário encontrado cadastrado com este número de telefone';

  @override
  String get userNotFoundById =>
      'Nenhum usuário encontrado cadastrado com este ID';

  @override
  String get noProductsAvailable => 'Nenhum produto disponível no momento';

  @override
  String get mostPopular => 'Mais popular';

  @override
  String get bestValue => 'Melhor valor';

  @override
  String get mostCredits => 'Mais créditos';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Limite diário: $limit perguntas';
  }

  @override
  String get priority => 'Prioridade';

  @override
  String get errorProductInfoFailed =>
      'As informações do produto não puderam ser carregadas. Tente novamente.';

  @override
  String productPurchased(String productName) {
    return '$productName comprado!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount créditos adicionados';
  }

  @override
  String get friendPhoneNumber => 'Número de telefone do amigo';

  @override
  String get friendId => 'ID do amigo';

  @override
  String get userIdHint => 'ID do usuário';

  @override
  String get phoneNumberRequired => 'Digite o número de telefone';

  @override
  String get idRequired => 'Digite o ID';

  @override
  String get credits => 'créditos';

  @override
  String get photoQualityWarning =>
      'Certifique-se de que a foto está clara e o texto está legível antes de enviar.';

  @override
  String get deleteAccount => 'Excluir Minha Conta';

  @override
  String get deleteAccountTitle =>
      'Esperamos que você não esteja aqui para excluir sua conta 😔';

  @override
  String get deleteAccountMessage =>
      'Se você tiver algum problema, pode enviar uma solicitação de suporte pelo aplicativo ou nos enviar um e-mail em huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm =>
      'Tem certeza de que deseja excluir sua conta?';

  @override
  String get deleteAccountCancel => 'Cancelar';

  @override
  String get deleteAccountConfirmButton => 'Sim, excluir minha conta';

  @override
  String get deleteAccountSuccess =>
      'Sua conta foi excluída. Gostaríamos de vê-lo novamente.';

  @override
  String get deleteAccountError => 'Ocorreu um erro ao excluir a conta';

  @override
  String get deleteAccountNoSession =>
      'Sessão de usuário não encontrada. Por favor, faça login novamente.';

  @override
  String get copiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get referralId => 'ID de Indicação';

  @override
  String get referralIdHint => 'Digite o ID do seu amigo';

  @override
  String get referralIdInfo =>
      'Se você inserir um ID de indicação, seu amigo ganhará 2 créditos!';

  @override
  String get welcomeTitle => 'Bem-vindo!';

  @override
  String get welcomeMessage => 'Obrigado por se juntar à família Bahamut!';

  @override
  String get deleteAccountCountdown => 'Aguarde';

  @override
  String get termsAcceptancePrefix =>
      'Li e concordo com a Política de Privacidade e os Termos de Serviço.';

  @override
  String get and => 'e';

  @override
  String get privacyPolicyAndTerms =>
      'Política de Privacidade e Termos de Serviço';

  @override
  String get signInWithGoogle => 'Entrar com Google';

  @override
  String get signUpWithGoogle => 'Registrar com Google';

  @override
  String get termsAcceptanceForRegister =>
      'Li e concordo com a Política de Privacidade e os Termos de Serviço.';

  @override
  String get optional => 'Opcional';

  @override
  String get accountNotFound =>
      'Conta não encontrada. Por favor, registre-se primeiro.';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeUpdated => 'Tema atualizado';

  @override
  String get deleteAccountWarning => 'Esta ação não pode ser desfeita';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
