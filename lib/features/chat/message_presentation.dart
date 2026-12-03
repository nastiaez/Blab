import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/data/translation_support.dart';
import '../../shared/models/chat.dart';
import '../../shared/models/reading_script.dart';
import '../../shared/services/message_translator.dart';
import 'reading_script_presentation.dart';

class MessagePresentation {
  const MessagePresentation({
    required this.primaryText,
    required this.originalText,
    required this.canRevealOriginal,
    this.knownLanguageText,
    this.listenText,
    this.translationFailed = false,
    this.translationDelayed = false,
    this.unsupportedSource = false,
  });

  final String primaryText;
  final String originalText;
  final bool canRevealOriginal;
  final String? knownLanguageText;
  final String? listenText;
  final bool translationFailed;
  final bool translationDelayed;
  final bool unsupportedSource;
}

String resolveMessageDisplayText({
  required String authoredText,
  required MessageTranslation value,
  required ChatMode mode,
  required List<String> knownLanguageCodes,
  String targetLanguageCode = '',
  ReadingScript readingScript = ReadingScript.native,
}) {
  if (isUnsupportedSourceText(
    sourceLang: value.sourceLang,
    authoredText: authoredText,
  )) {
    return authoredText;
  }
  if (value.mode == LearningAidMode.none &&
      value.translation.replaceAll(RegExp(r'\s'), '') ==
          authoredText.replaceAll(RegExp(r'\s'), '')) {
    return authoredText;
  }
  late final String displayText;
  if (mode == ChatMode.normal) {
    displayText = knownLanguageCodes.contains(value.sourceLang)
        ? authoredText
        : value.translation;
  } else {
    displayText = value.translation;
  }
  if (displayText != value.translation) return displayText;
  return presentReadingScript(
    text: displayText,
    tokens: value.tokens,
    languageCode: targetLanguageCode,
    readingScript: readingScript,
  ).text;
}

MessagePresentation resolveMessagePresentation({
  required String authoredText,
  required AsyncValue<MessageTranslation>? translation,
  required ChatMode mode,
  required List<String> knownLanguageCodes,
  String? resolvedSourceLang,
  String targetLanguageCode = '',
  ReadingScript readingScript = ReadingScript.native,
}) {
  if (translation case AsyncData<MessageTranslation>(value: final value)) {
    final primaryText = resolveMessageDisplayText(
      authoredText: authoredText,
      value: value,
      mode: mode,
      knownLanguageCodes: knownLanguageCodes,
      targetLanguageCode: targetLanguageCode,
      readingScript: readingScript,
    );
    final unsupportedSource = isUnsupportedSourceText(
      sourceLang: value.sourceLang,
      authoredText: authoredText,
    );
    final practiceAid = mode == ChatMode.practice && !unsupportedSource;
    return MessagePresentation(
      primaryText: primaryText,
      originalText: authoredText,
      canRevealOriginal:
          mode == ChatMode.normal &&
          authoredText.trim().isNotEmpty &&
          primaryText != authoredText,
      knownLanguageText: practiceAid ? value.interfaceText : null,
      listenText: practiceAid && primaryText.trim().isNotEmpty
          ? value.translation
          : null,
      unsupportedSource: unsupportedSource,
    );
  }

  final delayed =
      translation is AsyncError<MessageTranslation> &&
      translation.error is MessageTranslationPending;
  final failed =
      translation is AsyncError<MessageTranslation> &&
      !delayed &&
      !((translation.error is MessageTranslationFailed) &&
          (translation.error as MessageTranslationFailed).originalOnly);
  final needsTranslation =
      mode == ChatMode.practice ||
      (resolvedSourceLang != null &&
          !knownLanguageCodes.contains(resolvedSourceLang));
  return MessagePresentation(
    primaryText: authoredText,
    originalText: authoredText,
    canRevealOriginal: false,
    translationFailed: failed && needsTranslation,
    translationDelayed: delayed && needsTranslation,
  );
}
