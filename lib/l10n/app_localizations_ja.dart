// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Bahamut';

  @override
  String get tagline => 'スマートソリューション';

  @override
  String get registerAppBarTitle => '登録';

  @override
  String get registerTitle => 'アカウント作成';

  @override
  String get registerSubtitle => 'Bahamutに参加して質問を解決しましょう';

  @override
  String get fullNameLabel => '氏名';

  @override
  String get fullNameHint => 'お名前と姓';

  @override
  String get emailLabel => 'メールアドレス';

  @override
  String get emailHint => 'example@domain.com';

  @override
  String get phoneLabel => '電話番号';

  @override
  String get phoneHint => '5XX XXX XX XX';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get passwordHint => 'パスワードを入力';

  @override
  String get confirmPasswordLabel => 'パスワード確認';

  @override
  String get confirmPasswordHint => 'パスワードを再入力';

  @override
  String get registerButton => '登録';

  @override
  String get or => 'または';

  @override
  String get loginTitle => 'ようこそ';

  @override
  String get loginSubtitle => 'Bahamutにサインイン';

  @override
  String get loginAppBarTitle => 'サインイン';

  @override
  String get notRegistered => 'アカウントをお持ちでないですか？';

  @override
  String get registerLink => '登録';

  @override
  String get alreadyRegistered => '既に登録済みですか？';

  @override
  String get loginWithEmail => 'メールでサインイン';

  @override
  String get loginWithPhone => '電話でサインイン';

  @override
  String get phoneLoginTitle => '電話でサインイン';

  @override
  String get phoneLoginSubtitle => '電話に送信されたコードを入力';

  @override
  String get sendCode => 'コードを送信';

  @override
  String get phoneVerificationTitle => '電話認証';

  @override
  String phoneVerificationMessage(String phoneNumber) {
    return '$phoneNumberに送信された認証コードを入力:';
  }

  @override
  String get newCodeSent => '新しいコードを送信しました';

  @override
  String get resendCode => 'コードを再送信';

  @override
  String get sendingCode => '送信中...';

  @override
  String get verify => '確認';

  @override
  String get otpError => '認証コードが正しくありません';

  @override
  String get otpExpired => '認証コードの有効期限が切れました。新しいコードをリクエストしてください。';

  @override
  String get otpInvalid => '無効な認証コード';

  @override
  String get enter6DigitCode => '6桁のコードを入力してください';

  @override
  String get emailLoginTitle => 'メールでサインイン';

  @override
  String get emailOnlyLabel => 'メール';

  @override
  String get cancel => 'キャンセル';

  @override
  String get signIn => 'サインイン';

  @override
  String get searchCountry => '国を検索...';

  @override
  String get snackRegisterStarting => '登録を開始しています...';

  @override
  String get snackPhone => '電話';

  @override
  String get snackSigningIn => 'サインイン中...';

  @override
  String get snackEmail => 'メール';

  @override
  String get validationFullNameRequired => '氏名は必須です';

  @override
  String get validationEmailRequired => 'メールアドレスは必須です';

  @override
  String get validationEmailInvalid => '有効なメールアドレスを入力してください';

  @override
  String get validationPhoneRequired => '電話番号は必須です';

  @override
  String get validationPasswordRequired => 'パスワードは必須です';

  @override
  String get validationPasswordMin => 'パスワードは6文字以上である必要があります';

  @override
  String get validationConfirmPasswordRequired => 'パスワードを確認してください';

  @override
  String get validationPasswordMismatch => 'パスワードが一致しません';

  @override
  String get dashboardTitle => 'ダッシュボード';

  @override
  String get welcomeBack => 'おかえりなさい';

  @override
  String get dailyQuota => '1日の使用クォータ';

  @override
  String get quotaRemaining => '残り';

  @override
  String get quotaUsed => '使用済み';

  @override
  String get proMember => 'プロメンバー';

  @override
  String get freeMember => '無料メンバー';

  @override
  String get upgradeToPro => 'プロにアップグレード';

  @override
  String get askQuestion => '質問する';

  @override
  String get myQuestions => '私の質問';

  @override
  String get reportError => 'エラーを報告';

  @override
  String get support => 'サポート';

  @override
  String get settings => '設定';

  @override
  String get logout => 'ログアウト';

  @override
  String get logoutConfirm => 'ログアウトしてもよろしいですか？';

  @override
  String get yes => 'はい';

  @override
  String get no => 'いいえ';

  @override
  String get loading => '読み込み中...';

  @override
  String get errorLoadingData => 'データの読み込み中にエラーが発生しました';

  @override
  String get errorPhoneCheckFailed => '電話番号の確認中にエラーが発生しました。もう一度お試しください。';

  @override
  String get errorPhoneNotRegistered => 'この電話番号は登録されていません。まず登録してください。';

  @override
  String get errorEmailNotRegistered => 'このメールアドレスは登録されていません。まず登録してください。';

  @override
  String get errorEmailAlreadyRegistered => 'このメールアドレスは既に登録されています。サインインしてください。';

  @override
  String get errorPhoneAlreadyRegistered => 'この電話番号は既に登録されています。サインインしてください。';

  @override
  String errorCodeNotSent(String error) {
    return 'コードを送信できませんでした: $error';
  }

  @override
  String get errorEmailEmpty => 'メールアドレスを空にすることはできません';

  @override
  String errorRegistrationIncomplete(String error) {
    return '登録は完了しましたが、一部の情報を保存できませんでした: $error';
  }

  @override
  String get successLogin => 'ログイン成功！';

  @override
  String get errorPurchaseUnavailable => '購入は現在利用できません';

  @override
  String errorGeneric(String error) {
    return 'エラー: $error';
  }

  @override
  String errorLogoutFailed(String error) {
    return 'ログアウト中にエラーが発生しました: $error';
  }

  @override
  String get upgradeToProMarket => 'プロメンバーシップのマーケットページに移動';

  @override
  String get profileEditComingSoon => 'プロフィール編集は近日公開';

  @override
  String get notificationSettingsComingSoon => '通知設定は近日公開';

  @override
  String get securitySettingsComingSoon => 'セキュリティ設定は近日公開';

  @override
  String get restorePurchases => '購入を復元';

  @override
  String get sendCreditToFriend => '友達にクレジットを送る機能は近日公開';

  @override
  String get sendCredit => 'クレジットを送る';

  @override
  String get buy => '購入';

  @override
  String get ok => 'OK';

  @override
  String get congratulations => 'おめでとうございます！';

  @override
  String creditsAddedToAccount(int credits) {
    return 'アカウントに$creditsクレジットが追加されました';
  }

  @override
  String get retry => '再試行';

  @override
  String get detailedStatsComingSoon => '詳細な使用統計は近日公開';

  @override
  String get proMembershipComingSoon => 'プロメンバーシップは近日公開';

  @override
  String get retentionDetailsComingSoon => 'リテンション詳細は近日公開';

  @override
  String get productivityDetailsComingSoon => '生産性詳細は近日公開';

  @override
  String opening(String title) {
    return '$titleを開いています...';
  }

  @override
  String get remainingCredits => '残りのクレジット';

  @override
  String get scanQuestionNow => '今すぐ質問をスキャン';

  @override
  String dailyQuestionGoal(int used, int total) {
    return '1日2問の目標: $used/$total';
  }

  @override
  String get todayUsage => '今日の使用状況';

  @override
  String get retention => 'リテンション';

  @override
  String get productivity => '生産性';

  @override
  String get dailyGoal => '1日の目標';

  @override
  String get clubs => 'クラブ';

  @override
  String get market => 'マーケット';

  @override
  String get profile => 'プロフィール';

  @override
  String get home => 'ホーム';

  @override
  String get bahamutWorld => 'Bahamutワールド';

  @override
  String get todayWhichLesson => '今日はどのレッスンに取り組みますか？';

  @override
  String get chatGreetingSubtitlePart1 => '質問の写真を送信';

  @override
  String get chatGreetingSubtitlePart2 => 'すぐに解決しましょう。';

  @override
  String get errorFileNotFound => '選択したファイルが見つかりません';

  @override
  String get bahamutMember => 'Bahamutメンバー';

  @override
  String get proMembershipActive => 'プロメンバーシップ有効';

  @override
  String get freeMembership => '無料メンバーシップ';

  @override
  String get upgrade => 'アップグレード';

  @override
  String get account => 'アカウント';

  @override
  String get myPurchases => '私の購入';

  @override
  String get accountSettings => 'アカウント設定';

  @override
  String get editProfileInfo => 'プロフィール情報を編集';

  @override
  String get notifications => '通知';

  @override
  String get security => 'セキュリティ';

  @override
  String get restorePurchasesDescription =>
      'アプリを削除して再インストールした場合、このボタンを押して購入を復元してください。';

  @override
  String get noPurchasesYet => 'まだ購入がありません';

  @override
  String get creditPackages => 'クレジットパッケージ';

  @override
  String get sendCreditToFriendTitle => '友達にクレジットを送る';

  @override
  String get sendCreditToFriendDescription => '友達にクレジットを送る';

  @override
  String get sendCreditToFriendSubtitle => '大切な人にクレジットを贈りましょう';

  @override
  String get purchasesRestored => '購入が復元されました';

  @override
  String get solveQuestion => '質問を解決';

  @override
  String get chatGreeting => 'こんにちは！👋';

  @override
  String get chatGreetingSubtitle => '質問の写真を送信してください、\n解決方法を説明します';

  @override
  String get receivingQuestion => '質問を受信しています...';

  @override
  String get solvingQuestion => '質問を解決しています...';

  @override
  String errorPhotoSelectionFailed(String error) {
    return '写真の選択中にエラーが発生しました: $error';
  }

  @override
  String get photoInputPlaceholder => '上のボタンを使用して写真を送信';

  @override
  String get selectFromGallery => 'ギャラリーから選択';

  @override
  String get takePhoto => '写真を撮る';

  @override
  String get errorConnectionFailed => '接続エラー。インターネット接続を確認してください。';

  @override
  String get errorTimeout => 'タイムアウト。もう一度お試しください。';

  @override
  String get errorFunctionNotFound => '関数が見つかりません。後でもう一度お試しください。';

  @override
  String get errorSolvingQuestion => '質問の解決中にエラーが発生しました';

  @override
  String get photoSelected => '写真が選択されました';

  @override
  String get pressSendToSend => '送信ボタンを押して送信';

  @override
  String get cropPhoto => '写真をトリミング';

  @override
  String get errorReportSuccess => 'エラーレポートを送信しました。ありがとうございます！';

  @override
  String get errorReportFailed => 'エラーレポートの送信に失敗しました';

  @override
  String get aiWarningMessage => 'Bahamutは間違いを犯す可能性があります。回答を確認してください。';

  @override
  String get giftNote => 'このパッケージは贈り物専用です。購入者は使用できません。';

  @override
  String get giftNoteShort => '贈り物のみ';

  @override
  String get language => '言語';

  @override
  String get theme => 'テーマ';

  @override
  String get accountInfo => 'アカウント情報';

  @override
  String get accountInfoSubtitle => '電話番号とメールアドレスを確認';

  @override
  String get privacy => 'プライバシー';

  @override
  String get termsOfService => '利用規約';

  @override
  String get faq => 'よくある質問';

  @override
  String get changeName => '名前を変更';

  @override
  String get newName => '新しい名前';

  @override
  String get save => '保存';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String get accountInformation => 'アカウント情報';

  @override
  String get email => 'メール';

  @override
  String get phone => '電話';

  @override
  String get notSpecified => '指定なし';

  @override
  String get verifyEmail => 'メールを確認';

  @override
  String get close => '閉じる';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get privacyPolicyText =>
      'Bahamutはあなたのプライバシーを大切にします。送信する画像は質問を解決するためだけに処理され、第三者と共有されることはありません。すべてのデータは安全に保存されます。';

  @override
  String get privacyPolicyComingSoon => '詳細なプライバシーポリシーは近日追加されます。';

  @override
  String get termsOfServiceText =>
      'Bahamutを使用することで、これらの規約に同意したことになります。このアプリケーションは教育目的で、学業を支援するために設計されています。';

  @override
  String get termsOfServiceComingSoon => '詳細な利用規約は近日追加されます。';

  @override
  String get themeSettingsComingSoon => 'テーマ設定は近日追加されます';

  @override
  String get emailVerificationComingSoon => 'メール確認機能は近日追加されます';

  @override
  String get welcomeGreeting => 'ようこそ、';

  @override
  String get premium => 'プレミアム';

  @override
  String get seeAll => 'すべて表示';

  @override
  String get gift => '贈り物';

  @override
  String get giftNow => '今すぐ贈る';

  @override
  String get giftDescription => '教育を共有し、成功を祝いましょう！';

  @override
  String get giftSubtitle => 'すぐに贈り物を送って、友達が困っている質問を解決できるようにしましょう。';

  @override
  String get recentActivities => '最近の活動';

  @override
  String get noActivitiesYet => 'まだ活動がありません';

  @override
  String get dailyProgress => '1日の進捗';

  @override
  String get today => '今日';

  @override
  String get goal => '目標';

  @override
  String get solved => '解決済み';

  @override
  String get remaining => '残り';

  @override
  String get questions => '質問';

  @override
  String get personal => '個人:';

  @override
  String get giftLabel => '贈り物:';

  @override
  String totalQuestions(int count) {
    return '合計: $count問';
  }

  @override
  String get openCameraAndScan => 'カメラを開いて質問をスキャン';

  @override
  String get giftDialogTitle => '贈り物';

  @override
  String get giftDialogDescription => '友達の電話番号またはIDを入力し、贈り物パッケージを選択';

  @override
  String get id => 'ID';

  @override
  String get selectPackage => 'パッケージを選択';

  @override
  String get enterPhoneOrId => '電話番号またはIDを入力';

  @override
  String get userNotFound => 'この電話番号/IDは登録されていません';

  @override
  String get confirm => '確認';

  @override
  String confirmGiftMessage(String identifier, String name, String product) {
    return '電話番号/ID \"$identifier\"の\"$name\"に\"$product\"を贈ってもよろしいですか？';
  }

  @override
  String get yesGift => 'はい、贈ります';

  @override
  String get user => 'ユーザー';

  @override
  String get level => 'レベル';

  @override
  String todayQuestionsProgress(int used, int remaining) {
    return '今日$used問質問しました。目標に到達するためにあと$remaining問質問できます。';
  }

  @override
  String todayGoalReached(int used) {
    return '今日$used問質問しました。1日の目標に到達しました！🎉';
  }

  @override
  String get unlimitedQuestionsPro => 'プロメンバーシップにより、無制限に質問できます';

  @override
  String get quotaFullPro => 'クォータが満杯です。プロメンバーシップで無制限に質問できます。';

  @override
  String get noGiftPackagesAvailable => 'まだ贈り物パッケージが利用できません';

  @override
  String get userNotFoundByPhone => 'この電話番号で登録されたユーザーが見つかりません';

  @override
  String get userNotFoundById => 'このIDで登録されたユーザーが見つかりません';

  @override
  String get noProductsAvailable => '現在利用可能な製品がありません';

  @override
  String get mostPopular => '最も人気';

  @override
  String get bestValue => '最高の価値';

  @override
  String get mostCredits => '最も多くのクレジット';

  @override
  String dailyLimitQuestions(int limit) {
    return '1日の制限: $limit問';
  }

  @override
  String get priority => '優先';

  @override
  String get errorProductInfoFailed => '製品情報を読み込めませんでした。もう一度お試しください。';

  @override
  String productPurchased(String productName) {
    return '$productNameを購入しました！';
  }

  @override
  String creditsAdded(int amount) {
    return '+$amountクレジットが追加されました';
  }

  @override
  String get friendPhoneNumber => '友達の電話番号';

  @override
  String get friendId => '友達のID';

  @override
  String get userIdHint => 'ユーザーID';

  @override
  String get phoneNumberRequired => '電話番号を入力してください';

  @override
  String get idRequired => 'IDを入力してください';

  @override
  String get credits => 'クレジット';

  @override
  String get photoQualityWarning => '送信する前に、写真が鮮明でテキストが読みやすいことを確認してください。';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get deleteAccountTitle => 'アカウントを削除するためにここにいないことを願っています 😔';

  @override
  String get deleteAccountMessage =>
      '問題がある場合は、アプリ内からサポートリクエストを送信するか、huseyinnkc@gmail.com にメールを送信できます。';

  @override
  String get deleteAccountConfirm => 'アカウントを削除してもよろしいですか？';

  @override
  String get deleteAccountCancel => 'キャンセル';

  @override
  String get deleteAccountConfirmButton => 'はい、アカウントを削除します';

  @override
  String get deleteAccountSuccess => 'アカウントが削除されました。またお会いできることを願っています。';

  @override
  String get deleteAccountError => 'アカウントの削除中にエラーが発生しました';

  @override
  String get deleteAccountNoSession => 'ユーザーセッションが見つかりません。再度ログインしてください。';

  @override
  String get copiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get referralId => '紹介ID';

  @override
  String get referralIdHint => '友達のIDを入力してください';

  @override
  String get referralIdInfo => '紹介IDを入力すると、友達が2クレジット獲得できます！';

  @override
  String get welcomeTitle => 'ようこそ！';

  @override
  String get welcomeMessage => 'Bahamutファミリーにご参加いただき、ありがとうございます！';

  @override
  String get deleteAccountCountdown => '待つ';

  @override
  String get termsAcceptancePrefix => 'プライバシーポリシーと利用規約を読み、同意しました。';

  @override
  String get and => 'と';

  @override
  String get privacyPolicyAndTerms => 'プライバシーポリシーと利用規約';

  @override
  String get signInWithGoogle => 'Googleでサインイン';

  @override
  String get signUpWithGoogle => 'Googleで登録';

  @override
  String get termsAcceptanceForRegister => 'プライバシーポリシーと利用規約を読み、同意しました。';

  @override
  String get optional => '任意';

  @override
  String get accountNotFound => 'アカウントが見つかりませんでした。まず登録してください。';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeUpdated => 'テーマが更新されました';

  @override
  String get deleteAccountWarning => 'この操作は元に戻せません';

  @override
  String get noCreditsTitle => 'No Credits';

  @override
  String get noCreditsMessage =>
      'You do not have credits to solve questions. Please purchase credits from the market.';

  @override
  String get goToMarket => 'Go to Market';
}
