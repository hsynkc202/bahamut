// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => '智能解答';

  @override
  String get registerAppBarTitle => '注册';

  @override
  String get registerTitle => '创建账号';

  @override
  String get registerSubtitle => '加入 Bahamut，解决你的问题';

  @override
  String get fullNameLabel => '姓名';

  @override
  String get fullNameHint => '请输入姓名';

  @override
  String get emailLabel => '邮箱地址';

  @override
  String get emailHint => 'example@domain.com';

  @override
  String get phoneLabel => '电话号码';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => '密码';

  @override
  String get passwordHint => '请输入密码';

  @override
  String get confirmPasswordLabel => '确认密码';

  @override
  String get confirmPasswordHint => '请再次输入密码';

  @override
  String get registerButton => '注册';

  @override
  String get or => '或';

  @override
  String get loginTitle => '欢迎';

  @override
  String get loginSubtitle => '登录 Bahamut';

  @override
  String get loginAppBarTitle => '登录';

  @override
  String get notRegistered => '没有账户？';

  @override
  String get registerLink => '注册';

  @override
  String get alreadyRegistered => '已有账号？';

  @override
  String get loginWithEmail => '使用邮箱登录';

  @override
  String get loginWithPhone => '使用手机登录';

  @override
  String get phoneLoginTitle => '使用手机登录';

  @override
  String get phoneLoginSubtitle => '输入发送到您手机的验证码';

  @override
  String get sendCode => '发送验证码';

  @override
  String get phoneVerificationTitle => '手机验证';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return '请输入发送到 $phoneNumber 的验证码:';
  }

  @override
  String get newCodeSent => '新验证码已发送';

  @override
  String get resendCode => '重新发送验证码';

  @override
  String get sendingCode => '发送中...';

  @override
  String get verify => '验证';

  @override
  String get otpError => '验证码错误';

  @override
  String get otpExpired => '验证码已过期。请请求新验证码。';

  @override
  String get otpInvalid => '无效的验证码';

  @override
  String get enter6DigitCode => '请输入6位验证码';

  @override
  String get emailLoginTitle => '邮箱登录';

  @override
  String get emailOnlyLabel => '邮箱';

  @override
  String get cancel => '取消';

  @override
  String get signIn => '登录';

  @override
  String get searchCountry => '搜索国家...';

  @override
  String get snackRegisterStarting => '正在开始注册...';

  @override
  String get snackPhone => '电话';

  @override
  String get snackSigningIn => '正在登录...';

  @override
  String get snackEmail => '邮箱';

  @override
  String get validationFullNameRequired => '姓名为必填项';

  @override
  String get validationEmailRequired => '邮箱为必填项';

  @override
  String get validationEmailInvalid => '请输入有效的邮箱';

  @override
  String get validationPhoneRequired => '电话号码为必填项';

  @override
  String get validationPasswordRequired => '密码为必填项';

  @override
  String get validationPasswordMin => '密码至少需要 6 个字符';

  @override
  String get validationConfirmPasswordRequired => '请确认密码';

  @override
  String get validationPasswordMismatch => '两次输入的密码不一致';

  @override
  String get dashboardTitle => '仪表板';

  @override
  String get welcomeBack => '欢迎回来';

  @override
  String get dailyQuota => '每日使用配额';

  @override
  String get quotaRemaining => '剩余';

  @override
  String get quotaUsed => '已使用';

  @override
  String get proMember => 'Pro会员';

  @override
  String get freeMember => '免费会员';

  @override
  String get upgradeToPro => '升级到Pro';

  @override
  String get askQuestion => '提问';

  @override
  String get myQuestions => '我的问题';

  @override
  String get reportError => '报告错误';

  @override
  String get support => '支持';

  @override
  String get settings => '设置';

  @override
  String get logout => '退出登录';

  @override
  String get logoutConfirm => '您确定要退出登录吗？';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get loading => '加载中...';

  @override
  String get errorLoadingData => '加载数据时发生错误';

  @override
  String get errorPhoneCheckFailed => '检查电话号码时发生错误。请重试。';

  @override
  String get errorPhoneNotRegistered => '此电话号码未注册。请先注册。';

  @override
  String get errorEmailNotRegistered => '此电子邮件地址未注册。请先注册。';

  @override
  String get errorEmailAlreadyRegistered => '此电子邮件地址已注册。请登录。';

  @override
  String get errorPhoneAlreadyRegistered => '此电话号码已注册。请登录。';

  @override
  String errorCodeNotSent(String error) {
    return '无法发送验证码: $error';
  }

  @override
  String get errorEmailEmpty => '电子邮件地址不能为空';

  @override
  String errorRegistrationIncomplete(String error) {
    return '注册完成，但某些信息无法保存: $error';
  }

  @override
  String get successLogin => '登录成功！';

  @override
  String get errorPurchaseUnavailable => '购买目前不可用';

  @override
  String errorGeneric(String error) {
    return '错误: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return '退出登录时发生错误: $error';
  }

  @override
  String get upgradeToProMarket => '前往市场页面获取Pro会员资格';

  @override
  String get profileEditComingSoon => '个人资料编辑即将推出';

  @override
  String get notificationSettingsComingSoon => '通知设置即将推出';

  @override
  String get securitySettingsComingSoon => '安全设置即将推出';

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get sendCreditToFriend => '向朋友发送积分功能即将推出';

  @override
  String get sendCredit => '发送积分';

  @override
  String get buy => '购买';

  @override
  String get ok => '确定';

  @override
  String get congratulations => '恭喜！';

  @override
  String creditsAddedToAccount(int credits) {
    return '已向您的账户添加 $credits 积分';
  }

  @override
  String get retry => '重试';

  @override
  String get detailedStatsComingSoon => '详细使用统计即将推出';

  @override
  String get proMembershipComingSoon => 'Pro会员资格即将推出';

  @override
  String get retentionDetailsComingSoon => '留存详情即将推出';

  @override
  String get productivityDetailsComingSoon => '生产力详情即将推出';

  @override
  String opening(String title) {
    return '正在打开 $title...';
  }

  @override
  String get remainingCredits => '剩余积分';

  @override
  String get scanQuestionNow => '立即扫描问题';

  @override
  String dailyQuestionGoal(int used, int total) {
    return '每日2个问题目标: $used/$total';
  }

  @override
  String get todayUsage => '今日使用';

  @override
  String get retention => '留存';

  @override
  String get productivity => '生产力';

  @override
  String get dailyGoal => '每日目标';

  @override
  String get clubs => '俱乐部';

  @override
  String get market => '市场';

  @override
  String get profile => '个人资料';

  @override
  String get home => '首页';

  @override
  String get bahamutWorld => 'Bahamut世界';

  @override
  String get todayWhichLesson => '今天我们要解决哪一课？';

  @override
  String get chatGreetingSubtitlePart1 => '发送您问题的照片';

  @override
  String get chatGreetingSubtitlePart2 => '让我们立即解决它。';

  @override
  String get errorFileNotFound => '找不到所选文件';

  @override
  String get bahamutMember => 'Bahamut会员';

  @override
  String get proMembershipActive => 'Pro会员资格已激活';

  @override
  String get freeMembership => '免费会员资格';

  @override
  String get upgrade => '升级';

  @override
  String get account => '账户';

  @override
  String get myPurchases => '我的购买';

  @override
  String get accountSettings => '账户设置';

  @override
  String get editProfileInfo => '编辑个人资料信息';

  @override
  String get notifications => '通知';

  @override
  String get security => '安全';

  @override
  String get restorePurchasesDescription => '如果您已删除并重新安装了应用程序，请按此按钮以恢复您的购买。';

  @override
  String get noPurchasesYet => '还没有购买';

  @override
  String get creditPackages => '积分套餐';

  @override
  String get sendCreditToFriendTitle => '向朋友发送积分';

  @override
  String get sendCreditToFriendDescription => '向您的朋友发送积分';

  @override
  String get sendCreditToFriendSubtitle => '向您所爱的人赠送积分';

  @override
  String get purchasesRestored => '购买已恢复';

  @override
  String get solveQuestion => '解答问题';

  @override
  String get chatGreeting => '你好！👋';

  @override
  String get chatGreetingSubtitle => '发送您的问题照片，\n我会为您解释解决方案';

  @override
  String get receivingQuestion => '正在接收您的问题...';

  @override
  String get solvingQuestion => '正在解答您的问题...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return '选择照片时出错: $error';
  }

  @override
  String get photoInputPlaceholder => '使用上面的按钮发送照片';

  @override
  String get selectFromGallery => '从相册选择';

  @override
  String get takePhoto => '拍照';

  @override
  String get errorConnectionFailed => '连接错误。请检查您的互联网连接。';

  @override
  String get errorTimeout => '超时。请重试。';

  @override
  String get errorFunctionNotFound => '找不到功能。请稍后再试。';

  @override
  String get errorSolvingQuestion => '解答问题时发生错误';

  @override
  String get photoSelected => '已选择照片';

  @override
  String get pressSendToSend => '按发送按钮发送';

  @override
  String get cropPhoto => '裁剪照片';

  @override
  String get errorReportSuccess => '错误报告已发送。谢谢！';

  @override
  String get errorReportFailed => '发送错误报告失败';

  @override
  String get aiWarningMessage => 'Bahamut可能会出错，请检查答案。';

  @override
  String get giftNote => '此套餐仅用于礼品。购买者无法使用。';

  @override
  String get giftNoteShort => '仅礼品';

  @override
  String get language => '语言';

  @override
  String get theme => '主题';

  @override
  String get accountInfo => '账户信息';

  @override
  String get accountInfoSubtitle => '验证您的电话号码和电子邮件地址';

  @override
  String get privacy => '隐私';

  @override
  String get termsOfService => '服务条款';

  @override
  String get faq => '常见问题';

  @override
  String get changeName => '更改名称';

  @override
  String get newName => '新名称';

  @override
  String get save => '保存';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get accountInformation => '账户信息';

  @override
  String get email => '电子邮件';

  @override
  String get phone => '电话';

  @override
  String get notSpecified => '未指定';

  @override
  String get verifyEmail => '验证电子邮件';

  @override
  String get close => '关闭';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get privacyPolicyText =>
      'Bahamut重视您的隐私。您发送的图像仅用于解答问题，绝不会与第三方共享。您的所有数据都安全存储。';

  @override
  String get privacyPolicyComingSoon => '详细的隐私政策将很快添加。';

  @override
  String get termsOfServiceText =>
      '使用Bahamut即表示您同意这些条款。该应用程序用于教育目的，旨在帮助您的学术工作。';

  @override
  String get termsOfServiceComingSoon => '详细的服务条款将很快添加。';

  @override
  String get themeSettingsComingSoon => '主题设置将很快添加';

  @override
  String get emailVerificationComingSoon => '电子邮件验证功能将很快添加';

  @override
  String get welcomeGreeting => '欢迎,';

  @override
  String get premium => '高级版';

  @override
  String get seeAll => '查看全部';

  @override
  String get gift => '礼物';

  @override
  String get giftNow => '立即赠送';

  @override
  String get giftDescription => '分享教育，庆祝成功！';

  @override
  String get giftSubtitle => '立即发送礼物，让您的朋友可以解决他们遇到的问题。';

  @override
  String get recentActivities => '最近的活动';

  @override
  String get noActivitiesYet => '还没有活动';

  @override
  String get dailyProgress => '每日进度';

  @override
  String get today => '今天';

  @override
  String get goal => '目标';

  @override
  String get solved => '已解决';

  @override
  String get remaining => '剩余';

  @override
  String get questions => '问题';

  @override
  String get personal => '个人:';

  @override
  String get giftLabel => '礼物:';

  @override
  String totalQuestions(int count) {
    return '总计: $count 个问题';
  }

  @override
  String get openCameraAndScan => '打开相机并扫描您的问题';

  @override
  String get giftDialogTitle => '礼物';

  @override
  String get giftDialogDescription => '输入您朋友的电话号码或ID，然后选择一个礼物包';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => '选择套餐';

  @override
  String get enterPhoneOrId => '输入电话号码或ID';

  @override
  String get userNotFound => '此电话号码/ID未注册';

  @override
  String get confirm => '确认';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return '您确定要向电话号码/ID为\"$identifier\"的\"$name\"赠送\"$product\"吗？';
  }

  @override
  String get yesGift => '是的，赠送';

  @override
  String get user => '用户';

  @override
  String get level => '等级';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return '您今天问了 $used 个问题。您还可以问 $remaining 个问题来达到目标。';
  }

  @override
  String todayGoalReached(int used) {
    return '您今天问了 $used 个问题。您已达到每日目标！🎉';
  }

  @override
  String get unlimitedQuestionsPro => '由于您的Pro会员资格，您可以提出无限的问题';

  @override
  String get quotaFullPro => '配额已满。使用Pro会员资格可以提出无限的问题。';

  @override
  String get noGiftPackagesAvailable => '还没有可用的礼物包';

  @override
  String get userNotFoundByPhone => '未找到使用此电话号码注册的用户';

  @override
  String get userNotFoundById => '未找到使用此ID注册的用户';

  @override
  String get noProductsAvailable => '目前没有可用的产品';

  @override
  String get mostPopular => '最受欢迎';

  @override
  String get bestValue => '最佳价值';

  @override
  String get mostCredits => '最多积分';

  @override
  String dailyLimitQuestions(int limit) {
    return '每日限制: $limit 个问题';
  }

  @override
  String get priority => '优先';

  @override
  String get errorProductInfoFailed => '无法加载产品信息。请重试。';

  @override
  String productPurchased(String productName) {
    return '$productName 已购买！';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amount 积分已添加';
  }

  @override
  String get friendPhoneNumber => '朋友的电话号码';

  @override
  String get friendId => '朋友的ID';

  @override
  String get userIdHint => '用户ID';

  @override
  String get phoneNumberRequired => '请输入电话号码';

  @override
  String get idRequired => '请输入ID';

  @override
  String get credits => '积分';

  @override
  String get photoQualityWarning => '发送前请确保照片清晰且文字可读。';

  @override
  String get deleteAccount => '删除我的账户';

  @override
  String get deleteAccountTitle => '我们希望您不是来删除账户的 😔';

  @override
  String get deleteAccountMessage =>
      '如果您有任何问题，可以从应用内发送支持请求或发送电子邮件至 huseyinnkc@gmail.com。';

  @override
  String get deleteAccountConfirm => '您确定要删除您的账户吗？';

  @override
  String get deleteAccountCancel => '取消';

  @override
  String get deleteAccountConfirmButton => '是的，删除我的账户';

  @override
  String get deleteAccountSuccess => '您的账户已被删除。我们希望能再次见到您。';

  @override
  String get deleteAccountError => '删除账户时发生错误';

  @override
  String get deleteAccountNoSession => '未找到用户会话。请重新登录。';

  @override
  String get copiedToClipboard => '已复制到剪贴板';

  @override
  String get referralId => '推荐ID';

  @override
  String get referralIdHint => '输入您朋友的ID';

  @override
  String get referralIdInfo => '如果您输入推荐ID，您的朋友将获得2个积分！';

  @override
  String get welcomeTitle => '欢迎！';

  @override
  String get welcomeMessage => '感谢您加入Bahamut大家庭！';

  @override
  String get deleteAccountCountdown => '等待';

  @override
  String get termsAcceptancePrefix => '我已阅读并同意隐私政策和服务条款。';

  @override
  String get and => '和';

  @override
  String get privacyPolicyAndTerms => '隐私政策和服务条款';

  @override
  String get signInWithGoogle => '使用 Google 登录';

  @override
  String get signUpWithGoogle => '使用 Google 注册';

  @override
  String get termsAcceptanceForRegister => '我已阅读并同意隐私政策和服务条款。';

  @override
  String get optional => '可选';

  @override
  String get accountNotFound => '未找到账户。请先注册。';

  @override
  String get themeDark => '深色';

  @override
  String get themeLight => '浅色';

  @override
  String get themeSystem => '系统';

  @override
  String get themeUpdated => '主题已更新';

  @override
  String get deleteAccountWarning => '此操作无法撤销';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
