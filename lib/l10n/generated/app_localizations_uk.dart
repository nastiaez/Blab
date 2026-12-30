// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get enterSignupCode => 'Введіть код підтвердження';

  @override
  String get signupCodeSentTo => 'Ми надіслали шестизначний код на';

  @override
  String get resendSignupCode => 'Надіслати код ще раз';

  @override
  String get codeVerifying => 'Перевіряємо…';

  @override
  String get codeInvalid => 'Код недійсний або застарілий. Запросіть новий.';

  @override
  String get appName => 'Blab';

  @override
  String get wordHelpPending => 'Пояснення слова ще не готове.';

  @override
  String get unsupportedLanguageHint => 'Blab поки не розмовляє цією мовою.';

  @override
  String get back => 'Назад';

  @override
  String get apply => 'Застосувати';

  @override
  String get undo => 'Скасувати';

  @override
  String get retry => 'Повторити';

  @override
  String get viewOriginal => 'Показати оригінал';

  @override
  String get original => 'Оригінал';

  @override
  String get listen => 'Слухати';

  @override
  String get save => 'Зберегти';

  @override
  String get cancel => 'Скасувати';

  @override
  String get send => 'Надіслати';

  @override
  String get done => 'Готово';

  @override
  String get delete => 'Видалити';

  @override
  String get copy => 'Копіювати';

  @override
  String get edit => 'Редагувати';

  @override
  String get reportMessage => 'Поскаржитися на повідомлення';

  @override
  String get report => 'Поскаржитися';

  @override
  String get reply => 'Відповісти';

  @override
  String get chats => 'Чати';

  @override
  String get profile => 'Профіль';

  @override
  String get account => 'Обліковий запис';

  @override
  String get settings => 'Налаштування';

  @override
  String get translationPreferences => 'Налаштування перекладу';

  @override
  String get yourGrammaticalForm => 'Твоя граматична форма';

  @override
  String partnerGrammaticalForm(String name) {
    return 'Граматична форма для $name';
  }

  @override
  String get conversationTone => 'Тон розмови';

  @override
  String get grammaticalForm => 'Граматична форма';

  @override
  String get notSet => 'Не вказано';

  @override
  String get formFeminine => 'Жіноча';

  @override
  String get formMasculine => 'Чоловіча';

  @override
  String get toneInformal => 'Неформальний';

  @override
  String get toneRespectful => 'Шанобливий';

  @override
  String get couldNotSavePreference => 'Не вдалося зберегти. Спробуй ще раз.';

  @override
  String get interfaceLanguage => 'Мова інтерфейсу';

  @override
  String get interfaceLanguageHelp =>
      'Виберіть мову меню, кнопок та інших системних текстів у застосунку.';

  @override
  String switchedToLanguage(String language) {
    return 'Мову змінено на $language';
  }

  @override
  String get couldNotSaveLanguage =>
      'Не вдалося зберегти мову інтерфейсу. Спробуйте ще раз.';

  @override
  String get knownLanguages => 'Мови, які ти розумієш';

  @override
  String get knownLanguagesHelp =>
      'Вибери всі мови, які можеш читати без перекладу. У звичайному режимі повідомлення цими мовами залишаються без змін.';

  @override
  String get translationLanguage => 'Мова перекладу';

  @override
  String get translationLanguageHelp =>
      'Вибери мову, яку розумієш найкраще. Blab використовує її для перекладів і пояснень.';

  @override
  String get addLanguage => 'Додати мову';

  @override
  String get setPrimaryLanguage => 'Зробити основною мовою';

  @override
  String get languageEnglish => 'Англійська';

  @override
  String get languageDutch => 'Нідерландська';

  @override
  String get languageFrench => 'Французька';

  @override
  String get languageUkrainian => 'Українська';

  @override
  String get languageGerman => 'Німецька';

  @override
  String get languageDanish => 'Данська';

  @override
  String get languageFinnish => 'Фінська';

  @override
  String get languageKorean => 'Корейська';

  @override
  String get languageMarathi => 'Маратхі';

  @override
  String get languagePolish => 'Польська';

  @override
  String get marathiScript => 'Писемність маратхі';

  @override
  String get languageHindi => 'Гінді';

  @override
  String get languageItalian => 'Італійська';

  @override
  String get languagePortuguese => 'Португальська';

  @override
  String get languageSpanish => 'Іспанська';

  @override
  String get languageTamil => 'Тамільська';

  @override
  String get languageTurkish => 'Турецька';

  @override
  String get authTagline => 'Вивчай мову, спілкуючись із другом.';

  @override
  String signUpToChat(String name) {
    return 'Зареєструйся, щоб спілкуватися з $name.';
  }

  @override
  String logInToChat(String name) {
    return 'Увійди, щоб спілкуватися з $name.';
  }

  @override
  String get name => 'Ім\'я';

  @override
  String get firstNameHint => 'Твоє ім’я';

  @override
  String get email => 'Електронна пошта';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get password => 'Пароль';

  @override
  String get forgotPassword => 'Не пам’ятаєш пароль?';

  @override
  String get forgotYourPassword => 'Не пам’ятаєш пароль?';

  @override
  String get joinBlab => 'Приєднатися до Blab';

  @override
  String get logIn => 'Увійти';

  @override
  String get signUp => 'Зареєструватися';

  @override
  String get alreadyHaveAccount => 'Уже маєш обліковий запис? Увійди';

  @override
  String get newToBlab => 'Вперше в Blab? Зареєструйся';

  @override
  String get orUseEmail => 'або скористайся поштою';

  @override
  String get continueWithGoogle => 'Продовжити з Google';

  @override
  String get continueWithApple => 'Продовжити з Apple';

  @override
  String get byContinuing => 'Продовжуючи, ти погоджуєшся з нашими ';

  @override
  String get terms => 'Умовами';

  @override
  String get and => ' і ';

  @override
  String get privacyPolicy => 'Політикою конфіденційності';

  @override
  String get ageConfirmation =>
      ' та підтверджуєш, що тобі щонайменше 13 років.';

  @override
  String get enterEmail => 'Введи електронну пошту';

  @override
  String get enterValidEmail => 'Введи дійсну адресу електронної пошти';

  @override
  String get emailResetLink => 'Надіслати посилання';

  @override
  String get checkYourEmail => 'Перевір пошту';

  @override
  String resetLinkSent(String email) {
    return 'Ми надіслали посилання для скидання пароля на адресу $email';
  }

  @override
  String get backToLogin => 'Назад до входу';

  @override
  String get setNewPassword => 'Установи новий пароль';

  @override
  String get newPassword => 'Новий пароль';

  @override
  String get confirmNewPassword => 'Підтверди новий пароль';

  @override
  String get saveNewPassword => 'Зберегти новий пароль';

  @override
  String get passwordUpdated => 'Пароль оновлено';

  @override
  String get showPassword => 'Показати пароль';

  @override
  String get hidePassword => 'Сховати пароль';

  @override
  String get passwordWeak => 'Слабкий';

  @override
  String get passwordFair => 'Середній';

  @override
  String get passwordStrong => 'Надійний';

  @override
  String get passwordMinHint => 'Щонайменше 6 символів';

  @override
  String get passwordMinLength => 'Використай щонайменше 6 символів';

  @override
  String get passwordsDoNotMatch => 'Паролі не збігаються';

  @override
  String get enterDisplayName => 'Введи ім’я в профілі';

  @override
  String get displayNameTooLong =>
      'Ім’я в профілі має містити не більше 50 символів';

  @override
  String get displayNameUnsupported =>
      'Ім’я в профілі містить непідтримувані символи';

  @override
  String get editProfile => 'Редагувати профіль';

  @override
  String get displayName => 'Ім’я в профілі';

  @override
  String get yourName => 'Твоє ім’я';

  @override
  String get profileUpdated => 'Профіль оновлено ✓';

  @override
  String get couldNotUpdateProfile =>
      'Не вдалося оновити профіль. Спробуй ще раз.';

  @override
  String get couldNotLoadProfile => 'Не вдалося завантажити профіль.';

  @override
  String get changeEmail => 'Змінити пошту';

  @override
  String get currentEmail => 'ПОТОЧНА ПОШТА';

  @override
  String get newEmail => 'Нова пошта';

  @override
  String get emailChangeHelp =>
      'Ми надішлемо посилання для підтвердження. Стара пошта залишатиметься активною до підтвердження.';

  @override
  String get checkYourInbox => 'Перевір вхідні';

  @override
  String emailConfirmationSent(String email) {
    return 'Ми надіслали посилання для підтвердження на\n$email. Натисни його, щоб завершити зміну.';
  }

  @override
  String get enterNewEmail => 'Введи нову адресу електронної пошти';

  @override
  String get emailAlreadyUsed => 'Це вже твоя електронна пошта';

  @override
  String get changePassword => 'Змінити пароль';

  @override
  String get currentPassword => 'Поточний пароль';

  @override
  String get enterCurrentPassword => 'Введи поточний пароль';

  @override
  String get enterNewPassword => 'Введи новий пароль';

  @override
  String get confirmPassword => 'Підтверди новий пароль';

  @override
  String get chooseDifferentPassword => 'Вибери інший пароль';

  @override
  String get passwordSignInUnavailable =>
      'Вхід за паролем не ввімкнено для цього облікового запису.';

  @override
  String get privacy => 'Конфіденційність';

  @override
  String get typingIndicators => 'Індикатори набору';

  @override
  String get typingIndicatorsHelp =>
      'Якщо вимкнути, ти не бачитимеш, коли інші друкують, а вони не бачитимуть, коли друкуєш ти.';

  @override
  String get readReceipts => 'Сповіщення про прочитання';

  @override
  String get readReceiptsHelp =>
      'Якщо вимкнути, ти не бачитимеш сповіщень інших, а вони не бачитимуть твоїх.';

  @override
  String get couldNotSavePrivacy =>
      'Не вдалося зберегти налаштування конфіденційності.';

  @override
  String get privacyPolicyTitle => 'Політика конфіденційності';

  @override
  String get termsOfUse => 'Умови використання';

  @override
  String get logOut => 'Вийти';

  @override
  String get logOutQuestion => 'Вийти?';

  @override
  String get logOutHelp =>
      'Для повторного входу знадобляться електронна пошта й пароль (або Google).';

  @override
  String get deleteAccount => 'Видалити обліковий запис';

  @override
  String get deleteAccountPermanent => 'Це незворотно. Буде видалено:';

  @override
  String get allChatsMessages =>
      'Ваш доступ до облікового запису (наявні повідомлення й медіа залишаються видимими для їхніх одержувачів)';

  @override
  String get yourProfile => 'Твій профіль';

  @override
  String get yourSettings => 'Твої налаштування';

  @override
  String get confirmWithPassword => 'Підтвердити паролем';

  @override
  String typeEmailToConfirm(String email) {
    return 'Введи $email для підтвердження';
  }

  @override
  String get deleteForever => 'Видалити назавжди';

  @override
  String get deleteAccountConfirmationTitle =>
      'Видалити обліковий запис назавжди?';

  @override
  String get deleteAccountConfirmationBody => 'Цю дію неможливо скасувати.';

  @override
  String get enterPassword => 'Введи свій пароль';

  @override
  String get enterPasswordToConfirm => 'Введи пароль для підтвердження';

  @override
  String get emailDoesNotMatch => 'Це не збігається з твоєю поштою';

  @override
  String get couldNotDeleteAccount =>
      'Не вдалося видалити обліковий запис. Спробуй ще раз.';

  @override
  String get newChat => 'Новий чат';

  @override
  String get noChatsYet => 'Почни свій перший чат';

  @override
  String get inviteFriendStart => 'Практикуй мову в реальних розмовах.';

  @override
  String get inviteFriend => 'Запросити друга';

  @override
  String get couldNotLoadChats => 'Не вдалося завантажити чати';

  @override
  String get couldNotLoadMessages => 'Не вдалося завантажити повідомлення';

  @override
  String get newConnectionSayHi => 'Новий контакт · привітайся';

  @override
  String get typing => 'друкує...';

  @override
  String get offline => 'Немає мережі';

  @override
  String get noConnection => 'Немає з’єднання';

  @override
  String relativeMinutes(int count) {
    return '$count хв';
  }

  @override
  String relativeHours(int count) {
    return '$count год';
  }

  @override
  String relativeDays(int count) {
    return '$count дн';
  }

  @override
  String get chooseLanguageToPractice => 'Я хочу вивчати...';

  @override
  String get chooseLanguageToPracticeHelp =>
      'Її можна змінити пізніше в налаштуваннях.';

  @override
  String get startPracticing => 'Почати практику';

  @override
  String newMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нового повідомлення',
      many: '$count нових повідомлень',
      few: '$count нові повідомлення',
      one: '1 нове повідомлення',
    );
    return '$_temp0';
  }

  @override
  String nowLearning(String language) {
    return 'Тепер вивчаєш: $language';
  }

  @override
  String get practiceModeTipTitle => 'Режим практики';

  @override
  String get normalModeTipTitle => 'Звичайний режим';

  @override
  String practiceModeTipBody(String practiceLanguage, String knownLanguage) {
    return 'Повідомлення відображаються мовою $practiceLanguage. Blab допомагає виправляти помилки й перекладає з мови $knownLanguage. Перемкнися на звичайний режим, щоб побачити оригінал.';
  }

  @override
  String get normalModeTipBody =>
      'Повідомлення мовами, які ти знаєш, залишаються без змін. Інші перекладаються. Натисни й утримуй, щоб побачити оригінал.';

  @override
  String get editKnownLanguages => 'Змінити відомі мови';

  @override
  String get noMessagesYet => 'Повідомлень поки немає…';

  @override
  String get sendMessageToStart => 'Надішли повідомлення, щоб почати.';

  @override
  String get couldNotOpenPhotos => 'Не вдалося відкрити фото. Спробуй ще раз.';

  @override
  String get camera => 'Камера';

  @override
  String get addCaption => 'Додай підпис…';

  @override
  String get chooseGrammaticalForm => 'Вибери граматичну форму';

  @override
  String get chooseYourGenderedForm => 'Вибери свою форму за родом';

  @override
  String choosePersonsGenderedForm(String name) {
    return 'Вибери форму за родом для $name';
  }

  @override
  String reactWith(String emoji) {
    return 'Відреагувати $emoji';
  }

  @override
  String get moreReactions => 'Інші реакції';

  @override
  String get learningLanguage => 'Мова вивчення';

  @override
  String get learningLanguageHelp =>
      'Вибери мову, яку хочеш вивчати в цьому чаті. Її можна змінити будь-коли.';

  @override
  String get chatMenu => 'Меню чату';

  @override
  String get normalMode => 'Звичайний';

  @override
  String get practiceMode => 'Практика';

  @override
  String practiceComposerHint(String learningLanguage, String knownLanguage) {
    return 'Пиши: $learningLanguage або $knownLanguage';
  }

  @override
  String get translationLimitReached => 'Ліміт перекладів вичерпано';

  @override
  String get translationUnavailable => 'Переклад недоступний';

  @override
  String get translating => 'Переклад…';

  @override
  String get checking => 'Перевірка…';

  @override
  String get couldntTranslateRetry => 'Не вдалося перекласти · Повторити';

  @override
  String get couldntTranslateWordRetry => 'Не вдалося перекласти. Повторити';

  @override
  String get couldntCheckRetry => 'Не вдалося перевірити · Повторити';

  @override
  String get correction => 'Виправлення';

  @override
  String get possibleCorrection => 'Можливе виправлення';

  @override
  String get edited => 'відредаговано';

  @override
  String get sending => 'Надсилання';

  @override
  String get delivered => 'Доставлено';

  @override
  String get read => 'Прочитано';

  @override
  String get failedToSend => 'Не надіслано · Натисни, щоб повторити';

  @override
  String get attach => 'Прикріпити';

  @override
  String get message => 'Повідомлення';

  @override
  String get sayHi => 'Привітайся';

  @override
  String replyingTo(Object name) {
    return 'Відповідь для $name';
  }

  @override
  String get editingMessage => 'Редагувати повідомлення';

  @override
  String get messageFailed => 'Не вдалося надіслати повідомлення';

  @override
  String get copied => 'Скопійовано';

  @override
  String get messageDeleted => 'Повідомлення видалено';

  @override
  String get deleteMessageQuestion => 'Видалити повідомлення?';

  @override
  String deleteMessageBody(String name) {
    return 'Це повідомлення також буде видалено для $name.';
  }

  @override
  String get thanksReport => 'Дякуємо — ми це перевіримо.';

  @override
  String get couldNotReport => 'Не вдалося надіслати скаргу. Спробуй ще раз.';

  @override
  String get couldNotSaveLearningLanguage =>
      'Не вдалося зберегти мову. Спробуй ще раз.';

  @override
  String get sendInvite => 'Надіслати запрошення';

  @override
  String get pickLanguage => 'Вибери мову';

  @override
  String get pickLanguageHelp =>
      'Ми перекладатимемо всі повідомлення цією мовою. Ти можеш змінити її будь-коли.';

  @override
  String get continueAction => 'Продовжити';

  @override
  String get onboardingWelcomeTitle => 'Спілкуйся з друзями та практикуй мову';

  @override
  String get onboardingLearnTitle =>
      'Вивчай слова в контексті. Будуй природні речення';

  @override
  String get onboardingLearningStatus => 'Ти вивчаєш англійську';

  @override
  String get onboardingLearningConversationSemantics =>
      'Навчальна розмова англійською з виправленням і перекладом';

  @override
  String get signupMethodTitle => 'Зареєструйся та\nпочни навчатися';

  @override
  String get loginMethodTitle => 'Увійди в Blab';

  @override
  String get continueWithEmail => 'Продовжити з поштою';

  @override
  String get signUpWithEmail => 'Зареєструватися через пошту';

  @override
  String get createAccount => 'Створити обліковий запис';

  @override
  String get dontHaveAccountSignUp =>
      'Ще не маєш облікового запису? Зареєструйся';

  @override
  String get onboardingLegal =>
      'Продовжуючи, ти погоджуєшся з Умовами користування та Політикою конфіденційності Blab.';

  @override
  String get onboardingLegalPrefix => 'Продовжуючи, ти погоджуєшся з ';

  @override
  String get onboardingLegalTerms => 'Умовами користування';

  @override
  String get onboardingLegalAnd => ' та ';

  @override
  String get onboardingLegalPrivacy => 'Політикою конфіденційності Blab.';

  @override
  String get confirmNameTitle => 'Як тебе звати?';

  @override
  String get yourNameHint => 'Твоє ім’я';

  @override
  String get nextAction => 'Далі';

  @override
  String get onboardingLearningLanguageTitle => 'Мова, яку ти хочеш вивчати';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Вибери мову, яку хочеш практикувати в чатах. Ти зможеш змінити її пізніше.';

  @override
  String get languageYouUnderstandTitle => 'Мова, яку ти розумієш';

  @override
  String get languageYouUnderstandSubtitle =>
      'Blab перекладатиме повідомлення цією мовою. Ти зможеш змінити її пізніше';

  @override
  String get startChatting => 'Почати спілкування';

  @override
  String get resetLinkExpiredTitle => 'Термін дії посилання минув';

  @override
  String get resetLinkExpiredBody =>
      'Це посилання більше не дійсне. Запроси нове, щоб вибрати пароль.';

  @override
  String get requestNewLink => 'Запросити нове посилання';

  @override
  String get didntReceiveIt => 'Не бачиш листа?';

  @override
  String get sendAgain => 'Надіслати ще раз';

  @override
  String get emailSent => 'Лист надіслано';

  @override
  String sendAgainIn(int seconds) {
    return 'Повторити через $seconds с';
  }

  @override
  String get sendLinkHelp => 'Надішли посилання, щоб почати спілкування.';

  @override
  String get onePersonInvite =>
      'Це посилання може використати лише одна людина.';

  @override
  String get validFor48Hours => 'Дійсне протягом 48 годин.';

  @override
  String get creatingLink => 'Створення посилання…';

  @override
  String get shareInvite => 'Поділитися запрошенням';

  @override
  String get change => 'Змінити';

  @override
  String get couldNotCreateInvite =>
      'Не вдалося створити запрошення. Спробуй ще раз.';

  @override
  String get shareInviteLink => 'Поділитися посиланням';

  @override
  String get more => 'Більше';

  @override
  String get linkCopied => 'Посилання скопійовано';

  @override
  String get copyLink => 'Копіювати посилання';

  @override
  String get pasteInChat => 'Тепер встав його в чат';

  @override
  String groupPracticingLanguage(Object language) {
    return 'Практика: $language';
  }

  @override
  String practicingLanguage(Object language) {
    return 'Ти практикуєш $language.';
  }

  @override
  String get shareYourInvite => 'Поділися посиланням на запрошення.';

  @override
  String validUntil(Object date) {
    return 'Дійсне до $date.';
  }

  @override
  String get inviteAlreadyClaimed => 'Це запрошення вже прийнято';

  @override
  String askForFreshLink(Object name) {
    return 'Попроси $name надіслати нове посилання';
  }

  @override
  String get goToChats => 'До чатів';

  @override
  String get inviteNotFound => 'Не вдалося знайти це запрошення.';

  @override
  String get checkInviteLink => 'Перевір посилання або попроси нове.';

  @override
  String get sayHello => 'Привітатися';

  @override
  String sayWord(Object word) {
    return 'Сказати «$word»';
  }

  @override
  String get aFriend => 'Друг';

  @override
  String get you => 'Ти';

  @override
  String get partner => 'Співрозмовник';

  @override
  String get yourself => 'себе';

  @override
  String get couldNotEditMessage =>
      'Не вдалося відредагувати повідомлення. Спробуй ще раз.';

  @override
  String get today => 'Сьогодні';

  @override
  String get yesterday => 'Учора';

  @override
  String get now => 'Зараз';

  @override
  String get newLabel => 'Нове';

  @override
  String get inviteCardTitle => 'Спілкуймося в Blab';

  @override
  String get inviteLinkUnavailable => 'Посилання на запрошення недоступне';

  @override
  String get openingShareSheet => 'Відкриваємо варіанти поширення…';

  @override
  String get couldNotOpenSharing =>
      'Не вдалося відкрити меню поширення. Спробуй ще раз.';

  @override
  String get openingInvite => 'Відкриваємо запрошення';

  @override
  String get couldNotOpenInvite => 'Не вдалося відкрити запрошення.';

  @override
  String get tryAgainToContinue => 'Спробуй ще раз, щоб продовжити.';

  @override
  String get askFriendForNewLink =>
      'Попроси того, хто тебе запросив, надіслати нове посилання.';

  @override
  String inviteShareMessage(String link) {
    return 'Спілкуймося в Blab: $link';
  }

  @override
  String get inviteShareBlurb => 'Спілкуймося в Blab.';

  @override
  String get inviteEmailSubject => 'Спілкуймося в Blab';

  @override
  String get inviteSelfClaim => 'Не можна скористатися власним запрошенням.';

  @override
  String get inviteInvalidLanguage =>
      'Вибери підтримувану мову й спробуй ще раз.';

  @override
  String get invitedYouToChat => 'запрошує тебе до чату';

  @override
  String joinPerson(Object name) {
    return 'Приєднатися до $name';
  }

  @override
  String get inviteExpired => 'Термін дії запрошення минув';

  @override
  String get alreadyConnected => 'Ви вже спілкуєтеся. Відкрий чат, щоб почати.';

  @override
  String get openChat => 'Відкрити чат';

  @override
  String get yourInviteExpired => 'Термін дії твого запрошення минув.';

  @override
  String get inviteExpiredHelp =>
      'Ніхто не приєднався протягом 48 годин. Надішли нове посилання.';

  @override
  String get sendNewInvite => 'Надіслати нове запрошення';

  @override
  String youLearnLanguage(Object language) {
    return 'Ти вивчаєш $language';
  }

  @override
  String personLearnsLanguage(Object language, Object name) {
    return '$name вивчає $language';
  }

  @override
  String youAreLearningLanguageWithPerson(Object language, Object name) {
    return 'Ти вивчаєш $language з $name';
  }

  @override
  String get sendAnyMessage => 'Надішли повідомлення, щоб почати.';

  @override
  String get languages => 'Мови';

  @override
  String speaksNatively(Object language) {
    return 'Рідна мова — $language';
  }

  @override
  String learningWithYou(Object language) {
    return 'Вивчає $language разом із тобою';
  }

  @override
  String get chat => 'Чат';

  @override
  String get startedJustNow => 'Щойно почали спілкуватися';

  @override
  String startedMinutesAgo(Object count) {
    return 'Почали спілкуватися $count хв тому';
  }

  @override
  String startedHoursAgo(Object count) {
    return 'Почали спілкуватися $count год тому';
  }

  @override
  String startedDaysAgo(Object count) {
    return 'Почали спілкуватися $count дн тому';
  }

  @override
  String startedMonthsAgo(Object count) {
    return 'Почали спілкуватися $count міс тому';
  }

  @override
  String get safety => 'Безпека';

  @override
  String reportPerson(Object name) {
    return 'Поскаржитися на $name';
  }

  @override
  String blockPerson(Object name) {
    return 'Заблокувати $name';
  }

  @override
  String unblockPerson(Object name) {
    return 'Розблокувати $name';
  }

  @override
  String personBlocked(Object name) {
    return '$name заблоковано';
  }

  @override
  String personUnblocked(Object name) {
    return '$name розблоковано';
  }

  @override
  String get couldNotBlock => 'Не вдалося заблокувати. Спробуй ще раз.';

  @override
  String get couldNotUnblock => 'Не вдалося розблокувати. Спробуй ще раз.';

  @override
  String get reportSpam => 'Спам або шахрайство';

  @override
  String get reportHarassment => 'Домагання або цькування';

  @override
  String get reportHate => 'Ненависницькі висловлювання';

  @override
  String get reportSexual => 'Сексуальний або неприйнятний вміст';

  @override
  String get reportChildSafety => 'Безпека дітей';

  @override
  String get reportOther => 'Інша причина';

  @override
  String get inviteClaimExpired => 'Термін дії запрошення минув.';

  @override
  String get inviteClaimUsed => 'Це запрошення вже використано.';

  @override
  String get inviteClaimInvalid => 'Це запрошення недійсне.';

  @override
  String get inviteClaimFailed =>
      'Не вдалося прийняти запрошення. Спробуй ще раз.';

  @override
  String get appleSignInSoon => 'Вхід через Apple незабаром буде доступний';

  @override
  String get invalidCredentials => 'Неправильна електронна пошта або пароль';

  @override
  String get accountAlreadyExists => 'Обліковий запис із цією поштою вже існує';

  @override
  String get confirmEmailInbox => 'Перевір вхідні, щоб підтвердити пошту';

  @override
  String get somethingWentWrong => 'Сталася помилка. Спробуй ще раз.';

  @override
  String get currentPasswordIncorrect => 'Поточний пароль неправильний';

  @override
  String get signInAgain => 'Увійди знову, перш ніж змінювати пароль';

  @override
  String get tooManyAttempts => 'Забагато спроб. Спробуй пізніше.';

  @override
  String get couldNotUpdatePassword =>
      'Не вдалося оновити пароль. Спробуй ще раз.';

  @override
  String get emailChanged => 'Пошту змінено';

  @override
  String get someoneJoined => 'Хтось приєднався.';

  @override
  String personJoined(Object name) {
    return '$name приєднався(-лася).';
  }

  @override
  String get notifications => 'Сповіщення';

  @override
  String get showMessagePreviews => 'Показувати текст повідомлень';

  @override
  String get showMessagePreviewsHelp =>
      'Показувати відправника й оригінал повідомлення у сповіщеннях.';

  @override
  String get androidNotificationSettings => 'Налаштування сповіщень Android';

  @override
  String get notificationsEnabled => 'Сповіщення ввімкнено';

  @override
  String get notificationsDisabled => 'Сповіщення вимкнено';

  @override
  String get notificationsNotRequested =>
      'Відкрий чат, щоб увімкнути сповіщення';

  @override
  String get notificationsUnavailable => 'Сповіщення недоступні в цій збірці';

  @override
  String get couldNotSaveNotifications =>
      'Не вдалося зберегти налаштування сповіщень.';

  @override
  String get enableNotificationsReminder =>
      'Увімкніть сповіщення, щоб не пропускати повідомлення партнера';

  @override
  String get dismiss => 'Закрити';

  @override
  String get photos => 'Фото';

  @override
  String get photoAccessNeeded => 'Потрібен доступ до фото';

  @override
  String get photoAccessNeededBody =>
      'Дозволь доступ до фото, щоб надіслати одне в чаті.';

  @override
  String get openSettings => 'Відкрити налаштування';

  @override
  String get noPhotosFound => 'Поки що немає фото';

  @override
  String get photoMessagePreview => 'Фото';

  @override
  String get searchEmoji => 'Пошук емодзі';

  @override
  String reactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count реакції',
      many: '$count реакцій',
      few: '$count реакції',
      one: '$count реакція',
    );
    return '$_temp0';
  }

  @override
  String get tapToRemove => 'Натисни, щоб прибрати';

  @override
  String usingFeminineForms(String person) {
    return 'Жіночі форми для $person';
  }

  @override
  String usingMasculineForms(String person) {
    return 'Чоловічі форми для $person';
  }

  @override
  String get usingFeminineFormsForYou => 'Жіночі форми для тебе';

  @override
  String get usingMasculineFormsForYou => 'Чоловічі форми для тебе';

  @override
  String get readingScript => 'Писемність для читання';

  @override
  String get hindiScript => 'Писемність гінді';

  @override
  String get tamilScript => 'Тамільська писемність';

  @override
  String get nativeScripts => 'Рідні писемності';

  @override
  String get englishLetters => 'Латинські літери';

  @override
  String learningTimelineMarker(String languageCode) {
    String _temp0 = intl.Intl.selectLogic(languageCode, {
      'nl': 'Тепер вивчаєш нідерландську.',
      'en': 'Тепер вивчаєш англійську.',
      'fr': 'Тепер вивчаєш французьку.',
      'de': 'Тепер вивчаєш німецьку.',
      'hi': 'Тепер вивчаєш гінді.',
      'it': 'Тепер вивчаєш італійську.',
      'pt': 'Тепер вивчаєш португальську.',
      'es': 'Тепер вивчаєш іспанську.',
      'ta': 'Тепер вивчаєш тамільську.',
      'tr': 'Тепер вивчаєш турецьку.',
      'uk': 'Тепер вивчаєш українську.',
      'da': 'Тепер вивчаєш данську.',
      'fi': 'Тепер вивчаєш фінську.',
      'ko': 'Тепер вивчаєш корейську.',
      'mr': 'Тепер вивчаєш маратхі.',
      'pl': 'Тепер вивчаєш польську.',
      'other': 'Тепер вивчаєш англійську.',
    });
    return '$_temp0';
  }

  @override
  String get reportSpamQuestion => 'Поскаржитися на спам?';

  @override
  String reportPersonSpamQuestion(String name) {
    return 'Поскаржитися на спам від $name?';
  }

  @override
  String reportPersonSpamBody(String name) {
    return 'Blab отримає сповіщення, що $name може надсилати спам. Повідомлення з цього чату не буде додано.';
  }

  @override
  String get submitSpamReport => 'Поскаржитися на спам';

  @override
  String get reportAndBlock => 'Поскаржитися й заблокувати';

  @override
  String get reportSubmitted => 'Скаргу надіслано';

  @override
  String get couldNotReportOrBlock =>
      'Не вдалося поскаржитися й заблокувати. Спробуйте ще раз.';

  @override
  String get reportSucceededBlockFailed =>
      'Скаргу надіслано. Не вдалося заблокувати.';

  @override
  String blockSucceededReportFailed(String name) {
    return '$name заблоковано. Не вдалося надіслати скаргу.';
  }

  @override
  String blockPersonQuestion(String name) {
    return 'Заблокувати $name?';
  }

  @override
  String get blockPersonConfirmation =>
      'Ви не зможете надсилати одне одному повідомлення в цьому чаті.';

  @override
  String get block => 'Заблокувати';

  @override
  String get unblock => 'Розблокувати';

  @override
  String youBlockedPerson(String name) {
    return 'Ви заблокували $name';
  }

  @override
  String get showEmoji => 'Показати емодзі';

  @override
  String get showKeyboard => 'Показати клавіатуру';

  @override
  String get jumpToLatest => 'До найновіших повідомлень';

  @override
  String get testInviteOnly => 'Це запрошення для Blab Test';

  @override
  String get openTestApp =>
      'Відкрий його в Blab Test. Попроси організатора надати доступ до тестового застосунку.';

  @override
  String get publicInviteOnly => 'Це запрошення для Blab';

  @override
  String get openPublicApp =>
      'Відкрий його в публічному застосунку Blab. Тестові акаунти й чати окремі.';

  @override
  String get testAccessRequired => 'Потрібен доступ до тестування';

  @override
  String get testAccessRequiredBody =>
      'Попроси організатора схвалити цей акаунт Blab Test.';

  @override
  String get testSessionEnded => 'Цей сеанс тестування завершено';

  @override
  String get testSessionEndedBody =>
      'Твій тестовий акаунт і чати не видалено. Публічний застосунок Blab є окремим.';

  @override
  String get testAccessChecking => 'Підключення…';

  @override
  String get testAccessFailed => 'Не вдалося перевірити доступ до тестування';

  @override
  String get testAccessFailedBody =>
      'Підключися до інтернету та спробуй ще раз.';

  @override
  String get reusableInviteHelp =>
      'Діліться цим посиланням з будь-якою кількістю людей. Нове посилання вимкне старе, але наявні чати залишаться.';

  @override
  String get regenerateInvite => 'Створити нове посилання';

  @override
  String get leaveChat => 'Вийти з чату';

  @override
  String get leftChat => 'Чат завершено';

  @override
  String get leaveChatQuestion => 'Вийти з чату?';

  @override
  String get leaveChatConfirmation =>
      'Ви обоє більше не зможете надсилати повідомлення тут. Історія залишиться. Надішліть нове запрошення, щоб почати новий чат.';

  @override
  String get couldNotLeaveChat => 'Не вдалося вийти з чату. Спробуйте ще раз.';

  @override
  String get deleteChat => 'Видалити чат';

  @override
  String get deleteChatQuestion => 'Видалити чат?';

  @override
  String get deleteChatConfirmation =>
      'Чат та його історію буде видалено лише для вас. Нове повідомлення від іншої людини поверне чат до списку.';

  @override
  String get couldNotDeleteChat => 'Не вдалося видалити чат. Спробуйте ще раз.';

  @override
  String get deleteLeftChatConfirmation =>
      'Чат та його історію буде видалено лише для вас. Інша людина збереже свою копію.';

  @override
  String get updateAvailable => 'Доступне оновлення';

  @override
  String get updateAvailableHint => 'Відкрити сторінку завантаження застосунку';

  @override
  String get updateOpenFailed =>
      'Не вдалося відкрити оновлення. Спробуйте ще раз.';

  @override
  String get updateAction => 'Оновити';

  @override
  String get onboardingGetStarted => 'Розпочати';

  @override
  String get newGroup => 'Нова група';

  @override
  String get groupName => 'Назва групи';

  @override
  String get inviteFriendsAfterCreating =>
      'Запросіть друзів після створення групи.';

  @override
  String get createGroup => 'Створити групу';

  @override
  String get inviteFriends => 'Запросити друзів';

  @override
  String get groupInvitation => 'Запрошення до групи';

  @override
  String anyoneCanJoinGroup(String name) {
    return 'Кожен, хто має це посилання, може приєднатися до $name.';
  }

  @override
  String get newLink => 'Нове посилання';

  @override
  String get joinGroup => 'Приєднатися до групи';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count учасників',
      one: '1 учасник',
    );
    return '$_temp0';
  }

  @override
  String get groupHistoryAfterJoin =>
      'Ви побачите повідомлення, надіслані після приєднання.';

  @override
  String get invalidGroupName => 'Введіть назву групи.';

  @override
  String get couldNotCreateGroup =>
      'Не вдалося створити групу. Спробуйте ще раз.';

  @override
  String get couldNotOpenGroupInvite => 'Не вдалося відкрити це запрошення.';

  @override
  String get groupInvitationUnavailable =>
      'Це запрошення до групи більше недоступне.';

  @override
  String get groupFull => 'Ця група заповнена.';

  @override
  String get couldNotJoinGroup =>
      'Не вдалося приєднатися до групи. Спробуйте ще раз.';

  @override
  String get noGroupMessages => 'Повідомлень ще немає';

  @override
  String get inviteFriendsToStart => 'Запросіть друзів і почніть спілкування.';

  @override
  String get joinAction => 'Приєднатися';

  @override
  String get rejectAction => 'Відхилити';

  @override
  String joinToChatInGroup(String name) {
    return 'Приєднайся, щоб спілкуватися в $name.';
  }

  @override
  String get couldNotRejectGroupInvite =>
      'Не вдалося відхилити запрошення. Спробуй ще раз.';

  @override
  String get groupInfo => 'Про групу';

  @override
  String get groupMembersTitle => 'Учасники';

  @override
  String get seeAll => 'Переглянути всіх';

  @override
  String get editGroupName => 'Змінити назву';

  @override
  String get groupOwner => 'Власник';

  @override
  String get makeGroupOwner => 'Зробити власником';

  @override
  String get couldNotUpdateGroup => 'Не вдалося оновити групу. Спробуй ще раз.';

  @override
  String groupMemberYou(String name) {
    return '$name (ти)';
  }

  @override
  String get groupSharedMedia => 'Спільні медіа';

  @override
  String get groupNoPhotos => 'Фото ще немає';

  @override
  String acceptToReply(String name) {
    return 'Прийми, щоб відповісти $name';
  }

  @override
  String get acceptRequest => 'Прийняти';

  @override
  String get waitingForAcceptance => 'Очікуємо на прийняття';

  @override
  String get messageMember => 'Повідомлення';

  @override
  String get unblockAndMessage => 'Розблокувати й написати';

  @override
  String get viewRequestMessage => 'Переглянути повідомлення';

  @override
  String get viewRequestMessageHelp =>
      'Переглянь повідомлення, перш ніж прийняти запит.';

  @override
  String get leaveGroup => 'Вийти з групи';

  @override
  String get groupOwnerLeaveTitle => 'Спочатку виберіть нового власника';

  @override
  String get groupOwnerLeaveBody =>
      'Перш ніж вийти, відкрийте список учасників і зробіть когось іншого власником групи.';

  @override
  String get gotIt => 'Зрозуміло';

  @override
  String get groupNotificationsOn => 'Увімкнено';

  @override
  String get groupNotificationsOff => 'Вимкнено';

  @override
  String get leaveGroupQuestion => 'Вийти з групи?';

  @override
  String get leaveGroupBody =>
      'Група зникне з твоїх чатів. За запрошенням ти зможеш приєднатися знову.';

  @override
  String get closeGroup => 'Закрити групу';

  @override
  String get closeGroupQuestion => 'Закрити групу?';

  @override
  String get closeGroupBody =>
      'Ти останній учасник. Після виходу групу буде закрито, а посилання-запрошення вимкнено.';

  @override
  String get removeGroupMember => 'Видалити з групи';

  @override
  String get removeGroupMemberQuestion => 'Видалити учасника?';

  @override
  String removeGroupMemberBody(String name) {
    return '$name втратить доступ до цієї групи. Для повернення знадобиться нове запрошення.';
  }

  @override
  String get deleteGroup => 'Видалити групу';

  @override
  String groupMemberJoined(String name) {
    return '$name приєднався(-лася) до групи.';
  }

  @override
  String get deleteGroupQuestion => 'Видалити групу?';

  @override
  String get deleteGroupConfirmation =>
      'Груповий чат та його історію буде видалено лише для тебе. Після нового повідомлення група з’явиться знову.';

  @override
  String get groupInviteLinkTitle => 'Посилання-запрошення';

  @override
  String get groupShareLink => 'Поділитися посиланням';

  @override
  String get groupReplaceLinkTitle => 'Замінити посилання?';

  @override
  String get groupReplaceLinkBody =>
      'Старе посилання більше не працюватиме. Запрошення, уже надіслані в Blab, залишаться чинними.';

  @override
  String get groupSearchFriends => 'Знайти друзів';

  @override
  String get groupFriendsOnBlab => 'Друзі в Blab';

  @override
  String get groupNoFriends =>
      'Немає інших друзів у Blab, яких можна запросити. Ти можеш поділитися посиланням.';

  @override
  String get groupNoMatchingFriends => 'Немає друзів за цим запитом.';

  @override
  String get groupFriendInvited => 'Запрошено';

  @override
  String get groupInvitationsSent => 'Запрошення надіслано.';

  @override
  String get groupInvitationsFailed =>
      'Не вдалося надіслати запрошення. Спробуй ще раз.';

  @override
  String groupSendInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Надіслати запрошення ($count)',
      many: 'Надіслати запрошення ($count)',
      few: 'Надіслати запрошення ($count)',
      one: 'Надіслати запрошення ($count)',
    );
    return '$_temp0';
  }

  @override
  String get inviteShareLink => 'Поділитися посиланням';

  @override
  String get inviteViaLink => 'Запросити за посиланням';

  @override
  String get inviteOutsideBlab => 'Для людей поза Blab';

  @override
  String get inviteResetTitle => 'Скинути посилання-запрошення?';

  @override
  String get inviteResetAction => 'Скинути посилання';

  @override
  String get personalInviteResetBody =>
      'Поточне посилання перестане працювати. Наявні чати не зміняться.';

  @override
  String get groupInviteOutsideTitle => 'Запросити поза Blab';

  @override
  String get groupShareLinkSubtitle => 'Поділитися посиланням';

  @override
  String get groupClearSearch => 'Очистити пошук';

  @override
  String get mentionSomeone => 'Згадати когось';

  @override
  String get noMentionMatches => 'Учасників не знайдено';

  @override
  String get linkOpenBrowser => 'Відкрити в браузері';

  @override
  String get linkCopy => 'Копіювати посилання';

  @override
  String get linkActionFailed =>
      'Не вдалося відкрити або скопіювати це посилання.';

  @override
  String get deletedAccount => 'Видалений обліковий запис';

  @override
  String get accountDeleted => 'Обліковий запис видалено';

  @override
  String get deletedAccountNotice =>
      'Цей обліковий запис видалено. Ви більше не можете надсилати повідомлення.';

  @override
  String get translateMessage => 'Перекласти';

  @override
  String get showMessageTranslation => 'Показати переклад';

  @override
  String get hideMessageTranslation => 'Приховати переклад';

  @override
  String get profilePhotoEditPhoto => 'Редагувати фото';

  @override
  String get profilePhotoCropPhoto => 'Обрізати фото';

  @override
  String get profilePhotoCamera => 'Камера';

  @override
  String get profilePhotoPhoto => 'Фото';

  @override
  String get profilePhotoRemovePhoto => 'Видалити фото';

  @override
  String get profilePhotoConfirmCrop => 'Підтвердити обрізання';

  @override
  String get profilePhotoPhotoError =>
      'Не вдалося відкрити це фото. Спробуйте інше зображення.';

  @override
  String get addressCopy => 'Копіювати адресу';

  @override
  String get addressOpenMaps => 'Відкрити в Google Maps';

  @override
  String get addressCopied => 'Адресу скопійовано';

  @override
  String get addressActionFailed =>
      'Не вдалося відкрити або скопіювати цю адресу.';

  @override
  String get translationReportTitle => 'Повідомити про переклад';

  @override
  String get translationReportQuestion => 'Що пішло не так?';

  @override
  String get translationReportIncorrect => 'Неправильний переклад';

  @override
  String get translationReportPartial => 'Частину не перекладено';

  @override
  String get translationReportWrongLanguage => 'Неправильна мова';

  @override
  String get translationReportFailing => 'Переклад постійно не вдається';

  @override
  String get translationReportChange => 'Змінити';

  @override
  String get translationReportNote => 'Додати примітку (необов’язково)';

  @override
  String get translationReportDisclosure =>
      'Це повідомлення, його переклад і технічні дані буде передано команді Blab.';

  @override
  String get translationReportSend => 'Надіслати звіт';

  @override
  String get translationReportSending => 'Надсилання…';

  @override
  String get translationReportError =>
      'Не вдалося надіслати звіт. Спробуй ще раз.';

  @override
  String get translationReportSent => 'Звіт надіслано';

  @override
  String get translationReportClose => 'Закрити';

  @override
  String get deepDive => 'Deep Dive';

  @override
  String get wordDetails => 'Деталі слова';

  @override
  String get moreWordDetails => 'Докладніше';

  @override
  String get whyThisMistake => 'ЧОМУ ЦЯ ПОМИЛКА?';

  @override
  String get whyThisForm => 'ЧОМУ ЦЯ ФОРМА?';

  @override
  String get wordExamples => 'ПРИКЛАДИ';

  @override
  String get learningDetailsUnavailable => 'Навчальна інформація недоступна';

  @override
  String get audioUnavailable => 'Аудіо недоступне';

  @override
  String get wordMeaningLoading => 'Завантаження…';

  @override
  String get couldntLoadDetailsRetry =>
      'Не вдалося завантажити подробиці · Повторити';

  @override
  String get practiceAiConsentTitle => 'Дозволити ШІ в режимі практики?';

  @override
  String get practiceAiConsentBody =>
      'Якщо ви погодитеся, Blab надсилатиме ваші повідомлення, які підлягають обробці в режимі практики, до Vercel і OpenAI для перекладу та виправлення. Надаючи дозвіл, ви погоджуєтеся не додавати нічиїх конфіденційних персональних даних, зокрема даних про здоров’я, реквізитів фінансових рахунків або номерів державних документів. ШІ можна будь-коли вимкнути в налаштуваннях.';

  @override
  String get practiceAiConsentDetails => 'Як Blab обробляє ваші дані';

  @override
  String get practiceAiConsentAllowAndStart => 'Дозволити ШІ й почати практику';

  @override
  String get practiceAiConsentAllow => 'Дозволити ШІ для практики';

  @override
  String get practiceAiConsentSetting => 'ШІ для режиму практики';

  @override
  String get practiceAiConsentSettingHelp =>
      'Дозволяє перекладати й виправляти ваші повідомлення для режиму практики.';

  @override
  String get practiceAiDetailsTitle => 'Як режим практики використовує ШІ';

  @override
  String get practiceAiDetailsDataTitle => 'Які дані передаються';

  @override
  String get practiceAiDetailsDataBody =>
      'ШІ в режимі практики надсилає ваші повідомлення, які підлягають обробці, і потрібні для перекладу мовні налаштування до Vercel AI Gateway і OpenAI. Скарги надходять команді модерації Blab, а не до сервісу перекладу.';

  @override
  String get practiceAiDetailsChoiceTitle => 'Ваш вибір';

  @override
  String get practiceAiDetailsChoiceBody =>
      'Ви можете й далі спілкуватися у звичайному режимі без цього дозволу. Вимкнути його можна будь-коли: Налаштування → Конфіденційність.';

  @override
  String get practiceAiConsentLoadError =>
      'Не вдалося завантажити налаштування ШІ.';

  @override
  String get notNow => 'Не зараз';

  @override
  String get signupUnavailable =>
      'Не вдалося завершити реєстрацію. Спробуйте ще раз за мить.';

  @override
  String get allChatAiAgreementTitle => 'Згода на використання ШІ';

  @override
  String get withdrawAiAgreement => 'Відкликати згоду на використання ШІ';

  @override
  String get withdrawAiAgreementCaption =>
      'Відкриває розділ «Видалити обліковий запис». Після видалення облікового запису повідомлення більше не передаватимуться сервісам ШІ.';

  @override
  String get onboardingAiConsentLabel =>
      'Дозвольте Blab ділитися вашими повідомленнями з OpenAI для перекладу або виправлення.';

  @override
  String get onboardingAiConsentLearnMore => 'Дізнайтеся більше про те,';

  @override
  String get onboardingAiConsentDataLink => 'як Blab обробляє ваші дані';

  @override
  String get onboardingAiConsentRequired =>
      'Щоб продовжити, погодьтеся на переклад і виправлення за допомогою ШІ.';

  @override
  String get freshAccountRequiresSignUp =>
      'Облікового запису Blab для цього входу не існує. Створіть обліковий запис через «Реєстрація» та прийміть згоду на використання ШІ.';
}
