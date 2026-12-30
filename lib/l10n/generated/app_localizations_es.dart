// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get enterSignupCode => 'Introduce el código de verificación';

  @override
  String get signupCodeSentTo => 'Enviamos un código de 6 dígitos a';

  @override
  String get resendSignupCode => 'Reenviar código';

  @override
  String get codeVerifying => 'Verificando…';

  @override
  String get codeInvalid =>
      'El código no es válido o ha caducado. Solicita otro.';

  @override
  String get appName => 'Blab';

  @override
  String get wordHelpPending => 'La ayuda de palabras aún no está disponible.';

  @override
  String get unsupportedLanguageHint => 'Blab todavía no habla este idioma.';

  @override
  String get back => 'Atrás';

  @override
  String get apply => 'Aplicar';

  @override
  String get undo => 'Deshacer';

  @override
  String get retry => 'Reintentar';

  @override
  String get viewOriginal => 'Ver original';

  @override
  String get original => 'Original';

  @override
  String get listen => 'Escuchar';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get send => 'Enviar';

  @override
  String get done => 'Listo';

  @override
  String get delete => 'Eliminar';

  @override
  String get copy => 'Copiar';

  @override
  String get edit => 'Editar';

  @override
  String get reportMessage => 'Denunciar mensaje';

  @override
  String get report => 'Denunciar';

  @override
  String get reply => 'Responder';

  @override
  String get chats => 'Chats';

  @override
  String get profile => 'Perfil';

  @override
  String get account => 'Cuenta';

  @override
  String get settings => 'Ajustes';

  @override
  String get translationPreferences => 'Preferencias de traducción';

  @override
  String get yourGrammaticalForm => 'Tu forma gramatical';

  @override
  String partnerGrammaticalForm(String name) {
    return 'Forma gramatical de $name';
  }

  @override
  String get conversationTone => 'Tono de conversación';

  @override
  String get grammaticalForm => 'Forma gramatical';

  @override
  String get notSet => 'Sin configurar';

  @override
  String get formFeminine => 'Femenina';

  @override
  String get formMasculine => 'Masculina';

  @override
  String get toneInformal => 'Informal';

  @override
  String get toneRespectful => 'Respetuoso';

  @override
  String get couldNotSavePreference =>
      'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get interfaceLanguage => 'Idioma de la interfaz';

  @override
  String get interfaceLanguageHelp =>
      'Elige el idioma de los menús, botones y otros textos del sistema de la aplicación.';

  @override
  String switchedToLanguage(String language) {
    return 'Idioma cambiado a $language';
  }

  @override
  String get couldNotSaveLanguage =>
      'No se pudo guardar el idioma de la interfaz. Inténtalo de nuevo.';

  @override
  String get knownLanguages => 'Idiomas que entiendes';

  @override
  String get knownLanguagesHelp =>
      'Selecciona todos los idiomas que puedes leer sin traducción. En el modo Normal, los mensajes en estos idiomas se muestran tal como están.';

  @override
  String get translationLanguage => 'Idioma de traducción';

  @override
  String get translationLanguageHelp =>
      'Elige el idioma que mejor entiendas. Blab lo usa para traducciones y explicaciones.';

  @override
  String get addLanguage => 'Añadir idioma';

  @override
  String get setPrimaryLanguage => 'Establecer como idioma principal';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageDutch => 'Neerlandés';

  @override
  String get languageFrench => 'Francés';

  @override
  String get languageUkrainian => 'Ucraniano';

  @override
  String get languageGerman => 'Alemán';

  @override
  String get languageDanish => 'Danés';

  @override
  String get languageFinnish => 'Finés';

  @override
  String get languageKorean => 'Coreano';

  @override
  String get languageMarathi => 'Maratí';

  @override
  String get languagePolish => 'Polaco';

  @override
  String get marathiScript => 'Escritura maratí';

  @override
  String get languageHindi => 'Hindi';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get languagePortuguese => 'Portugués';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageTamil => 'Tamil';

  @override
  String get languageTurkish => 'Turco';

  @override
  String get authTagline => 'Aprende un idioma chateando con un amigo.';

  @override
  String signUpToChat(String name) {
    return 'Regístrate para chatear con $name.';
  }

  @override
  String logInToChat(String name) {
    return 'Inicia sesión para chatear con $name.';
  }

  @override
  String get name => 'Nombre';

  @override
  String get firstNameHint => 'Tu nombre';

  @override
  String get email => 'Correo electrónico';

  @override
  String get emailHint => 'tu@ejemplo.com';

  @override
  String get password => 'Contraseña';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get forgotYourPassword => '¿Olvidaste tu contraseña?';

  @override
  String get joinBlab => 'Unirse a Blab';

  @override
  String get logIn => 'Iniciar sesión';

  @override
  String get signUp => 'Registrarse';

  @override
  String get alreadyHaveAccount => '¿Ya tienes una cuenta? Inicia sesión';

  @override
  String get newToBlab => '¿Eres nuevo en Blab? Regístrate';

  @override
  String get orUseEmail => 'o usa tu correo electrónico';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get byContinuing => 'Al continuar, aceptas nuestros ';

  @override
  String get terms => 'Términos';

  @override
  String get and => ' y la ';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get ageConfirmation => ', y confirmas que tienes al menos 13 años.';

  @override
  String get enterEmail => 'Introduce tu correo electrónico';

  @override
  String get enterValidEmail => 'Introduce una dirección de correo válida';

  @override
  String get emailResetLink => 'Enviarme un enlace';

  @override
  String get checkYourEmail => 'Revisa tu correo';

  @override
  String resetLinkSent(String email) {
    return 'Enviamos un enlace para restablecer la contraseña a $email';
  }

  @override
  String get backToLogin => 'Volver al inicio de sesión';

  @override
  String get setNewPassword => 'Establece una nueva contraseña';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get confirmNewPassword => 'Confirmar nueva contraseña';

  @override
  String get saveNewPassword => 'Guardar nueva contraseña';

  @override
  String get passwordUpdated => 'Contraseña actualizada';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get passwordWeak => 'Débil';

  @override
  String get passwordFair => 'Aceptable';

  @override
  String get passwordStrong => 'Fuerte';

  @override
  String get passwordMinHint => 'Al menos 6 caracteres';

  @override
  String get passwordMinLength => 'Usa al menos 6 caracteres';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get enterDisplayName => 'Introduce tu nombre visible';

  @override
  String get displayNameTooLong =>
      'El nombre visible debe tener 50 caracteres o menos';

  @override
  String get displayNameUnsupported =>
      'El nombre visible contiene caracteres no compatibles';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get displayName => 'Nombre visible';

  @override
  String get yourName => 'Tu nombre';

  @override
  String get profileUpdated => 'Perfil actualizado ✓';

  @override
  String get couldNotUpdateProfile =>
      'No se pudo actualizar tu perfil. Inténtalo de nuevo.';

  @override
  String get couldNotLoadProfile => 'No se pudo cargar tu perfil.';

  @override
  String get changeEmail => 'Cambiar correo';

  @override
  String get currentEmail => 'CORREO ACTUAL';

  @override
  String get newEmail => 'Nuevo correo';

  @override
  String get emailChangeHelp =>
      'Enviaremos un enlace de confirmación. Tu correo anterior seguirá activo hasta que confirmes.';

  @override
  String get checkYourInbox => 'Revisa tu bandeja de entrada';

  @override
  String emailConfirmationSent(String email) {
    return 'Enviamos un enlace de confirmación a\n$email. Tócalo para completar el cambio.';
  }

  @override
  String get enterNewEmail => 'Introduce tu nuevo correo';

  @override
  String get emailAlreadyUsed => 'Ese ya es tu correo';

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String get enterCurrentPassword => 'Introduce tu contraseña actual';

  @override
  String get enterNewPassword => 'Introduce una contraseña nueva';

  @override
  String get confirmPassword => 'Confirma tu nueva contraseña';

  @override
  String get chooseDifferentPassword => 'Elige una contraseña diferente';

  @override
  String get passwordSignInUnavailable =>
      'El inicio de sesión con contraseña no está activado para esta cuenta.';

  @override
  String get privacy => 'Privacidad';

  @override
  String get typingIndicators => 'Indicadores de escritura';

  @override
  String get typingIndicatorsHelp =>
      'Si los desactivas, no verás cuándo escriben los demás y ellos tampoco verán cuándo escribes.';

  @override
  String get readReceipts => 'Confirmaciones de lectura';

  @override
  String get readReceiptsHelp =>
      'Si las desactivas, no verás las confirmaciones de los demás y ellos tampoco verán las tuyas.';

  @override
  String get couldNotSavePrivacy =>
      'No se pudo guardar la configuración de privacidad.';

  @override
  String get privacyPolicyTitle => 'Política de privacidad';

  @override
  String get termsOfUse => 'Términos de uso';

  @override
  String get logOut => 'Cerrar sesión';

  @override
  String get logOutQuestion => '¿Cerrar sesión?';

  @override
  String get logOutHelp =>
      'Necesitarás tu correo y contraseña (o Google) para volver a entrar.';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountPermanent =>
      'Esto es permanente. Se eliminará lo siguiente:';

  @override
  String get allChatsMessages =>
      'Tu acceso a la cuenta (los mensajes y archivos existentes siguen visibles para sus destinatarios)';

  @override
  String get yourProfile => 'Tu perfil';

  @override
  String get yourSettings => 'Tus ajustes y preferencias';

  @override
  String get confirmWithPassword => 'Confirmar con contraseña';

  @override
  String typeEmailToConfirm(String email) {
    return 'Escribe $email para confirmar';
  }

  @override
  String get deleteForever => 'Eliminar para siempre';

  @override
  String get deleteAccountConfirmationTitle =>
      '¿Eliminar tu cuenta para siempre?';

  @override
  String get deleteAccountConfirmationBody =>
      'Esta acción no se puede deshacer.';

  @override
  String get enterPassword => 'Introduce tu contraseña';

  @override
  String get enterPasswordToConfirm => 'Introduce tu contraseña para confirmar';

  @override
  String get emailDoesNotMatch => 'No coincide con tu correo';

  @override
  String get couldNotDeleteAccount =>
      'No se pudo eliminar tu cuenta. Inténtalo de nuevo.';

  @override
  String get newChat => 'Nuevo chat';

  @override
  String get noChatsYet => 'Empieza tu primer chat';

  @override
  String get inviteFriendStart =>
      'Practica un idioma con conversaciones reales.';

  @override
  String get inviteFriend => 'Invitar a un amigo';

  @override
  String get couldNotLoadChats => 'No se pudieron cargar los chats';

  @override
  String get couldNotLoadMessages => 'No se pudieron cargar los mensajes';

  @override
  String get newConnectionSayHi => 'Nueva conexión · saluda';

  @override
  String get typing => 'escribiendo...';

  @override
  String get offline => 'Sin conexión';

  @override
  String get noConnection => 'Sin conexión';

  @override
  String relativeMinutes(int count) {
    return '$count min';
  }

  @override
  String relativeHours(int count) {
    return '$count h';
  }

  @override
  String relativeDays(int count) {
    return '$count d';
  }

  @override
  String get chooseLanguageToPractice => 'Quiero aprender...';

  @override
  String get chooseLanguageToPracticeHelp =>
      'Puedes cambiarlo más tarde en Ajustes.';

  @override
  String get startPracticing => 'Empezar a practicar';

  @override
  String newMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes nuevos',
      one: '1 mensaje nuevo',
    );
    return '$_temp0';
  }

  @override
  String nowLearning(String language) {
    return 'Ahora aprendes $language';
  }

  @override
  String get practiceModeTipTitle => 'Modo práctica';

  @override
  String get normalModeTipTitle => 'Modo normal';

  @override
  String practiceModeTipBody(String practiceLanguage, String knownLanguage) {
    return 'Los mensajes aparecen en $practiceLanguage. Blab ayuda a corregir errores y traduce desde $knownLanguage. Cambia a Normal para ver el original.';
  }

  @override
  String get normalModeTipBody =>
      'Los mensajes en idiomas que conoces se mantienen como están. Los demás se traducen. Mantén pulsado para ver el original.';

  @override
  String get editKnownLanguages => 'Editar idiomas conocidos';

  @override
  String get noMessagesYet => 'Todavía no hay mensajes…';

  @override
  String get sendMessageToStart => 'Envía un mensaje para empezar.';

  @override
  String get couldNotOpenPhotos =>
      'No se pudieron abrir las fotos. Inténtalo de nuevo.';

  @override
  String get camera => 'Cámara';

  @override
  String get addCaption => 'Añade un pie de foto…';

  @override
  String get chooseGrammaticalForm => 'Elegir forma gramatical';

  @override
  String get chooseYourGenderedForm => 'Elige tu forma de género';

  @override
  String choosePersonsGenderedForm(String name) {
    return 'Elige la forma de género de $name';
  }

  @override
  String reactWith(String emoji) {
    return 'Reaccionar con $emoji';
  }

  @override
  String get moreReactions => 'Más reacciones';

  @override
  String get learningLanguage => 'Idioma de aprendizaje';

  @override
  String get learningLanguageHelp =>
      'Elige el idioma que quieres aprender en este chat. Puedes cambiarlo cuando quieras.';

  @override
  String get chatMenu => 'Menú del chat';

  @override
  String get normalMode => 'Normal';

  @override
  String get practiceMode => 'Práctica';

  @override
  String practiceComposerHint(String learningLanguage, String knownLanguage) {
    return 'Escribe en $learningLanguage o $knownLanguage';
  }

  @override
  String get translationLimitReached => 'Límite de traducción alcanzado';

  @override
  String get translationUnavailable => 'Traducción no disponible';

  @override
  String get translating => 'Traduciendo…';

  @override
  String get checking => 'Revisando…';

  @override
  String get couldntTranslateRetry => 'No se pudo traducir · Reintentar';

  @override
  String get couldntTranslateWordRetry => 'No se pudo traducir. Reintentar';

  @override
  String get couldntCheckRetry => 'No se pudo revisar · Reintentar';

  @override
  String get correction => 'Corrección';

  @override
  String get possibleCorrection => 'Posible corrección';

  @override
  String get edited => 'editado';

  @override
  String get sending => 'Enviando';

  @override
  String get delivered => 'Entregado';

  @override
  String get read => 'Leído';

  @override
  String get failedToSend => 'No enviado · Toca para reintentar';

  @override
  String get attach => 'Adjuntar';

  @override
  String get message => 'Mensaje';

  @override
  String get sayHi => 'Saluda';

  @override
  String replyingTo(Object name) {
    return 'Respondiendo a $name';
  }

  @override
  String get editingMessage => 'Editar mensaje';

  @override
  String get messageFailed => 'No se pudo enviar el mensaje';

  @override
  String get copied => 'Copiado';

  @override
  String get messageDeleted => 'Mensaje eliminado';

  @override
  String get deleteMessageQuestion => '¿Eliminar mensaje?';

  @override
  String deleteMessageBody(String name) {
    return '¿Seguro que quieres eliminar este mensaje? También se eliminará para $name.';
  }

  @override
  String get thanksReport => 'Gracias — lo revisaremos.';

  @override
  String get couldNotReport =>
      'No se pudo enviar la denuncia. Inténtalo de nuevo.';

  @override
  String get couldNotSaveLearningLanguage =>
      'No se pudo guardar el idioma. Inténtalo de nuevo.';

  @override
  String get sendInvite => 'Enviar invitación';

  @override
  String get pickLanguage => 'Elige un idioma';

  @override
  String get pickLanguageHelp =>
      'Traduciremos todos los mensajes a este idioma. Puedes cambiarlo cuando quieras.';

  @override
  String get continueAction => 'Continuar';

  @override
  String get onboardingWelcomeTitle =>
      'Convierte los chats con amigos en práctica de idiomas';

  @override
  String get onboardingLearnTitle =>
      'Aprende palabras en contexto. Construye frases naturales';

  @override
  String get onboardingLearningStatus => 'Estás aprendiendo inglés';

  @override
  String get onboardingLearningConversationSemantics =>
      'Conversación de práctica en inglés con corrección y traducción';

  @override
  String get signupMethodTitle => 'Regístrate y\nempieza a aprender';

  @override
  String get loginMethodTitle => 'Inicia sesión en Blab';

  @override
  String get continueWithEmail => 'Continuar con correo electrónico';

  @override
  String get signUpWithEmail => 'Registrarte con correo electrónico';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get dontHaveAccountSignUp => '¿No tienes cuenta? Regístrate';

  @override
  String get onboardingLegal =>
      'Al continuar, aceptas los Términos del servicio y la Política de privacidad de Blab.';

  @override
  String get onboardingLegalPrefix => 'Al continuar, aceptas los ';

  @override
  String get onboardingLegalTerms => 'Términos del servicio';

  @override
  String get onboardingLegalAnd => ' y la ';

  @override
  String get onboardingLegalPrivacy => 'Política de privacidad de Blab.';

  @override
  String get confirmNameTitle => '¿Cómo te llamas?';

  @override
  String get yourNameHint => 'Tu nombre';

  @override
  String get nextAction => 'Siguiente';

  @override
  String get onboardingLearningLanguageTitle => 'Idioma que quieres aprender';

  @override
  String get onboardingLearningLanguageSubtitle =>
      'Elige el idioma que quieres practicar en tus chats. Puedes cambiarlo más adelante.';

  @override
  String get languageYouUnderstandTitle => 'Idioma que entiendes';

  @override
  String get languageYouUnderstandSubtitle =>
      'Blab traducirá los mensajes a este idioma. Puedes cambiarlo más adelante';

  @override
  String get startChatting => 'Empezar a chatear';

  @override
  String get resetLinkExpiredTitle => 'El enlace ha caducado';

  @override
  String get resetLinkExpiredBody =>
      'Este enlace ya no es válido. Solicita uno nuevo para elegir una contraseña.';

  @override
  String get requestNewLink => 'Solicitar otro enlace';

  @override
  String get didntReceiveIt => '¿No lo recibiste?';

  @override
  String get sendAgain => 'Enviar de nuevo';

  @override
  String get emailSent => 'Email enviado';

  @override
  String sendAgainIn(int seconds) {
    return 'Enviar de nuevo en ${seconds}s';
  }

  @override
  String get sendLinkHelp => 'Envía el enlace para empezar a chatear.';

  @override
  String get onePersonInvite => 'Solo una persona puede usar este enlace.';

  @override
  String get validFor48Hours => 'Válido durante 48 horas.';

  @override
  String get creatingLink => 'Creando enlace…';

  @override
  String get shareInvite => 'Compartir invitación';

  @override
  String get change => 'Cambiar';

  @override
  String get couldNotCreateInvite =>
      'No se pudo crear la invitación. Inténtalo de nuevo.';

  @override
  String get shareInviteLink => 'Compartir enlace de invitación';

  @override
  String get more => 'Más';

  @override
  String get linkCopied => 'Enlace copiado';

  @override
  String get copyLink => 'Copiar enlace';

  @override
  String get pasteInChat => 'Ahora pégalo en un chat';

  @override
  String groupPracticingLanguage(Object language) {
    return 'Practicando $language';
  }

  @override
  String practicingLanguage(Object language) {
    return 'Estás practicando $language.';
  }

  @override
  String get shareYourInvite => 'Comparte tu enlace de invitación.';

  @override
  String validUntil(Object date) {
    return 'Válido hasta $date.';
  }

  @override
  String get inviteAlreadyClaimed => 'Esta invitación ya fue aceptada';

  @override
  String askForFreshLink(Object name) {
    return 'Pide a $name un enlace nuevo';
  }

  @override
  String get goToChats => 'Ir a los chats';

  @override
  String get inviteNotFound => 'No encontramos esa invitación.';

  @override
  String get checkInviteLink => 'Comprueba el enlace o pide uno nuevo.';

  @override
  String get sayHello => 'Di hola';

  @override
  String sayWord(Object word) {
    return 'Di $word';
  }

  @override
  String get aFriend => 'Un amigo';

  @override
  String get you => 'Tú';

  @override
  String get partner => 'Compañero';

  @override
  String get yourself => 'ti';

  @override
  String get couldNotEditMessage =>
      'No se pudo editar el mensaje. Inténtalo de nuevo.';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get now => 'Ahora';

  @override
  String get newLabel => 'Nuevo';

  @override
  String get inviteCardTitle => 'Hablemos en Blab';

  @override
  String get inviteLinkUnavailable => 'Enlace de invitación no disponible';

  @override
  String get openingShareSheet => 'Abriendo opciones para compartir…';

  @override
  String get couldNotOpenSharing =>
      'No se pudo abrir el menú para compartir. Inténtalo de nuevo.';

  @override
  String get openingInvite => 'Abriendo invitación';

  @override
  String get couldNotOpenInvite => 'No se pudo abrir la invitación.';

  @override
  String get tryAgainToContinue => 'Inténtalo de nuevo para continuar.';

  @override
  String get askFriendForNewLink => 'Pide un enlace nuevo a quien te invitó.';

  @override
  String inviteShareMessage(String link) {
    return 'Hablemos en Blab: $link';
  }

  @override
  String get inviteShareBlurb => 'Hablemos en Blab.';

  @override
  String get inviteEmailSubject => 'Chatea conmigo en Blab';

  @override
  String get inviteSelfClaim => 'No puedes usar tu propia invitación.';

  @override
  String get inviteInvalidLanguage =>
      'Elige un idioma compatible e inténtalo de nuevo.';

  @override
  String get invitedYouToChat => 'te invitó a chatear';

  @override
  String joinPerson(Object name) {
    return 'Unirse a $name';
  }

  @override
  String get inviteExpired => 'Esta invitación caducó';

  @override
  String get alreadyConnected =>
      'Ya estáis conectados. Abre el chat para empezar.';

  @override
  String get openChat => 'Abrir chat';

  @override
  String get yourInviteExpired => 'Tu invitación caducó.';

  @override
  String get inviteExpiredHelp =>
      'Nadie se unió en 48 horas. Envía un enlace nuevo.';

  @override
  String get sendNewInvite => 'Enviar nueva invitación';

  @override
  String youLearnLanguage(Object language) {
    return 'Aprendes $language';
  }

  @override
  String personLearnsLanguage(Object language, Object name) {
    return '$name aprende $language';
  }

  @override
  String youAreLearningLanguageWithPerson(Object language, Object name) {
    return 'Estás aprendiendo $language con $name';
  }

  @override
  String get sendAnyMessage => 'Envía un mensaje para empezar.';

  @override
  String get languages => 'Idiomas';

  @override
  String speaksNatively(Object language) {
    return 'Habla $language de forma nativa';
  }

  @override
  String learningWithYou(Object language) {
    return 'Aprende $language contigo';
  }

  @override
  String get chat => 'Chat';

  @override
  String get startedJustNow => 'Empezasteis a chatear ahora';

  @override
  String startedMinutesAgo(Object count) {
    return 'Empezasteis a chatear hace $count min';
  }

  @override
  String startedHoursAgo(Object count) {
    return 'Empezasteis a chatear hace $count h';
  }

  @override
  String startedDaysAgo(Object count) {
    return 'Empezasteis a chatear hace $count d';
  }

  @override
  String startedMonthsAgo(Object count) {
    return 'Empezasteis a chatear hace $count meses';
  }

  @override
  String get safety => 'Seguridad';

  @override
  String reportPerson(Object name) {
    return 'Denunciar a $name';
  }

  @override
  String blockPerson(Object name) {
    return 'Bloquear a $name';
  }

  @override
  String unblockPerson(Object name) {
    return 'Desbloquear a $name';
  }

  @override
  String personBlocked(Object name) {
    return '$name bloqueado';
  }

  @override
  String personUnblocked(Object name) {
    return '$name desbloqueado';
  }

  @override
  String get couldNotBlock => 'No se pudo bloquear. Inténtalo de nuevo.';

  @override
  String get couldNotUnblock => 'No se pudo desbloquear. Inténtalo de nuevo.';

  @override
  String get reportSpam => 'Spam o estafa';

  @override
  String get reportHarassment => 'Acoso o intimidación';

  @override
  String get reportHate => 'Discurso de odio';

  @override
  String get reportSexual => 'Contenido sexual o inapropiado';

  @override
  String get reportChildSafety => 'Seguridad infantil';

  @override
  String get reportOther => 'Otro motivo';

  @override
  String get inviteClaimExpired => 'Esta invitación ha caducado.';

  @override
  String get inviteClaimUsed => 'Esta invitación ya se ha usado.';

  @override
  String get inviteClaimInvalid => 'Esta invitación no es válida.';

  @override
  String get inviteClaimFailed =>
      'No se pudo aceptar la invitación. Inténtalo de nuevo.';

  @override
  String get appleSignInSoon =>
      'El inicio de sesión con Apple estará disponible pronto';

  @override
  String get invalidCredentials => 'El correo o la contraseña son incorrectos';

  @override
  String get accountAlreadyExists => 'Ya existe una cuenta con este correo';

  @override
  String get confirmEmailInbox =>
      'Revisa tu correo para confirmar la dirección';

  @override
  String get somethingWentWrong => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get currentPasswordIncorrect => 'La contraseña actual es incorrecta';

  @override
  String get signInAgain =>
      'Vuelve a iniciar sesión antes de cambiar la contraseña';

  @override
  String get tooManyAttempts => 'Demasiados intentos. Inténtalo más tarde.';

  @override
  String get couldNotUpdatePassword =>
      'No se pudo actualizar la contraseña. Inténtalo de nuevo.';

  @override
  String get emailChanged => 'Correo cambiado';

  @override
  String get someoneJoined => 'Alguien se unió.';

  @override
  String personJoined(Object name) {
    return '$name se unió.';
  }

  @override
  String get notifications => 'Notificaciones';

  @override
  String get showMessagePreviews => 'Mostrar vista previa';

  @override
  String get showMessagePreviewsHelp =>
      'Muestra el remitente y el mensaje original en las notificaciones.';

  @override
  String get androidNotificationSettings =>
      'Ajustes de notificaciones de Android';

  @override
  String get notificationsEnabled => 'Las notificaciones están activadas';

  @override
  String get notificationsDisabled => 'Las notificaciones están desactivadas';

  @override
  String get notificationsNotRequested =>
      'Abre un chat para activar las notificaciones';

  @override
  String get notificationsUnavailable =>
      'Las notificaciones no están disponibles en esta versión';

  @override
  String get couldNotSaveNotifications =>
      'No se pudo guardar el ajuste de notificaciones.';

  @override
  String get enableNotificationsReminder =>
      'Activa las notificaciones para recibir mensajes de tu compañero';

  @override
  String get dismiss => 'Cerrar';

  @override
  String get photos => 'Fotos';

  @override
  String get photoAccessNeeded => 'Se necesita acceso a las fotos';

  @override
  String get photoAccessNeededBody =>
      'Permite el acceso a tus fotos para compartir una en el chat.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get noPhotosFound => 'Todavía no hay fotos';

  @override
  String get photoMessagePreview => 'Foto';

  @override
  String get searchEmoji => 'Buscar emoji';

  @override
  String reactionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reacciones',
      one: '$count reacción',
    );
    return '$_temp0';
  }

  @override
  String get tapToRemove => 'Toca para quitar';

  @override
  String usingFeminineForms(String person) {
    return 'Formas femeninas para $person';
  }

  @override
  String usingMasculineForms(String person) {
    return 'Formas masculinas para $person';
  }

  @override
  String get usingFeminineFormsForYou => 'Formas femeninas para ti';

  @override
  String get usingMasculineFormsForYou => 'Formas masculinas para ti';

  @override
  String get readingScript => 'Sistema de lectura';

  @override
  String get hindiScript => 'Escritura hindi';

  @override
  String get tamilScript => 'Escritura tamil';

  @override
  String get nativeScripts => 'Escrituras nativas';

  @override
  String get englishLetters => 'Letras latinas';

  @override
  String learningTimelineMarker(String languageCode) {
    String _temp0 = intl.Intl.selectLogic(languageCode, {
      'nl': 'Ahora aprendes Neerlandés',
      'en': 'Ahora aprendes Inglés',
      'fr': 'Ahora aprendes Francés',
      'de': 'Ahora aprendes Alemán',
      'hi': 'Ahora aprendes Hindi',
      'it': 'Ahora aprendes Italiano',
      'pt': 'Ahora aprendes Portugués',
      'es': 'Ahora aprendes Español',
      'ta': 'Ahora aprendes Tamil',
      'tr': 'Ahora aprendes Turco',
      'uk': 'Ahora aprendes Ucraniano',
      'da': 'Ahora aprendes Danés',
      'fi': 'Ahora aprendes Finés',
      'ko': 'Ahora aprendes Coreano',
      'mr': 'Ahora aprendes Maratí',
      'pl': 'Ahora aprendes Polaco',
      'other': 'Ahora aprendes Inglés',
    });
    return '$_temp0';
  }

  @override
  String get reportSpamQuestion => '¿Denunciar spam?';

  @override
  String reportPersonSpamQuestion(String name) {
    return '¿Denunciar a $name por spam?';
  }

  @override
  String reportPersonSpamBody(String name) {
    return 'Se informará a Blab de que $name podría estar enviando spam. Los mensajes de este chat no se incluirán.';
  }

  @override
  String get submitSpamReport => 'Denunciar spam';

  @override
  String get reportAndBlock => 'Denunciar y bloquear';

  @override
  String get reportSubmitted => 'Denuncia enviada';

  @override
  String get couldNotReportOrBlock =>
      'No se pudo denunciar ni bloquear. Inténtalo de nuevo.';

  @override
  String get reportSucceededBlockFailed =>
      'Denuncia enviada. No se pudo bloquear.';

  @override
  String blockSucceededReportFailed(String name) {
    return '$name bloqueado. No se pudo enviar la denuncia.';
  }

  @override
  String blockPersonQuestion(String name) {
    return '¿Bloquear a $name?';
  }

  @override
  String get blockPersonConfirmation =>
      'No podréis enviaros mensajes en este chat.';

  @override
  String get block => 'Bloquear';

  @override
  String get unblock => 'Desbloquear';

  @override
  String youBlockedPerson(String name) {
    return 'Has bloqueado a $name';
  }

  @override
  String get showEmoji => 'Mostrar emojis';

  @override
  String get showKeyboard => 'Mostrar teclado';

  @override
  String get jumpToLatest => 'Ir a los mensajes más recientes';

  @override
  String get testInviteOnly => 'Esta invitación es para Blab Test';

  @override
  String get openTestApp =>
      'Ábrela en Blab Test. Pide acceso a la app de prueba al organizador.';

  @override
  String get publicInviteOnly => 'Esta invitación es para Blab';

  @override
  String get openPublicApp =>
      'Ábrela en la app pública de Blab. Las cuentas y los chats de prueba están separados.';

  @override
  String get testAccessRequired => 'Se necesita acceso de prueba';

  @override
  String get testAccessRequiredBody =>
      'Pide al organizador que autorice esta cuenta de Blab Test.';

  @override
  String get testSessionEnded => 'Esta sesión de prueba ha terminado';

  @override
  String get testSessionEndedBody =>
      'Tu cuenta y tus chats de prueba no se han eliminado. La app pública de Blab es independiente.';

  @override
  String get testAccessChecking => 'Conectando…';

  @override
  String get testAccessFailed => 'No se pudo comprobar el acceso de prueba';

  @override
  String get testAccessFailedBody =>
      'Conéctate a internet e inténtalo de nuevo.';

  @override
  String get reusableInviteHelp =>
      'Comparte este enlace con tantas personas como quieras. Al regenerarlo, el enlace anterior deja de funcionar; tus chats se mantienen.';

  @override
  String get regenerateInvite => 'Regenerar enlace';

  @override
  String get leaveChat => 'Salir del chat';

  @override
  String get leftChat => 'Chat cerrado';

  @override
  String get leaveChatQuestion => '¿Salir del chat?';

  @override
  String get leaveChatConfirmation =>
      'Ninguno de los dos podrá enviar mensajes aquí. El historial se conserva. Envía otra invitación para empezar un chat nuevo.';

  @override
  String get couldNotLeaveChat =>
      'No se pudo salir del chat. Inténtalo de nuevo.';

  @override
  String get deleteChat => 'Eliminar chat';

  @override
  String get deleteChatQuestion => '¿Eliminar el chat?';

  @override
  String get deleteChatConfirmation =>
      'El chat y su historial se eliminan solo para ti. Un mensaje nuevo de la otra persona hará que el chat vuelva a aparecer.';

  @override
  String get couldNotDeleteChat =>
      'No se pudo eliminar el chat. Inténtalo de nuevo.';

  @override
  String get deleteLeftChatConfirmation =>
      'Esto elimina el chat y su historial solo para ti. La otra persona conserva su copia.';

  @override
  String get updateAvailable => 'Actualización disponible';

  @override
  String get updateAvailableHint => 'Abrir la página de descarga de la app';

  @override
  String get updateOpenFailed =>
      'No se pudo abrir la actualización. Inténtalo de nuevo.';

  @override
  String get updateAction => 'Actualizar';

  @override
  String get onboardingGetStarted => 'Comenzar';

  @override
  String get newGroup => 'Nuevo grupo';

  @override
  String get groupName => 'Nombre del grupo';

  @override
  String get inviteFriendsAfterCreating =>
      'Invita a amigos después de crear el grupo.';

  @override
  String get createGroup => 'Crear grupo';

  @override
  String get inviteFriends => 'Invitar a amigos';

  @override
  String get groupInvitation => 'Invitación al grupo';

  @override
  String anyoneCanJoinGroup(String name) {
    return 'Cualquiera con este enlace puede unirse a $name.';
  }

  @override
  String get newLink => 'Nuevo enlace';

  @override
  String get joinGroup => 'Unirse al grupo';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '1 miembro',
    );
    return '$_temp0';
  }

  @override
  String get groupHistoryAfterJoin =>
      'Verás los mensajes enviados después de unirte.';

  @override
  String get invalidGroupName => 'Introduce un nombre para el grupo.';

  @override
  String get couldNotCreateGroup =>
      'No se pudo crear el grupo. Inténtalo de nuevo.';

  @override
  String get couldNotOpenGroupInvite => 'No se pudo abrir esta invitación.';

  @override
  String get groupInvitationUnavailable =>
      'Esta invitación al grupo ya no está disponible.';

  @override
  String get groupFull => 'Este grupo está lleno.';

  @override
  String get couldNotJoinGroup =>
      'No se pudo unir al grupo. Inténtalo de nuevo.';

  @override
  String get noGroupMessages => 'Aún no hay mensajes';

  @override
  String get inviteFriendsToStart => 'Invita a amigos y empieza a chatear.';

  @override
  String get joinAction => 'Unirme';

  @override
  String get rejectAction => 'Rechazar';

  @override
  String joinToChatInGroup(String name) {
    return 'Únete para chatear en $name.';
  }

  @override
  String get couldNotRejectGroupInvite =>
      'No se pudo rechazar la invitación. Inténtalo de nuevo.';

  @override
  String get groupInfo => 'Información del grupo';

  @override
  String get groupMembersTitle => 'Miembros';

  @override
  String get seeAll => 'Ver todos';

  @override
  String get editGroupName => 'Editar nombre';

  @override
  String get groupOwner => 'Propietario';

  @override
  String get makeGroupOwner => 'Hacer propietario';

  @override
  String get couldNotUpdateGroup =>
      'No se pudo actualizar el grupo. Inténtalo de nuevo.';

  @override
  String groupMemberYou(String name) {
    return '$name (tú)';
  }

  @override
  String get groupSharedMedia => 'Archivos compartidos';

  @override
  String get groupNoPhotos => 'Aún no hay fotos';

  @override
  String acceptToReply(String name) {
    return 'Acepta para responder a $name';
  }

  @override
  String get acceptRequest => 'Aceptar';

  @override
  String get waitingForAcceptance => 'Esperando aceptación';

  @override
  String get messageMember => 'Mensaje';

  @override
  String get unblockAndMessage => 'Desbloquear y enviar mensaje';

  @override
  String get viewRequestMessage => 'Ver mensaje';

  @override
  String get viewRequestMessageHelp =>
      'Lee el mensaje antes de decidir si lo aceptas.';

  @override
  String get leaveGroup => 'Salir del grupo';

  @override
  String get groupOwnerLeaveTitle => 'Elige primero un nuevo propietario';

  @override
  String get groupOwnerLeaveBody =>
      'Antes de salir, ve a Miembros y haz que otra persona sea propietaria del grupo.';

  @override
  String get gotIt => 'Entendido';

  @override
  String get groupNotificationsOn => 'Activadas';

  @override
  String get groupNotificationsOff => 'Desactivadas';

  @override
  String get leaveGroupQuestion => '¿Salir del grupo?';

  @override
  String get leaveGroupBody =>
      'El grupo desaparecerá de tus chats. Puedes volver a unirte con una invitación.';

  @override
  String get closeGroup => 'Cerrar grupo';

  @override
  String get closeGroupQuestion => '¿Cerrar el grupo?';

  @override
  String get closeGroupBody =>
      'Eres la última persona del grupo. Si sales, el grupo se cerrará y se desactivará su enlace de invitación.';

  @override
  String get removeGroupMember => 'Eliminar del grupo';

  @override
  String get removeGroupMemberQuestion => '¿Eliminar miembro?';

  @override
  String removeGroupMemberBody(String name) {
    return '$name perderá el acceso a este grupo y necesitará una nueva invitación para volver a unirse.';
  }

  @override
  String get deleteGroup => 'Eliminar grupo';

  @override
  String groupMemberJoined(String name) {
    return '$name se unió al grupo.';
  }

  @override
  String get deleteGroupQuestion => '¿Eliminar grupo?';

  @override
  String get deleteGroupConfirmation =>
      'Esto elimina el chat del grupo y su historial solo para ti. Un mensaje nuevo hará que el grupo vuelva a aparecer.';

  @override
  String get groupInviteLinkTitle => 'Enlace de invitación';

  @override
  String get groupShareLink => 'Compartir enlace de invitación';

  @override
  String get groupReplaceLinkTitle => '¿Reemplazar el enlace?';

  @override
  String get groupReplaceLinkBody =>
      'El enlace compartido anterior dejará de funcionar. Las invitaciones ya enviadas en Blab seguirán siendo válidas.';

  @override
  String get groupSearchFriends => 'Buscar amigos';

  @override
  String get groupFriendsOnBlab => 'Amigos en Blab';

  @override
  String get groupNoFriends =>
      'No hay más amigos de Blab a quienes invitar. También puedes compartir un enlace.';

  @override
  String get groupNoMatchingFriends =>
      'No hay amigos que coincidan con tu búsqueda.';

  @override
  String get groupFriendInvited => 'Invitado';

  @override
  String get groupInvitationsSent => 'Invitaciones enviadas.';

  @override
  String get groupInvitationsFailed =>
      'No se pudieron enviar las invitaciones. Inténtalo de nuevo.';

  @override
  String groupSendInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar invitaciones ($count)',
      one: 'Enviar invitación ($count)',
    );
    return '$_temp0';
  }

  @override
  String get inviteShareLink => 'Compartir enlace';

  @override
  String get inviteViaLink => 'Invitar mediante enlace';

  @override
  String get inviteOutsideBlab => 'Para personas fuera de Blab';

  @override
  String get inviteResetTitle => '¿Restablecer el enlace?';

  @override
  String get inviteResetAction => 'Restablecer enlace';

  @override
  String get personalInviteResetBody =>
      'El enlace actual dejará de funcionar. Los chats existentes no cambiarán.';

  @override
  String get groupInviteOutsideTitle => 'Invitar fuera de Blab';

  @override
  String get groupShareLinkSubtitle => 'Compartir un enlace';

  @override
  String get groupClearSearch => 'Borrar búsqueda';

  @override
  String get mentionSomeone => 'Mencionar a alguien';

  @override
  String get noMentionMatches => 'No hay participantes coincidentes';

  @override
  String get linkOpenBrowser => 'Abrir en el navegador';

  @override
  String get linkCopy => 'Copiar enlace';

  @override
  String get linkActionFailed => 'No se pudo abrir ni copiar este enlace.';

  @override
  String get deletedAccount => 'Cuenta eliminada';

  @override
  String get accountDeleted => 'Cuenta eliminada';

  @override
  String get deletedAccountNotice =>
      'Esta cuenta se ha eliminado. Ya no puedes enviar mensajes.';

  @override
  String get translateMessage => 'Traducir';

  @override
  String get showMessageTranslation => 'Mostrar traducción';

  @override
  String get hideMessageTranslation => 'Ocultar traducción';

  @override
  String get profilePhotoEditPhoto => 'Editar foto';

  @override
  String get profilePhotoCropPhoto => 'Recortar foto';

  @override
  String get profilePhotoCamera => 'Cámara';

  @override
  String get profilePhotoPhoto => 'Foto';

  @override
  String get profilePhotoRemovePhoto => 'Eliminar foto';

  @override
  String get profilePhotoConfirmCrop => 'Confirmar recorte';

  @override
  String get profilePhotoPhotoError =>
      'No se pudo abrir esta foto. Prueba otra imagen.';

  @override
  String get addressCopy => 'Copiar dirección';

  @override
  String get addressOpenMaps => 'Abrir en Google Maps';

  @override
  String get addressCopied => 'Dirección copiada';

  @override
  String get addressActionFailed =>
      'No se pudo abrir ni copiar esta dirección.';

  @override
  String get translationReportTitle => 'Informar sobre la traducción';

  @override
  String get translationReportQuestion => '¿Qué salió mal?';

  @override
  String get translationReportIncorrect => 'Traducción incorrecta';

  @override
  String get translationReportPartial => 'Una parte no se tradujo';

  @override
  String get translationReportWrongLanguage => 'Idioma incorrecto';

  @override
  String get translationReportFailing => 'La traducción sigue fallando';

  @override
  String get translationReportChange => 'Cambiar';

  @override
  String get translationReportNote => 'Añadir una nota (opcional)';

  @override
  String get translationReportDisclosure =>
      'Este mensaje, su traducción y los detalles técnicos se compartirán con el equipo de Blab.';

  @override
  String get translationReportSend => 'Enviar informe';

  @override
  String get translationReportSending => 'Enviando…';

  @override
  String get translationReportError =>
      'No se pudo enviar el informe. Inténtalo de nuevo.';

  @override
  String get translationReportSent => 'Informe enviado';

  @override
  String get translationReportClose => 'Cerrar';

  @override
  String get deepDive => 'Deep Dive';

  @override
  String get wordDetails => 'Detalles de la palabra';

  @override
  String get moreWordDetails => 'Más detalles';

  @override
  String get whyThisMistake => '¿POR QUÉ ESTE ERROR?';

  @override
  String get whyThisForm => '¿POR QUÉ ESTA FORMA?';

  @override
  String get wordExamples => 'EJEMPLOS';

  @override
  String get learningDetailsUnavailable =>
      'Información de aprendizaje no disponible';

  @override
  String get audioUnavailable => 'Audio no disponible';

  @override
  String get wordMeaningLoading => 'Cargando…';

  @override
  String get couldntLoadDetailsRetry =>
      'No se pudieron cargar los detalles · Reintentar';

  @override
  String get practiceAiConsentTitle => '¿Permitir la IA en el modo Práctica?';

  @override
  String get practiceAiConsentBody =>
      'Si das tu permiso, Blab envía los mensajes aptos que escribas en el modo Práctica a Vercel y OpenAI para traducirlos y corregirlos. Al aceptar, te comprometes a no incluir datos personales sensibles de nadie, como datos de salud, datos de cuentas financieras o números de identificación oficial. Puedes desactivar la IA en Ajustes en cualquier momento.';

  @override
  String get practiceAiConsentDetails => 'Cómo trata Blab tus datos';

  @override
  String get practiceAiConsentAllowAndStart => 'Permitir IA e iniciar Práctica';

  @override
  String get practiceAiConsentAllow => 'Permitir IA para Práctica';

  @override
  String get practiceAiConsentSetting => 'IA para el modo Práctica';

  @override
  String get practiceAiConsentSettingHelp =>
      'Permite traducir y corregir los mensajes que escribes para el modo Práctica.';

  @override
  String get practiceAiDetailsTitle => 'Cómo usa la IA el modo Práctica';

  @override
  String get practiceAiDetailsDataTitle => 'Qué datos se comparten';

  @override
  String get practiceAiDetailsDataBody =>
      'La IA del modo Práctica envía tus mensajes aptos y los ajustes de idioma necesarios para traducirlos a Vercel AI Gateway y OpenAI. Las denuncias se envían al equipo de moderación de Blab, no al traductor.';

  @override
  String get practiceAiDetailsChoiceTitle => 'Tú decides';

  @override
  String get practiceAiDetailsChoiceBody =>
      'Puedes seguir chateando en modo Normal sin dar este permiso. Desactívalo en cualquier momento en Ajustes → Privacidad.';

  @override
  String get practiceAiConsentLoadError =>
      'No se pudo cargar tu preferencia de IA.';

  @override
  String get notNow => 'Ahora no';

  @override
  String get signupUnavailable =>
      'No pudimos completar el registro. Vuelve a intentarlo en un momento.';

  @override
  String get allChatAiAgreementTitle => 'Consentimiento para el uso de IA';

  @override
  String get withdrawAiAgreement =>
      'Retirar el consentimiento para el uso de IA';

  @override
  String get withdrawAiAgreementCaption =>
      'Te lleva a «Eliminar cuenta». Al eliminar tu cuenta, dejarás de compartir tus mensajes con servicios de IA.';

  @override
  String get onboardingAiConsentLabel =>
      'Permite que Blab comparta tus mensajes con OpenAI para traducirlos o corregirlos.';

  @override
  String get onboardingAiConsentLearnMore => 'Más información sobre';

  @override
  String get onboardingAiConsentDataLink => 'cómo trata Blab tus datos';

  @override
  String get onboardingAiConsentRequired =>
      'Para continuar, acepta las traducciones y correcciones con IA.';

  @override
  String get freshAccountRequiresSignUp =>
      'No existe una cuenta de Blab para ese inicio de sesión. Crea una cuenta con «Registrarse» y acepta el consentimiento para el uso de IA.';
}
