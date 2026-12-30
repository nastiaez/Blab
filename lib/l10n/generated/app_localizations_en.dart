// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get enterSignupCode => 'Enter verification code';

  @override
  String get signupCodeSentTo => 'We sent a 6-digit code to';

  @override
  String get resendSignupCode => 'Resend code';

  @override
  String get codeVerifying => 'Verifying…';

  @override
  String get codeInvalid =>
      'That code didn’t work. Check it or request a new one.';

  @override
  String get appName => 'Blab';

  @override
  String get wordHelpPending => 'Word help is not ready yet.';

  @override
  String get unsupportedLanguageHint => 'Blab doesn’t speak this one yet.';

  @override
  String get back => 'Back';

  @override
  String get apply => 'Apply';

  @override
  String get undo => 'Undo';

  @override
  String get retry => 'Retry';

  @override
  String get viewOriginal => 'View original';

  @override
  String get original => 'Original';

  @override
  String get listen => 'Listen';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get send => 'Send';

  @override
  String get done => 'Done';

  @override
  String get delete => 'Delete';

  @override
  String get copy => 'Copy';

  @override
  String get edit => 'Edit';

  @override
  String get reportMessage => 'Report message';

  @override
  String get report => 'Report';

  @override
  String get reply => 'Reply';

  @override
  String get chats => 'Chats';

  @override
  String get profile => 'Profile';

  @override
  String get account => 'Account';

  @override
  String get settings => 'Settings';

  @override
  String get translationPreferences => 'Translation preferences';

  @override
  String get yourGrammaticalForm => 'Your grammatical form';

  @override
  String partnerGrammaticalForm(String name) {
    return '$name\'s grammatical form';
  }

  @override
  String get conversationTone => 'Conversation tone';

  @override
  String get grammaticalForm => 'Grammatical form';

  @override
  String get notSet => 'Not set';

  @override
  String get formFeminine => 'Feminine';

  @override
  String get formMasculine => 'Masculine';

  @override
  String get toneInformal => 'Informal';

  @override
  String get toneRespectful => 'Respectful';

  @override
  String get couldNotSavePreference => 'Couldn’t save. Try again.';

  @override
  String get interfaceLanguage => 'Interface language';

  @override
  String get interfaceLanguageHelp =>
      'Pick the language for menus, buttons, and other system text across the app.';

  @override
  String switchedToLanguage(String language) {
    return 'Switched to $language';
  }

  @override
  String get couldNotSaveLanguage =>
      'Could not save the interface language. Try again.';

  @override
  String get knownLanguages => 'Languages you understand';

  @override
  String get knownLanguagesHelp =>
      'Select every language you can read without translation. In Normal mode, messages in these languages stay as written.';

  @override
  String get translationLanguage => 'Translation language';

  @override
  String get translationLanguageHelp =>
      'Choose the language you understand best. Blab uses it for translations and explanations.';

  @override
  String get addLanguage => 'Add language';

  @override
  String get setPrimaryLanguage => 'Set as primary language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageDutch => 'Dutch';

  @override
  String get languageFrench => 'French';

  @override
  String get languageUkrainian => 'Ukrainian';

  @override
  String get languageGerman => 'German';

  @override
  String get languageDanish => 'Danish';

  @override
  String get languageFinnish => 'Finnish';

  @override
  String get languageKorean => 'Korean';

  @override
  String get languageMarathi => 'Marathi';

  @override
  String get languagePolish => 'Polish';

  @override
  String get marathiScript => 'Marathi script';

  @override
  String get languageHindi => 'Hindi';

  @override
  String get languageItalian => 'Italian';

  @override
  String get languagePortuguese => 'Portuguese';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get languageTamil => 'Tamil';

  @override
  String get languageTurkish => 'Turkish';

  @override
  String get authTagline => 'Learn a language by chatting with a friend.';

  @override
  String signUpToChat(String name) {
    return 'Sign up to chat with $name.';
  }

  @override
  String logInToChat(String name) {
    return 'Log in to chat with $name.';
  }

  @override
  String get name => 'Name';

  @override
  String get firstNameHint => 'Your first name';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get forgotYourPassword => 'Forgot your password?';

  @override
  String get joinBlab => 'Join Blab';

  @override
  String get logIn => 'Log in';

  @override
  String get signUp => 'Sign up';

  @override
  String get alreadyHaveAccount => 'Already have an account? Log in';

  @override
  String get newToBlab => 'New to Blab? Sign up';

  @override
  String get orUseEmail => 'or use email';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get byContinuing => 'By continuing, you agree to our ';

  @override
  String get terms => 'Terms';

  @override
  String get and => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get ageConfirmation => ', and confirm you are at least 13.';

  @override
  String get enterEmail => 'Enter your email';

  @override
  String get enterValidEmail => 'Enter a valid email address';

  @override
  String get emailResetLink => 'Email me a reset link';

  @override
  String get checkYourEmail => 'Check your email';

  @override
  String resetLinkSent(String email) {
    return 'We sent a reset link to $email';
  }

  @override
  String get backToLogin => 'Back to log in';

  @override
  String get setNewPassword => 'Set a new password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get saveNewPassword => 'Save new password';

  @override
  String get passwordUpdated => 'Password updated';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get passwordWeak => 'Weak';

  @override
  String get passwordFair => 'Fair';

  @override
  String get passwordStrong => 'Strong';

  @override
  String get passwordMinHint => 'At least 6 characters';

  @override
  String get passwordMinLength => 'Use at least 6 characters';

  @override
  String get passwordsDoNotMatch => 'Passwords don\'t match';

  @override
  String get enterDisplayName => 'Enter your display name';

  @override
  String get displayNameTooLong =>
      'Display name must be 50 characters or fewer';

  @override
  String get displayNameUnsupported =>
      'Display name contains unsupported characters';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get displayName => 'Display name';

  @override
  String get yourName => 'Your name';

  @override
  String get profileUpdated => 'Profile updated ✓';

  @override
  String get couldNotUpdateProfile =>
      'Could not update your profile. Try again.';

  @override
  String get couldNotLoadProfile => 'Couldn\'t load your profile.';

  @override
  String get changeEmail => 'Change email';

  @override
  String get currentEmail => 'CURRENT EMAIL';

  @override
  String get newEmail => 'New email';

  @override
  String get emailChangeHelp =>
      'We\'ll send a confirmation link. Your old email stays active until you confirm.';

  @override
  String get checkYourInbox => 'Check your inbox';

  @override
  String emailConfirmationSent(String email) {
    return 'We sent a confirmation link to\n$email. Tap it to finish the change.';
  }

  @override
  String get enterNewEmail => 'Enter your new email';

  @override
  String get emailAlreadyUsed => 'That\'s already your email';

  @override
  String get changePassword => 'Change password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get enterCurrentPassword => 'Enter your current password';

  @override
  String get enterNewPassword => 'Enter a new password';

  @override
  String get confirmPassword => 'Confirm your new password';

  @override
  String get chooseDifferentPassword => 'Choose a different password';

  @override
  String get passwordSignInUnavailable =>
      'Password sign-in is not enabled for this account.';

  @override
  String get privacy => 'Privacy';

  @override
  String get typingIndicators => 'Typing indicators';

  @override
  String get typingIndicatorsHelp =>
      'If turned off, you won\'t see when others are typing, and they won\'t see when you are.';

  @override
  String get readReceipts => 'Read receipts';

  @override
  String get readReceiptsHelp =>
      'If turned off, you won\'t see read receipts from others, and they won\'t see yours.';

  @override
  String get couldNotSavePrivacy => 'Couldn\'t save privacy setting.';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get logOut => 'Log out';

  @override
  String get logOutQuestion => 'Log out?';

  @override
  String get logOutHelp =>
      'You\'ll need your email and password (or Google) to sign back in.';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountPermanent =>
      'This is permanent. The following will be deleted:';

  @override
  String get allChatsMessages =>
      'Your account access (existing messages and media remain visible to their recipients)';

  @override
  String get yourProfile => 'Your profile';

  @override
  String get yourSettings => 'Your settings and preferences';

  @override
  String get confirmWithPassword => 'Confirm with password';

  @override
  String typeEmailToConfirm(String email) {
    return 'Type $email to confirm';
  }

  @override
  String get deleteForever => 'Delete forever';

  @override
  String get deleteAccountConfirmationTitle =>
      'Delete your account permanently?';

  @override
  String get deleteAccountConfirmationBody => 'This can\'t be undone.';

  @override
  String get enterPassword => 'Enter your password';

  @override
  String get enterPasswordToConfirm => 'Enter your password to confirm';

  @override
  String get emailDoesNotMatch => 'That doesn\'t match your email';

  @override
  String get couldNotDeleteAccount =>
      'Couldn\'t delete your account. Try again.';

  @override
  String get newChat => 'New chat';

  @override
  String get noChatsYet => 'Start your first chat';

  @override
  String get inviteFriendStart =>
      'Practice a language through real conversations.';

  @override
  String get inviteFriend => 'Invite a friend';

  @override
  String get couldNotLoadChats => 'Couldn\'t load chats';

  @override
  String get couldNotLoadMessages => 'Couldn\'t load messages';

  @override
  String get newConnectionSayHi => 'New connection · say hi';

  @override
  String get typing => 'typing...';

  @override
  String get offline => 'Offline';

  @override
  String get noConnection => 'No connection';

  @override
  String relativeMinutes(int count) {
    return '${count}m';
  }

  @override
  String relativeHours(int count) {
    return '${count}h';
  }

  @override
  String relativeDays(int count) {
    return '${count}d';
  }

  @override
  String get chooseLanguageToPractice => 'I want to learn...';

  @override
  String get chooseLanguageToPracticeHelp =>
      'You can change it later in Settings.';

  @override
  String get startPracticing => 'Start practicing';

  @override
  String newMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new messages',
      one: '1 new message',
    );
    return '$_temp0';
  }

  @override
  String nowLearning(String language) {
    return 'Now learning $language';
  }

  @override
  String get practiceModeTipTitle => 'Practice mode';

  @override
  String get normalModeTipTitle => 'Normal mode';

  @override
  String practiceModeTipBody(String practiceLanguage, String knownLanguage) {
    return 'Messages appear in $practiceLanguage. Blab helps correct mistakes and translates from $knownLanguage. Switch to Normal to see the original.';
  }

  @override
  String get normalModeTipBody =>
      'Messages in languages you know stay as written. Others are translated for you. Long-press to see the original.';

  @override
  String get editKnownLanguages => 'Edit known languages';

  @override
  String get noMessagesYet => 'No messages here yet…';

  @override
  String get sendMessageToStart => 'Send any message to start.';

  @override
  String get couldNotOpenPhotos => 'Could not open photos. Try again.';

  @override
  String get camera => 'Camera';

  @override
  String get addCaption => 'Add a caption…';

  @override
  String get chooseGrammaticalForm => 'Choose grammatical form';

  @override
  String get chooseYourGenderedForm => 'Choose your gendered form';

  @override
  String choosePersonsGenderedForm(String name) {
    return 'Choose $name\'s gendered form';
  }

  @override
  String reactWith(String emoji) {
    return 'React with $emoji';
  }

  @override
  String get moreReactions => 'More reactions';

  @override
  String get learningLanguage => 'Learning language';

  @override
  String get learningLanguageHelp =>
      'Pick the language you want to learn in this chat. You can change it anytime.';

  @override
  String get chatMenu => 'Chat menu';

  @override
  String get normalMode => 'Normal';

  @override
  String get practiceMode => 'Practice';

  @override
  String practiceComposerHint(String learningLanguage, String knownLanguage) {
    return 'Type in $learningLanguage or $knownLanguage';
  }

  @override
  String get translationLimitReached => 'Translation limit reached';

  @override
  String get translationUnavailable => 'Translation unavailable';

  @override
  String get translating => 'Translating…';

  @override
  String get checking => 'Checking…';

  @override
  String get couldntTranslateRetry => 'Couldn’t translate · Retry';

  @override
  String get couldntTranslateWordRetry => 'Couldn’t translate. Retry';

  @override
  String get couldntCheckRetry => 'Couldn’t check · Retry';

  @override
  String get correction => 'Correction';

  @override
  String get possibleCorrection => 'Possible correction';

  @override
  String get edited => 'edited';

  @override
  String get sending => 'Sending';

  @override
  String get delivered => 'Delivered';

  @override
  String get read => 'Read';

  @override
  String get failedToSend => 'Not sent · Tap to try again';

  @override
  String get attach => 'Attach';

  @override
  String get message => 'Message';

  @override
  String get sayHi => 'Say hi';

  @override
  String replyingTo(Object name) {
    return 'Replying to $name';
  }

  @override
  String get editingMessage => 'Edit message';

  @override
  String get messageFailed => 'Message failed to send';

  @override
  String get copied => 'Copied';

  @override
  String get messageDeleted => 'Message deleted';

  @override
  String get deleteMessageQuestion => 'Delete message?';

  @override
  String deleteMessageBody(String name) {
    return 'Are you sure you want to delete this message? It will also be deleted for $name.';
  }

  @override
  String get thanksReport => 'Thanks — we\'ll review this.';

  @override
  String get couldNotReport => 'Couldn\'t send the report. Try again.';

  @override
  String get couldNotSaveLearningLanguage =>
      'Couldn\'t save language. Try again.';

  @override
  String get sendInvite => 'Send invite';

  @override
  String get pickLanguage => 'Pick a language';

  @override
  String get pickLanguageHelp =>
      'We\'ll translate all messages into this language. Switch it whenever you like.';

  @override
  String get continueAction => 'Continue';

  @override
  String get onboardingWelcomeTitle =>
      'Turn chats with friends into language practice';

  @override
  String get onboardingLearnTitle => 'Build natural sentences';

  @override
  String get onboardingLearningStatus =>
      'Chat with friends. Blab corrects and translates.';

  @override
  String get onboardingLearningConversationSemantics =>
      'German practice conversation with a word-order correction and translation from English';

  @override
  String get signupMethodTitle => 'Sign up to\nstart learning';

  @override
  String get loginMethodTitle => 'Log in to Blab';

  @override
  String get continueWithEmail => 'Continue with email';

  @override
  String get signUpWithEmail => 'Sign up with email';

  @override
  String get createAccount => 'Create account';

  @override
  String get dontHaveAccountSignUp => 'Don’t have an account? Sign up';

  @override
  String get onboardingLegal =>
      'By continuing, you agree to Blab\'s Terms of Service and Privacy Policy.';

  @override
  String get onboardingLegalPrefix => 'By continuing, you agree to Blab\'s ';

  @override
  String get onboardingLegalTerms => 'Terms of Service';

  @override
  String get onboardingLegalAnd => ' and ';

  @override
  String get onboardingLegalPrivacy => 'Privacy Policy.';

  @override
  String get confirmNameTitle => 'What’s your name?';

  @override
  String get yourNameHint => 'Your name';

  @override
  String get nextAction => 'Next';

  @override
  String get onboardingLearningLanguageTitle => 'Language you want to learn';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Choose the language you want to practise in your chats. You can change it later.';

  @override
  String get languageYouUnderstandTitle => 'Language you understand';

  @override
  String get languageYouUnderstandSubtitle =>
      'Blab will translate messages into this language. You can change it later';

  @override
  String get startChatting => 'Start chatting';

  @override
  String get resetLinkExpiredTitle => 'Reset link expired';

  @override
  String get resetLinkExpiredBody =>
      'This reset link is no longer valid. Request a new link to choose a password.';

  @override
  String get requestNewLink => 'Request a new link';

  @override
  String get didntReceiveIt => 'Didn’t receive it?';

  @override
  String get sendAgain => 'Send again';

  @override
  String get emailSent => 'Email sent';

  @override
  String sendAgainIn(int seconds) {
    return 'Send again in ${seconds}s';
  }

  @override
  String get sendLinkHelp => 'Send the link to start chatting.';

  @override
  String get onePersonInvite => 'Only one friend can use this link';

  @override
  String get validFor48Hours => 'Valid for 48 hours.';

  @override
  String get creatingLink => 'Creating link…';

  @override
  String get shareInvite => 'Share invite';

  @override
  String get change => 'Change';

  @override
  String get couldNotCreateInvite => 'Couldn\'t create invite. Try again.';

  @override
  String get shareInviteLink => 'Share invite link';

  @override
  String get more => 'More';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get copyLink => 'Copy link';

  @override
  String get pasteInChat => 'Now paste it in a chat';

  @override
  String groupPracticingLanguage(Object language) {
    return 'Practicing $language';
  }

  @override
  String practicingLanguage(Object language) {
    return 'You\'re practicing $language.';
  }

  @override
  String get shareYourInvite => 'Share your invite link.';

  @override
  String validUntil(Object date) {
    return 'Valid until $date.';
  }

  @override
  String get inviteAlreadyClaimed => 'This invite has already been claimed';

  @override
  String askForFreshLink(Object name) {
    return 'Ask $name for a fresh link';
  }

  @override
  String get goToChats => 'Go to chats';

  @override
  String get inviteNotFound => 'We couldn\'t find that invite.';

  @override
  String get checkInviteLink =>
      'Check the link is correct, or ask for a new one.';

  @override
  String get sayHello => 'Say hello';

  @override
  String sayWord(Object word) {
    return 'Say $word';
  }

  @override
  String get aFriend => 'A friend';

  @override
  String get you => 'You';

  @override
  String get partner => 'Partner';

  @override
  String get yourself => 'yourself';

  @override
  String get couldNotEditMessage => 'Couldn\'t edit message. Try again.';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get now => 'Now';

  @override
  String get newLabel => 'New';

  @override
  String get inviteCardTitle => 'Let’s chat on Blab';

  @override
  String get inviteLinkUnavailable => 'Invite link unavailable';

  @override
  String get openingShareSheet => 'Opening sharing…';

  @override
  String get couldNotOpenSharing => 'Couldn\'t open sharing. Try again.';

  @override
  String get openingInvite => 'Opening invite';

  @override
  String get couldNotOpenInvite => 'Couldn\'t open the invite.';

  @override
  String get tryAgainToContinue => 'Try again to continue.';

  @override
  String get askFriendForNewLink => 'Ask your friend for a new link.';

  @override
  String inviteShareMessage(String link) {
    return 'Let\'s chat on Blab: $link';
  }

  @override
  String get inviteShareBlurb => 'Let\'s chat on Blab.';

  @override
  String get inviteEmailSubject => 'Chat with me on Blab';

  @override
  String get inviteSelfClaim => 'You can\'t use your own invite.';

  @override
  String get inviteInvalidLanguage =>
      'Choose a supported language and try again.';

  @override
  String get invitedYouToChat => 'invited you to chat';

  @override
  String joinPerson(Object name) {
    return 'Join $name';
  }

  @override
  String get inviteExpired => 'This invite expired';

  @override
  String get alreadyConnected =>
      'You\'re already connected. Open the chat to start.';

  @override
  String get openChat => 'Open chat';

  @override
  String get yourInviteExpired => 'Your invite expired.';

  @override
  String get inviteExpiredHelp =>
      'Nobody joined in 48 hours. Send a fresh link to a friend.';

  @override
  String get sendNewInvite => 'Send new invite';

  @override
  String youLearnLanguage(Object language) {
    return 'You learn $language';
  }

  @override
  String personLearnsLanguage(Object language, Object name) {
    return '$name learns $language';
  }

  @override
  String youAreLearningLanguageWithPerson(Object language, Object name) {
    return 'You\'re learning $language with $name';
  }

  @override
  String get sendAnyMessage => 'Send any message to start.';

  @override
  String get languages => 'Languages';

  @override
  String speaksNatively(Object language) {
    return 'Speaks $language natively';
  }

  @override
  String learningWithYou(Object language) {
    return 'Learning $language with you';
  }

  @override
  String get chat => 'Chat';

  @override
  String get startedJustNow => 'Started chatting just now';

  @override
  String startedMinutesAgo(Object count) {
    return 'Started chatting ${count}m ago';
  }

  @override
  String startedHoursAgo(Object count) {
    return 'Started chatting ${count}h ago';
  }

  @override
  String startedDaysAgo(Object count) {
    return 'Started chatting ${count}d ago';
  }

  @override
  String startedMonthsAgo(Object count) {
    return 'Started chatting ${count}mo ago';
  }

  @override
  String get safety => 'Safety';

  @override
  String reportPerson(Object name) {
    return 'Report $name';
  }

  @override
  String blockPerson(Object name) {
    return 'Block $name';
  }

  @override
  String unblockPerson(Object name) {
    return 'Unblock $name';
  }

  @override
  String personBlocked(Object name) {
    return '$name blocked';
  }

  @override
  String personUnblocked(Object name) {
    return '$name unblocked';
  }

  @override
  String get couldNotBlock => 'Couldn\'t block. Try again.';

  @override
  String get couldNotUnblock => 'Couldn\'t unblock. Try again.';

  @override
  String get reportSpam => 'Spam or scam';

  @override
  String get reportHarassment => 'Harassment or bullying';

  @override
  String get reportHate => 'Hate speech';

  @override
  String get reportSexual => 'Sexual or inappropriate content';

  @override
  String get reportChildSafety => 'Child safety';

  @override
  String get reportOther => 'Something else';

  @override
  String get inviteClaimExpired => 'This invite has expired.';

  @override
  String get inviteClaimUsed => 'This invite has already been used.';

  @override
  String get inviteClaimInvalid => 'This invite is invalid.';

  @override
  String get inviteClaimFailed => 'Couldn\'t accept the invite. Try again.';

  @override
  String get appleSignInSoon => 'Apple sign-in coming soon';

  @override
  String get invalidCredentials => 'Email or password is incorrect';

  @override
  String get accountAlreadyExists =>
      'An account with this email already exists';

  @override
  String get confirmEmailInbox => 'Check your inbox to confirm your email';

  @override
  String get somethingWentWrong => 'Something went wrong. Try again.';

  @override
  String get currentPasswordIncorrect => 'Current password is incorrect';

  @override
  String get signInAgain =>
      'Please sign in again before changing your password';

  @override
  String get tooManyAttempts => 'Too many attempts. Try again later.';

  @override
  String get couldNotUpdatePassword =>
      'Could not update your password. Try again.';

  @override
  String get emailChanged => 'Email changed';

  @override
  String get someoneJoined => 'Someone joined.';

  @override
  String personJoined(Object name) {
    return '$name joined.';
  }

  @override
  String get notifications => 'Notifications';

  @override
  String get showMessagePreviews => 'Show message previews';

  @override
  String get showMessagePreviewsHelp =>
      'Show the sender and original message in notifications.';

  @override
  String get androidNotificationSettings => 'Android notification settings';

  @override
  String get notificationsEnabled => 'Notifications are enabled';

  @override
  String get notificationsDisabled => 'Notifications are turned off';

  @override
  String get notificationsNotRequested => 'Open a chat to enable notifications';

  @override
  String get notificationsUnavailable =>
      'Notifications aren\'t available in this build';

  @override
  String get couldNotSaveNotifications =>
      'Couldn\'t save notification setting.';

  @override
  String get enableNotificationsReminder =>
      'Enable notifications to hear from your partner';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get photos => 'Photos';

  @override
  String get photoAccessNeeded => 'Photo access needed';

  @override
  String get photoAccessNeededBody =>
      'Allow access to your photos to share one in chat.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get noPhotosFound => 'No photos yet';

  @override
  String get photoMessagePreview => 'Photo';

  @override
  String get searchEmoji => 'Search emoji';

  @override
  String reactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reactions',
      one: '$count reaction',
    );
    return '$_temp0';
  }

  @override
  String get tapToRemove => 'Tap to remove';

  @override
  String usingFeminineForms(String person) {
    return 'Using feminine forms for $person';
  }

  @override
  String usingMasculineForms(String person) {
    return 'Using masculine forms for $person';
  }

  @override
  String get usingFeminineFormsForYou => 'Using feminine forms for you';

  @override
  String get usingMasculineFormsForYou => 'Using masculine forms for you';

  @override
  String get readingScript => 'Reading script';

  @override
  String get hindiScript => 'Hindi script';

  @override
  String get tamilScript => 'Tamil script';

  @override
  String get nativeScripts => 'Native scripts';

  @override
  String get englishLetters => 'English letters';

  @override
  String learningTimelineMarker(String languageCode) {
    String _temp0 = intl.Intl.selectLogic(languageCode, {
      'nl': 'Now learning Dutch',
      'en': 'Now learning English',
      'fr': 'Now learning French',
      'de': 'Now learning German',
      'hi': 'Now learning Hindi',
      'it': 'Now learning Italian',
      'pt': 'Now learning Portuguese',
      'es': 'Now learning Spanish',
      'ta': 'Now learning Tamil',
      'tr': 'Now learning Turkish',
      'uk': 'Now learning Ukrainian',
      'da': 'Now learning Danish',
      'fi': 'Now learning Finnish',
      'ko': 'Now learning Korean',
      'mr': 'Now learning Marathi',
      'pl': 'Now learning Polish',
      'other': 'Now learning English',
    });
    return '$_temp0';
  }

  @override
  String get reportSpamQuestion => 'Report spam?';

  @override
  String reportPersonSpamQuestion(String name) {
    return 'Report $name for spam?';
  }

  @override
  String reportPersonSpamBody(String name) {
    return 'Blab will be notified that $name may be sending spam. Messages from this chat won\'t be included.';
  }

  @override
  String get submitSpamReport => 'Report spam';

  @override
  String get reportAndBlock => 'Report and block';

  @override
  String get reportSubmitted => 'Report submitted';

  @override
  String get couldNotReportOrBlock => 'Couldn\'t report or block. Try again.';

  @override
  String get reportSucceededBlockFailed => 'Report submitted. Couldn\'t block.';

  @override
  String blockSucceededReportFailed(String name) {
    return '$name blocked. Couldn\'t submit report.';
  }

  @override
  String blockPersonQuestion(String name) {
    return 'Block $name?';
  }

  @override
  String get blockPersonConfirmation =>
      'Neither of you will be able to send messages in this chat.';

  @override
  String get block => 'Block';

  @override
  String get unblock => 'Unblock';

  @override
  String youBlockedPerson(String name) {
    return 'You blocked $name';
  }

  @override
  String get showEmoji => 'Show emoji';

  @override
  String get showKeyboard => 'Show keyboard';

  @override
  String get jumpToLatest => 'Jump to latest messages';

  @override
  String get testInviteOnly => 'This invite is for Blab Test';

  @override
  String get openTestApp =>
      'Open it in Blab Test. Ask the organiser for access to the test app.';

  @override
  String get publicInviteOnly => 'This invite is for Blab';

  @override
  String get openPublicApp =>
      'Open it in the public Blab app. Test accounts and chats are separate.';

  @override
  String get testAccessRequired => 'Testing access required';

  @override
  String get testAccessRequiredBody =>
      'Ask the organiser to approve this Blab Test account.';

  @override
  String get testSessionEnded => 'This testing session has ended';

  @override
  String get testSessionEndedBody =>
      'Your test account and chats have not been deleted. The public Blab app is separate.';

  @override
  String get testAccessChecking => 'Connecting…';

  @override
  String get testAccessFailed => 'Couldn’t check test access';

  @override
  String get testAccessFailedBody => 'Connect to the internet and try again.';

  @override
  String get reusableInviteHelp =>
      'Share this link with as many people as you like. Regenerating it disables the old link, not your existing chats.';

  @override
  String get regenerateInvite => 'Regenerate link';

  @override
  String get leaveChat => 'Leave chat';

  @override
  String get leftChat => 'Left chat';

  @override
  String get leaveChatQuestion => 'Leave chat?';

  @override
  String get leaveChatConfirmation =>
      'Leaving ends messaging for both of you. Your history stays. Invite again to start a new chat.';

  @override
  String get couldNotLeaveChat => 'Couldn’t leave chat. Try again.';

  @override
  String get deleteChat => 'Delete chat';

  @override
  String get deleteChatQuestion => 'Delete chat?';

  @override
  String get deleteChatConfirmation =>
      'This removes the chat and its history for you only. A new message from the other person will bring the chat back.';

  @override
  String get couldNotDeleteChat => 'Couldn’t delete chat. Try again.';

  @override
  String get deleteLeftChatConfirmation =>
      'This removes the chat and its history for you only. The other person keeps their copy.';

  @override
  String get updateAvailable => 'Update available';

  @override
  String get updateAvailableHint => 'Open the app download page';

  @override
  String get updateOpenFailed => 'Couldn’t open the update. Please try again.';

  @override
  String get updateAction => 'Update';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get newGroup => 'New group';

  @override
  String get groupName => 'Group name';

  @override
  String get inviteFriendsAfterCreating =>
      'Invite friends after creating the group.';

  @override
  String get createGroup => 'Create group';

  @override
  String get inviteFriends => 'Invite friends';

  @override
  String get groupInvitation => 'Group invitation';

  @override
  String anyoneCanJoinGroup(String name) {
    return 'Anyone with this link can join $name.';
  }

  @override
  String get newLink => 'New link';

  @override
  String get joinGroup => 'Join group';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get groupHistoryAfterJoin =>
      'You’ll see messages sent after you join.';

  @override
  String get invalidGroupName => 'Enter a group name.';

  @override
  String get couldNotCreateGroup => 'Couldn’t create the group. Try again.';

  @override
  String get couldNotOpenGroupInvite => 'Couldn’t open this invitation.';

  @override
  String get groupInvitationUnavailable =>
      'This group invitation is no longer available.';

  @override
  String get groupFull => 'This group is full.';

  @override
  String get couldNotJoinGroup => 'Couldn’t join the group. Try again.';

  @override
  String get noGroupMessages => 'No messages yet';

  @override
  String get inviteFriendsToStart => 'Invite friends and start chatting.';

  @override
  String get joinAction => 'Join';

  @override
  String get rejectAction => 'Reject';

  @override
  String joinToChatInGroup(String name) {
    return 'Join to chat in $name.';
  }

  @override
  String get couldNotRejectGroupInvite =>
      'Couldn’t reject the invitation. Try again.';

  @override
  String get groupInfo => 'Group info';

  @override
  String get groupMembersTitle => 'Members';

  @override
  String get seeAll => 'See all';

  @override
  String get editGroupName => 'Edit name';

  @override
  String get groupOwner => 'Owner';

  @override
  String get makeGroupOwner => 'Make owner';

  @override
  String get couldNotUpdateGroup => 'Couldn’t update the group. Try again.';

  @override
  String groupMemberYou(String name) {
    return '$name (you)';
  }

  @override
  String get groupSharedMedia => 'Shared media';

  @override
  String get groupNoPhotos => 'No photos yet';

  @override
  String acceptToReply(String name) {
    return 'Accept to reply to $name';
  }

  @override
  String get acceptRequest => 'Accept';

  @override
  String get waitingForAcceptance => 'Waiting for acceptance';

  @override
  String get messageMember => 'Message';

  @override
  String get unblockAndMessage => 'Unblock and message';

  @override
  String get viewRequestMessage => 'View message';

  @override
  String get viewRequestMessageHelp =>
      'View the message before deciding to accept.';

  @override
  String get leaveGroup => 'Leave group';

  @override
  String get groupOwnerLeaveTitle => 'Choose a new owner first';

  @override
  String get groupOwnerLeaveBody =>
      'Before you leave, go to Members and make someone else the group owner.';

  @override
  String get gotIt => 'Got it';

  @override
  String get groupNotificationsOn => 'On';

  @override
  String get groupNotificationsOff => 'Off';

  @override
  String get leaveGroupQuestion => 'Leave group?';

  @override
  String get leaveGroupBody =>
      'The group will disappear from your chats. You can join again with an invitation.';

  @override
  String get closeGroup => 'Close group';

  @override
  String get closeGroupQuestion => 'Close group?';

  @override
  String get closeGroupBody =>
      'You’re the last member. Leaving will close this group and disable its invite link.';

  @override
  String get removeGroupMember => 'Remove from group';

  @override
  String get removeGroupMemberQuestion => 'Remove member?';

  @override
  String removeGroupMemberBody(String name) {
    return '$name will lose access to this group and will need a new invitation to rejoin.';
  }

  @override
  String get deleteGroup => 'Delete group';

  @override
  String groupMemberJoined(String name) {
    return '$name joined the group.';
  }

  @override
  String get deleteGroupQuestion => 'Delete group?';

  @override
  String get deleteGroupConfirmation =>
      'This removes the group chat and its history for you only. A new message will bring the group back.';

  @override
  String get groupInviteLinkTitle => 'Invite link';

  @override
  String get groupShareLink => 'Share invite link';

  @override
  String get groupReplaceLinkTitle => 'Replace invite link?';

  @override
  String get groupReplaceLinkBody =>
      'The old shared link will stop working. Invitations already sent in Blab stay valid.';

  @override
  String get groupSearchFriends => 'Search friends';

  @override
  String get groupFriendsOnBlab => 'Friends on Blab';

  @override
  String get groupNoFriends =>
      'No other Blab friends to invite. You can still share an invite link.';

  @override
  String get groupNoMatchingFriends => 'No friends match your search.';

  @override
  String get groupFriendInvited => 'Invited';

  @override
  String get groupInvitationsSent => 'Invitations sent.';

  @override
  String get groupInvitationsFailed =>
      'Couldn’t send the invitations. Try again.';

  @override
  String groupSendInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send invites ($count)',
      one: 'Send invite ($count)',
    );
    return '$_temp0';
  }

  @override
  String get inviteShareLink => 'Share link';

  @override
  String get inviteViaLink => 'Invite via link';

  @override
  String get inviteOutsideBlab => 'For people outside Blab';

  @override
  String get inviteResetTitle => 'Reset invite link?';

  @override
  String get inviteResetAction => 'Reset link';

  @override
  String get personalInviteResetBody =>
      'The current link will stop working. Existing chats won’t change.';

  @override
  String get groupInviteOutsideTitle => 'Invite outside Blab';

  @override
  String get groupShareLinkSubtitle => 'Share a link';

  @override
  String get groupClearSearch => 'Clear search';

  @override
  String get mentionSomeone => 'Mention someone';

  @override
  String get noMentionMatches => 'No matching participants';

  @override
  String get linkOpenBrowser => 'Open in browser';

  @override
  String get linkCopy => 'Copy link';

  @override
  String get linkActionFailed => 'Couldn’t open or copy this link.';

  @override
  String get deletedAccount => 'Deleted account';

  @override
  String get accountDeleted => 'Account deleted';

  @override
  String get deletedAccountNotice =>
      'This account has been deleted. You can no longer send messages.';

  @override
  String get translateMessage => 'Translate';

  @override
  String get showMessageTranslation => 'Show translation';

  @override
  String get hideMessageTranslation => 'Hide translation';

  @override
  String get profilePhotoEditPhoto => 'Edit photo';

  @override
  String get profilePhotoCropPhoto => 'Crop photo';

  @override
  String get profilePhotoCamera => 'Camera';

  @override
  String get profilePhotoPhoto => 'Photo';

  @override
  String get profilePhotoRemovePhoto => 'Remove photo';

  @override
  String get profilePhotoConfirmCrop => 'Confirm crop';

  @override
  String get profilePhotoPhotoError =>
      'Could not open this photo. Try another image.';

  @override
  String get addressCopy => 'Copy address';

  @override
  String get addressOpenMaps => 'Open in Google Maps';

  @override
  String get addressCopied => 'Address copied';

  @override
  String get addressActionFailed => 'Couldn’t open or copy this address.';

  @override
  String get translationReportTitle => 'Report translation';

  @override
  String get translationReportQuestion => 'What went wrong?';

  @override
  String get translationReportIncorrect => 'Incorrect translation';

  @override
  String get translationReportPartial => 'Part wasn’t translated';

  @override
  String get translationReportWrongLanguage => 'Wrong language';

  @override
  String get translationReportFailing => 'Translation keeps failing';

  @override
  String get translationReportChange => 'Change';

  @override
  String get translationReportNote => 'Add a note (optional)';

  @override
  String get translationReportDisclosure =>
      'This message, its translation and technical details will be shared with the Blab team.';

  @override
  String get translationReportSend => 'Send report';

  @override
  String get translationReportSending => 'Sending...';

  @override
  String get translationReportError => 'Couldn’t send report. Try again.';

  @override
  String get translationReportSent => 'Report sent';

  @override
  String get translationReportClose => 'Close';

  @override
  String get deepDive => 'Deep Dive';

  @override
  String get wordDetails => 'Word details';

  @override
  String get moreWordDetails => 'More details';

  @override
  String get whyThisMistake => 'WHY THIS MISTAKE?';

  @override
  String get whyThisForm => 'WHY THIS FORM?';

  @override
  String get wordExamples => 'EXAMPLES';

  @override
  String get learningDetailsUnavailable => 'Learning details unavailable';

  @override
  String get audioUnavailable => 'Audio unavailable';

  @override
  String get wordMeaningLoading => 'Loading…';

  @override
  String get couldntLoadDetailsRetry => 'Couldn’t load details · Retry';

  @override
  String get practiceAiConsentTitle => 'Allow AI for Practice Mode?';

  @override
  String get practiceAiConsentBody =>
      'If you allow it, Blab sends eligible messages you write in Practice to Vercel and OpenAI for translation and corrections. By allowing, you agree not to include anyone’s sensitive personal information, like health details, financial account details, or government IDs. You can turn AI off anytime in Settings.';

  @override
  String get practiceAiConsentDetails => 'Learn how Blab handles your data';

  @override
  String get practiceAiConsentAllowAndStart => 'Allow AI and start Practice';

  @override
  String get practiceAiConsentAllow => 'Allow AI for Practice';

  @override
  String get practiceAiConsentSetting => 'AI for Practice Mode';

  @override
  String get practiceAiConsentSettingHelp =>
      'Allows translation and corrections of messages you write for Practice Mode.';

  @override
  String get practiceAiDetailsTitle => 'How Practice Mode uses AI';

  @override
  String get practiceAiDetailsDataTitle => 'What’s shared';

  @override
  String get practiceAiDetailsDataBody =>
      'Practice AI sends eligible messages you write, plus the language settings needed for translation, to Vercel AI Gateway and OpenAI. Reports go to Blab’s moderation team, not to the translator.';

  @override
  String get practiceAiDetailsChoiceTitle => 'Your choice';

  @override
  String get practiceAiDetailsChoiceBody =>
      'You can keep chatting in Normal without granting this permission. Turn it off anytime in Settings → Privacy.';

  @override
  String get practiceAiConsentLoadError => 'Couldn’t load your AI preference.';

  @override
  String get notNow => 'Not now';

  @override
  String get signupUnavailable =>
      'We couldn’t complete signup. Please try again in a moment.';

  @override
  String get allChatAiAgreementTitle => 'AI agreement';

  @override
  String get withdrawAiAgreement => 'Withdraw AI agreement';

  @override
  String get withdrawAiAgreementCaption =>
      'Takes you to Delete account. Deleting your account stops future AI sharing.';

  @override
  String get onboardingAiConsentLabel =>
      'Allow Blab to share your messages with OpenAI for translation or correction.';

  @override
  String get onboardingAiConsentLearnMore => 'Learn more about';

  @override
  String get onboardingAiConsentDataLink => 'how Blab handles your data';

  @override
  String get onboardingAiConsentRequired =>
      'Please agree to AI translation and corrections to continue.';

  @override
  String get freshAccountRequiresSignUp =>
      'No Blab account exists for that sign-in. Create an account with Sign up and accept the AI agreement.';
}
