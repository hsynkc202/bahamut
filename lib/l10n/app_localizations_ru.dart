// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'Умные решения';

  @override
  String get registerAppBarTitle => 'Регистрация';

  @override
  String get registerTitle => 'Создать аккаунт';

  @override
  String get registerSubtitle =>
      'Присоединяйтесь к Bahamut и решайте свои вопросы';

  @override
  String get fullNameLabel => 'Имя и фамилия';

  @override
  String get fullNameHint => 'Ваше имя и фамилия';

  @override
  String get emailLabel => 'Адрес электронной почты';

  @override
  String get emailHint => 'пример@домен.com';

  @override
  String get phoneLabel => 'Номер телефона';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get passwordHint => 'Введите пароль';

  @override
  String get confirmPasswordLabel => 'Повторите пароль';

  @override
  String get confirmPasswordHint => 'Введите пароль ещё раз';

  @override
  String get registerButton => 'Зарегистрироваться';

  @override
  String get or => 'или';

  @override
  String get loginTitle => 'Добро пожаловать';

  @override
  String get loginSubtitle => 'Войдите в Bahamut';

  @override
  String get loginAppBarTitle => 'Вход';

  @override
  String get notRegistered => 'Нет аккаунта?';

  @override
  String get registerLink => 'Зарегистрироваться';

  @override
  String get alreadyRegistered => 'Уже зарегистрированы?';

  @override
  String get loginWithEmail => 'Войти по e-mail';

  @override
  String get loginWithPhone => 'Войти по телефону';

  @override
  String get phoneLoginTitle => 'Вход по телефону';

  @override
  String get phoneLoginSubtitle => 'Введите код, отправленный на ваш телефон';

  @override
  String get sendCode => 'Отправить код';

  @override
  String get phoneVerificationTitle => 'Проверка телефона';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return 'Введите код подтверждения, отправленный на $phoneNumber:';
  }

  @override
  String get newCodeSent => 'Новый код отправлен';

  @override
  String get resendCode => 'Отправить код повторно';

  @override
  String get sendingCode => 'Отправка...';

  @override
  String get verify => 'Подтвердить';

  @override
  String get otpError => 'Код подтверждения неверен';

  @override
  String get otpExpired =>
      'Код подтверждения истек. Пожалуйста, запросите новый код.';

  @override
  String get otpInvalid => 'Неверный код подтверждения';

  @override
  String get enter6DigitCode => 'Пожалуйста, введите 6-значный код';

  @override
  String get emailLoginTitle => 'Вход по e-mail';

  @override
  String get emailOnlyLabel => 'E-mail';

  @override
  String get cancel => 'Отмена';

  @override
  String get signIn => 'Войти';

  @override
  String get searchCountry => 'Поиск страны...';

  @override
  String get snackRegisterStarting => 'Начинаем регистрацию...';

  @override
  String get snackPhone => 'Телефон';

  @override
  String get snackSigningIn => 'Выполняется вход...';

  @override
  String get snackEmail => 'E-mail';

  @override
  String get validationFullNameRequired => 'Имя и фамилия обязательны';

  @override
  String get validationEmailRequired => 'E-mail обязателен';

  @override
  String get validationEmailInvalid => 'Введите корректный e-mail';

  @override
  String get validationPhoneRequired => 'Номер телефона обязателен';

  @override
  String get validationPasswordRequired => 'Пароль обязателен';

  @override
  String get validationPasswordMin => 'Пароль должен быть не короче 6 символов';

  @override
  String get validationConfirmPasswordRequired => 'Подтвердите пароль';

  @override
  String get validationPasswordMismatch => 'Пароли не совпадают';

  @override
  String get dashboardTitle => 'Панель управления';

  @override
  String get welcomeBack => 'С возвращением';

  @override
  String get dailyQuota => 'Дневная квота использования';

  @override
  String get quotaRemaining => 'Осталось';

  @override
  String get quotaUsed => 'Использовано';

  @override
  String get proMember => 'Pro участник';

  @override
  String get freeMember => 'Бесплатный участник';

  @override
  String get upgradeToPro => 'Перейти на Pro';

  @override
  String get askQuestion => 'Задать вопрос';

  @override
  String get myQuestions => 'Мои вопросы';

  @override
  String get reportError => 'Сообщить об ошибке';

  @override
  String get support => 'Поддержка';

  @override
  String get settings => 'Настройки';

  @override
  String get logout => 'Выйти';

  @override
  String get logoutConfirm => 'Вы уверены, что хотите выйти?';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get loading => 'Загрузка...';

  @override
  String get errorLoadingData => 'Произошла ошибка при загрузке данных';

  @override
  String get errorPhoneCheckFailed =>
      'Произошла ошибка при проверке номера телефона. Пожалуйста, попробуйте снова.';

  @override
  String get errorPhoneNotRegistered =>
      'Этот номер телефона не зарегистрирован. Пожалуйста, сначала зарегистрируйтесь.';

  @override
  String get errorEmailNotRegistered =>
      'Этот адрес электронной почты не зарегистрирован. Пожалуйста, сначала зарегистрируйтесь.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Этот адрес электронной почты уже зарегистрирован. Пожалуйста, войдите.';

  @override
  String get errorPhoneAlreadyRegistered =>
      'Этот номер телефона уже зарегистрирован. Пожалуйста, войдите.';

  @override
  String errorCodeNotSent(String error) {
    return 'Не удалось отправить код: $error';
  }

  @override
  String get errorEmailEmpty => 'Адрес электронной почты не может быть пустым';

  @override
  String errorRegistrationIncomplete(String error) {
    return 'Регистрация завершена, но некоторая информация не могла быть сохранена: $error';
  }

  @override
  String get successLogin => 'Вход выполнен успешно!';

  @override
  String get errorPurchaseUnavailable => 'Покупка в настоящее время недоступна';

  @override
  String errorGeneric(String error) {
    return 'Ошибка: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'Произошла ошибка при выходе: $error';
  }

  @override
  String get upgradeToProMarket =>
      'Перейдите на страницу Маркет для Pro членства';

  @override
  String get profileEditComingSoon => 'Редактирование профиля скоро появится';

  @override
  String get notificationSettingsComingSoon =>
      'Настройки уведомлений скоро появятся';

  @override
  String get securitySettingsComingSoon =>
      'Настройки безопасности скоро появятся';

  @override
  String get restorePurchases => 'Восстановить покупки';

  @override
  String get sendCreditToFriend =>
      'Функция отправки кредита другу скоро появится';

  @override
  String get sendCredit => 'Отправить кредит';

  @override
  String get buy => 'Купить';

  @override
  String get ok => 'ОК';

  @override
  String get congratulations => 'Поздравляем!';

  @override
  String creditsAddedToAccount(int credits) {
    return '$credits Кредитов добавлено на ваш счет';
  }

  @override
  String get retry => 'Повторить';

  @override
  String get detailedStatsComingSoon =>
      'Детальная статистика использования скоро появится';

  @override
  String get proMembershipComingSoon => 'Pro членство скоро появится';

  @override
  String get retentionDetailsComingSoon => 'Детали удержания скоро появятся';

  @override
  String get productivityDetailsComingSoon =>
      'Детали продуктивности скоро появятся';

  @override
  String opening(String title) {
    return 'Открытие $title...';
  }

  @override
  String get remainingCredits => 'Оставшиеся кредиты';

  @override
  String get scanQuestionNow => 'Отсканируйте вопрос сейчас';

  @override
  String dailyQuestionGoal(int used, int total) {
    return 'Ежедневная цель из 2 вопросов: $used/$total';
  }

  @override
  String get todayUsage => 'Использование сегодня';

  @override
  String get retention => 'Удержание';

  @override
  String get productivity => 'Продуктивность';

  @override
  String get dailyGoal => 'Ежедневная цель';

  @override
  String get clubs => 'Клубы';

  @override
  String get market => 'Маркет';

  @override
  String get profile => 'Профиль';

  @override
  String get home => 'Главная';

  @override
  String get bahamutWorld => 'Мир Bahamut';

  @override
  String get todayWhichLesson => 'Какой урок мы решаем сегодня?';

  @override
  String get chatGreetingSubtitlePart1 => 'Отправьте фото вашего вопроса';

  @override
  String get chatGreetingSubtitlePart2 => 'давайте решим его прямо сейчас.';

  @override
  String get errorFileNotFound => 'Выбранный файл не найден';

  @override
  String get bahamutMember => 'Участник Bahamut';

  @override
  String get proMembershipActive => 'Pro членство активно';

  @override
  String get freeMembership => 'Бесплатное членство';

  @override
  String get upgrade => 'Обновить';

  @override
  String get account => 'Аккаунт';

  @override
  String get myPurchases => 'Мои покупки';

  @override
  String get accountSettings => 'Настройки аккаунта';

  @override
  String get editProfileInfo => 'Редактировать информацию профиля';

  @override
  String get notifications => 'Уведомления';

  @override
  String get security => 'Безопасность';

  @override
  String get restorePurchasesDescription =>
      'Если вы удалили и переустановили приложение, нажмите эту кнопку, чтобы восстановить ваши покупки.';

  @override
  String get noPurchasesYet => 'Покупок пока нет';

  @override
  String get creditPackages => 'Пакеты кредитов';

  @override
  String get sendCreditToFriendTitle => 'Отправить кредит другу';

  @override
  String get sendCreditToFriendDescription => 'Отправьте кредит своему другу';

  @override
  String get sendCreditToFriendSubtitle => 'Подарите кредиты своим близким';

  @override
  String get purchasesRestored => 'Покупки восстановлены';

  @override
  String get solveQuestion => 'Решить вопрос';

  @override
  String get chatGreeting => 'Привет! 👋';

  @override
  String get chatGreetingSubtitle =>
      'Отправьте фото вашего вопроса,\nя объясню решение';

  @override
  String get receivingQuestion => 'Получаю ваш вопрос...';

  @override
  String get solvingQuestion => 'Решаю ваш вопрос...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return 'Ошибка при выборе фото: $error';
  }

  @override
  String get photoInputPlaceholder =>
      'Используйте кнопки выше, чтобы отправить фото';

  @override
  String get selectFromGallery => 'Выбрать из галереи';

  @override
  String get takePhoto => 'Сделать фото';

  @override
  String get errorConnectionFailed =>
      'Ошибка подключения. Пожалуйста, проверьте ваше интернет-соединение.';

  @override
  String get errorTimeout =>
      'Время ожидания истекло. Пожалуйста, попробуйте снова.';

  @override
  String get errorFunctionNotFound =>
      'Функция не найдена. Пожалуйста, попробуйте позже.';

  @override
  String get errorSolvingQuestion => 'Произошла ошибка при решении вопроса';

  @override
  String get photoSelected => 'Фото выбрано';

  @override
  String get pressSendToSend => 'Нажмите кнопку отправки для отправки';

  @override
  String get cropPhoto => 'Обрезать фото';

  @override
  String get errorReportSuccess => 'Отчет об ошибке отправлен. Спасибо!';

  @override
  String get errorReportFailed => 'Не удалось отправить отчет об ошибке';

  @override
  String get aiWarningMessage =>
      'Bahamut может делать ошибки, пожалуйста, проверьте ответы.';

  @override
  String get giftNote =>
      'Этот пакет только для подарков. Покупатель не может его использовать.';

  @override
  String get giftNoteShort => 'Только подарок';

  @override
  String get language => 'Язык';

  @override
  String get theme => 'Тема';

  @override
  String get accountInfo => 'Информация об аккаунте';

  @override
  String get accountInfoSubtitle =>
      'Подтвердите свой номер телефона и адрес электронной почты';

  @override
  String get privacy => 'Конфиденциальность';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get faq => 'Часто задаваемые вопросы';

  @override
  String get changeName => 'Изменить имя';

  @override
  String get newName => 'Новое имя';

  @override
  String get save => 'Сохранить';

  @override
  String get selectLanguage => 'Выбрать язык';

  @override
  String get accountInformation => 'Информация об аккаунте';

  @override
  String get email => 'Электронная почта';

  @override
  String get phone => 'Телефон';

  @override
  String get notSpecified => 'Не указано';

  @override
  String get verifyEmail => 'Подтвердить электронную почту';

  @override
  String get close => 'Закрыть';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get privacyPolicyText =>
      'Bahamut ценит вашу конфиденциальность. Отправленные вами изображения обрабатываются только для решения вопросов и никогда не передаются третьим лицам. Все ваши данные хранятся в безопасности.';

  @override
  String get privacyPolicyComingSoon =>
      'Подробная политика конфиденциальности будет добавлена в ближайшее время.';

  @override
  String get termsOfServiceText =>
      'Используя Bahamut, вы соглашаетесь с этими условиями. Приложение предназначено для образовательных целей и разработано, чтобы помочь вам в вашей академической работе.';

  @override
  String get termsOfServiceComingSoon =>
      'Подробные условия использования будут добавлены в ближайшее время.';

  @override
  String get themeSettingsComingSoon =>
      'Настройки темы будут добавлены в ближайшее время';

  @override
  String get emailVerificationComingSoon =>
      'Функция подтверждения электронной почты будет добавлена в ближайшее время';

  @override
  String get welcomeGreeting => 'ДОБРО ПОЖАЛОВАТЬ,';

  @override
  String get premium => 'ПРЕМИУМ';

  @override
  String get seeAll => 'Посмотреть все';

  @override
  String get gift => 'Подарок';

  @override
  String get giftNow => 'Подарить сейчас';

  @override
  String get giftDescription => 'Делитесь образованием, празднуйте успех!';

  @override
  String get giftSubtitle =>
      'Отправьте подарок прямо сейчас, чтобы ваши друзья могли решить вопросы, на которых они застряли.';

  @override
  String get recentActivities => 'Последние активности';

  @override
  String get noActivitiesYet => 'Пока нет активностей';

  @override
  String get dailyProgress => 'Ежедневный прогресс';

  @override
  String get today => 'Сегодня';

  @override
  String get goal => 'Цель';

  @override
  String get solved => 'Решено';

  @override
  String get remaining => 'Осталось';

  @override
  String get questions => 'Вопросы';

  @override
  String get personal => 'Личное:';

  @override
  String get giftLabel => 'Подарок:';

  @override
  String totalQuestions(int count) {
    return 'Всего: $count вопросов';
  }

  @override
  String get openCameraAndScan => 'Откройте камеру и отсканируйте свой вопрос';

  @override
  String get giftDialogTitle => 'Подарок';

  @override
  String get giftDialogDescription =>
      'Введите номер телефона или ID вашего друга и выберите подарочный пакет';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'Выбрать пакет';

  @override
  String get enterPhoneOrId => 'Введите номер телефона или ID';

  @override
  String get userNotFound => 'Этот номер телефона/ID не зарегистрирован';

  @override
  String get confirm => 'Подтвердить';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return 'Вы уверены, что хотите подарить \"$product\" пользователю \"$name\" с номером телефона/ID \"$identifier\"?';
  }

  @override
  String get yesGift => 'Да, подарить';

  @override
  String get user => 'Пользователь';

  @override
  String get level => 'Уровень';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return 'Вы задали $used вопросов сегодня. Вы можете задать еще $remaining вопросов, чтобы достичь своей цели.';
  }

  @override
  String todayGoalReached(int used) {
    return 'Вы задали $used вопросов сегодня. Вы достигли своей ежедневной цели! 🎉';
  }

  @override
  String get unlimitedQuestionsPro =>
      'Вы можете задавать неограниченное количество вопросов благодаря вашей Pro членству';

  @override
  String get quotaFullPro =>
      'Квота заполнена. Вы можете задавать неограниченное количество вопросов с Pro членством.';

  @override
  String get noGiftPackagesAvailable => 'Подарочных пакетов пока нет';

  @override
  String get userNotFoundByPhone =>
      'Пользователь с этим номером телефона не найден';

  @override
  String get userNotFoundById => 'Пользователь с этим ID не найден';

  @override
  String get noProductsAvailable => 'Продукты в настоящее время недоступны';

  @override
  String get mostPopular => 'Самый популярный';

  @override
  String get bestValue => 'Лучшая цена';

  @override
  String get mostCredits => 'Больше всего кредитов';

  @override
  String dailyLimitQuestions(int limit) {
    return 'Дневной лимит: $limit вопросов';
  }

  @override
  String get priority => 'Приоритет';

  @override
  String get errorProductInfoFailed =>
      'Не удалось загрузить информацию о продукте. Пожалуйста, попробуйте снова.';

  @override
  String productPurchased(String productName) {
    return '$productName куплено!';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount кредитов добавлено';
  }

  @override
  String get friendPhoneNumber => 'Номер телефона друга';

  @override
  String get friendId => 'ID друга';

  @override
  String get userIdHint => 'ID пользователя';

  @override
  String get phoneNumberRequired => 'Пожалуйста, введите номер телефона';

  @override
  String get idRequired => 'Пожалуйста, введите ID';

  @override
  String get credits => 'кредитов';

  @override
  String get photoQualityWarning =>
      'Пожалуйста, убедитесь, что фотография четкая и текст читаемый перед отправкой.';

  @override
  String get deleteAccount => 'Удалить Мой Аккаунт';

  @override
  String get deleteAccountTitle =>
      'Мы надеемся, что вы не здесь, чтобы удалить свой аккаунт 😔';

  @override
  String get deleteAccountMessage =>
      'Если у вас есть проблемы, вы можете отправить запрос в службу поддержки из приложения или написать нам на huseyinnkc@gmail.com.';

  @override
  String get deleteAccountConfirm =>
      'Вы уверены, что хотите удалить свой аккаунт?';

  @override
  String get deleteAccountCancel => 'Отмена';

  @override
  String get deleteAccountConfirmButton => 'Да, удалить мой аккаунт';

  @override
  String get deleteAccountSuccess =>
      'Ваш аккаунт был удален. Мы хотели бы увидеть вас снова.';

  @override
  String get deleteAccountError => 'Произошла ошибка при удалении аккаунта';

  @override
  String get deleteAccountNoSession =>
      'Сессия пользователя не найдена. Пожалуйста, войдите снова.';

  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';

  @override
  String get referralId => 'Реферальный ID';

  @override
  String get referralIdHint => 'Введите ID вашего друга';

  @override
  String get referralIdInfo =>
      'Если вы введете реферальный ID, ваш друг получит 2 кредита!';

  @override
  String get welcomeTitle => 'Добро пожаловать!';

  @override
  String get welcomeMessage => 'Спасибо, что присоединились к семье Bahamut!';

  @override
  String get deleteAccountCountdown => 'Подождите';

  @override
  String get termsAcceptancePrefix =>
      'Я прочитал и согласен с Политикой конфиденциальности и Условиями использования.';

  @override
  String get and => 'и';

  @override
  String get privacyPolicyAndTerms =>
      'Политика конфиденциальности и Условия использования';

  @override
  String get signInWithGoogle => 'Войти через Google';

  @override
  String get signUpWithGoogle => 'Зарегистрироваться через Google';

  @override
  String get termsAcceptanceForRegister =>
      'Я прочитал и согласен с Политикой конфиденциальности и Условиями использования.';

  @override
  String get optional => 'Необязательно';

  @override
  String get accountNotFound =>
      'Аккаунт не найден. Пожалуйста, сначала зарегистрируйтесь.';

  @override
  String get themeDark => 'Темная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeUpdated => 'Тема обновлена';

  @override
  String get deleteAccountWarning => 'Это действие нельзя отменить';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
