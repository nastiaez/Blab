import '../models/message_mention.dart';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/translation_support.dart';
import '../models/message_token.dart';
import '../models/grammatical_form.dart';
import 'participant_form_relevance.dart';

enum LearningAidMode { translation, correction, none }

enum CorrectionConfidence { low, medium, high }

/// A natural, linked grammatical-form choice returned only when the target
/// sentence cannot be completed safely without one. The surrounding fragments
/// keep word order intact for multi-word agreement. US-042 / FR-34.
class GrammaticalFormAlternatives {
  const GrammaticalFormAlternatives({
    required this.before,
    required this.feminine,
    required this.masculine,
    required this.after,
    required this.subjectName,
    required this.subjectIsViewer,
    this.suggestedForm = GrammaticalForm.feminine,
    this.subjectRole,
    this.feminineTokens = const [],
    this.masculineTokens = const [],
  });

  final String before;
  final String feminine;
  final String masculine;
  final String after;
  final String subjectName;
  final bool subjectIsViewer;
  final GrammaticalForm suggestedForm;
  final String? subjectRole;
  final List<MessageToken> feminineTokens;
  final List<MessageToken> masculineTokens;

  bool isParticipantRelevant(String targetLanguage) =>
      hasParticipantFormDifference(
        targetLanguage: targetLanguage,
        feminine: resolved(GrammaticalForm.feminine),
        masculine: resolved(GrammaticalForm.masculine),
      );

  GrammaticalFormAlternatives forMessage({
    required bool isOutgoing,
    required String sourceText,
    required String viewerName,
    required String partnerName,
  }) {
    var role = subjectRole;
    if (role == null) {
      final direct = [
        RegExp(
          r'^(?:did|do) (?:i|you) (?:go|visit)(?: (?:to )?(?:the )?(?:supermarket|museum|store|park|school|office))?(?: (?:yesterday|today|last night|this morning))?[.!?]?$',
          caseSensitive: false,
        ),
        RegExp(
          r'^(?:(?:i|you) (?:am|are|was|were|feel|felt)|(?:am|are|was|were) (?:i|you)) (?:very |so )?(?:tired|happy|sad|ready|exhausted|proud|angry|excited|afraid|alone)(?: (?:yesterday|today|last night|this morning))?[.!?]?$',
          caseSensitive: false,
        ),
      ];
      if (direct.any((pattern) => pattern.hasMatch(sourceText.trim()))) {
        role = RegExp(r'\bi\b', caseSensitive: false).hasMatch(sourceText)
            ? 'author'
            : 'recipient';
      }
    }
    final viewer = role == null
        ? subjectIsViewer
        : (role == 'author' ? isOutgoing : !isOutgoing);
    return GrammaticalFormAlternatives(
      before: before,
      feminine: feminine,
      masculine: masculine,
      after: after,
      subjectName: viewer ? viewerName : partnerName,
      subjectIsViewer: viewer,
      suggestedForm: suggestedForm,
      subjectRole: role,
      feminineTokens: feminineTokens,
      masculineTokens: masculineTokens,
    );
  }

  String resolved(GrammaticalForm form) =>
      '$before${form == GrammaticalForm.feminine ? feminine : masculine}$after';

  List<MessageToken> tokensFor(GrammaticalForm form) =>
      form == GrammaticalForm.feminine ? feminineTokens : masculineTokens;
}

class MessageTranslation {
  const MessageTranslation({
    required this.translation,
    required this.interfaceText,
    required this.interfaceLang,
    required this.sourceLang,
    required this.tokens,
    this.mode = LearningAidMode.translation,
    this.explanation,
    this.confidence,
    this.formAlternatives,
    this.formAlternativesList,
    this.wordMetadataReady = true,
    this.mentionSpans = const {},
    this.authoredCorrection,
    this.generationEnvelope,
  });
  final Map<String, dynamic>? authoredCorrection;
  final Map<String, dynamic>? generationEnvelope;
  bool get sourceScopedGeneration =>
      generationEnvelope != null || authoredCorrection != null;
  final String translation;
  final String interfaceText;
  final String interfaceLang;
  final String sourceLang;
  final List<MessageToken> tokens;
  final bool wordMetadataReady;
  final Map<String, List<MessageMention>> mentionSpans;
  final LearningAidMode mode;
  final String? explanation;
  final CorrectionConfidence? confidence;
  final GrammaticalFormAlternatives? formAlternatives;

  /// All unresolved subjects returned by the translation contract. The
  /// singular field remains for compatibility with older cached rows and is
  /// always the first entry when this list is populated.
  final List<GrammaticalFormAlternatives>? formAlternativesList;

  List<GrammaticalFormAlternatives> get formChoices =>
      formAlternativesList ??
      (formAlternatives == null
          ? const <GrammaticalFormAlternatives>[]
          : <GrammaticalFormAlternatives>[formAlternatives!]);

  List<GrammaticalFormAlternatives> participantFormsFor(
    String targetLanguage,
  ) => mode != LearningAidMode.translation && !sourceScopedGeneration
      ? const []
      : formChoices
            .where((choice) => choice.isParticipantRelevant(targetLanguage))
            .toList(growable: false);
}

/// Durable server work is still pending; not a terminal translation failure.
class MessageTranslationPending implements Exception {
  const MessageTranslationPending();
}

class MessageTranslationFailed implements Exception {
  MessageTranslationFailed(this.reason, {this.retryAfter});
  final String reason;
  final Duration? retryAfter;
  bool get originalOnly => reason == 'translation_not_allowed';
  @override
  String toString() => 'MessageTranslationFailed: $reason';
}

/// Injectable invoker. Production wires to a real Supabase Edge Function
/// call; tests pass a fake.
typedef MessageTranslateInvoke =
    Future<Map<String, dynamic>> Function({required String messageId});

class MessageTranslator {
  MessageTranslator({
    MessageTranslateInvoke? invoke,
    Duration timeout = const Duration(seconds: 60),
  }) : _invoke = invoke,
       _timeout = timeout;

  final MessageTranslateInvoke? _invoke;
  final Duration _timeout;

  Future<MessageTranslation> translate({
    required String messageId,
    String? targetLang,
  }) async {
    return _translate(
      messageId: messageId,
      forceRefresh: false,
      targetLang: targetLang,
    );
  }

  Future<MessageTranslation> translateFresh({
    required String messageId,
    String? targetLang,
  }) async {
    return _translate(
      messageId: messageId,
      forceRefresh: true,
      targetLang: targetLang,
    );
  }

  Future<MessageTranslation> _translate({
    required String messageId,
    required bool forceRefresh,
    String? targetLang,
  }) async {
    if (messageId.trim().isEmpty) {
      throw MessageTranslationFailed('invalid_message_id');
    }
    Map<String, dynamic> raw;
    try {
      final invoke = _invoke;
      raw =
          await (invoke == null
                  ? _defaultInvoke(
                      messageId: messageId.trim(),
                      forceRefresh: forceRefresh,
                      targetLang: targetLang,
                    )
                  : invoke(messageId: messageId.trim()))
              .timeout(_timeout);
    } on TimeoutException {
      throw MessageTranslationFailed('timeout');
    } on MessageTranslationFailed {
      rethrow;
    } catch (_) {
      throw MessageTranslationFailed('invoke_failed');
    }
    final translation = raw['translation'];
    final interfaceText = raw['interfaceText'];
    final rawMode = raw['mode'];
    final interfaceLang = raw['interfaceLang'];
    final detectedSourceLang = raw['sourceLang'];
    final rawExplanation = raw['explanation'];
    final rawConfidence = raw['confidence'];
    final rawTokens = raw['tokens'];
    final alternativesList = parseGrammaticalFormAlternativesList(
      raw['formAlternatives'],
    );
    final alternatives = alternativesList.isEmpty
        ? null
        : alternativesList.first;
    if (translation is! String || translation.trim().isEmpty) {
      throw MessageTranslationFailed('missing_translation');
    }
    if (interfaceText is! String || interfaceText.trim().isEmpty) {
      throw MessageTranslationFailed('missing_interface_text');
    }
    // modes-known-languages spec: the server's `interfaceLang` slot is the
    // reader's primary known language (falling back to interface_language
    // only when unset) — any of the 11 learning languages, not just the 4
    // interface-language locales.
    if (interfaceLang is! String ||
        !kSupportedLearningLanguages.contains(interfaceLang)) {
      throw MessageTranslationFailed('missing_interface_language');
    }
    if (detectedSourceLang is! String || detectedSourceLang.isEmpty) {
      throw MessageTranslationFailed('missing_source_language');
    }
    final mode = switch (rawMode) {
      'translation' => LearningAidMode.translation,
      'correction' => LearningAidMode.correction,
      'none' => LearningAidMode.none,
      _ => throw MessageTranslationFailed('missing_learning_aid_mode'),
    };
    final confidence = switch (rawConfidence) {
      'low' => CorrectionConfidence.low,
      'medium' => CorrectionConfidence.medium,
      'high' => CorrectionConfidence.high,
      null => null,
      _ => null,
    };
    return MessageTranslation(
      authoredCorrection: parseAuthoredCorrection(rawTokens),
      generationEnvelope: parseGenerationEnvelope(raw),
      translation: translation,
      interfaceText: interfaceText,
      interfaceLang: interfaceLang,
      sourceLang: detectedSourceLang,
      tokens: _parseMessageTokens(rawTokens, translation),
      mentionSpans: {
        if (rawTokens is List)
          for (final token in rawTokens)
            if (token is Map && token['blabMentionSpans'] is Map)
              for (final entry in (token['blabMentionSpans'] as Map).entries)
                if (entry.key is String)
                  entry.key as String: MessageMention.parse(
                    entry.value,
                    entry.key as String,
                  ),
      },
      mode: mode,
      explanation: mode == LearningAidMode.correction
          ? (rawExplanation is String && rawExplanation.trim().isNotEmpty
                ? rawExplanation.trim()
                : null)
          : null,
      confidence: mode == LearningAidMode.correction ? confidence : null,
      formAlternatives: alternatives,
      formAlternativesList: alternativesList,
    );
  }
}

GrammaticalFormAlternatives? parseGrammaticalFormAlternatives(Object? raw) {
  if (raw is! Map) return null;
  final before = raw['before'];
  final feminine = raw['feminine'];
  final masculine = raw['masculine'];
  final after = raw['after'];
  final subjectName = raw['subjectName'];
  final subjectIsViewer = raw['subjectIsViewer'];
  if (before is! String ||
      feminine is! String ||
      masculine is! String ||
      after is! String ||
      subjectName is! String ||
      subjectIsViewer is! bool ||
      feminine.trim().isEmpty ||
      masculine.trim().isEmpty) {
    return null;
  }
  return GrammaticalFormAlternatives(
    before: before,
    feminine: feminine,
    masculine: masculine,
    after: after,
    subjectName: subjectName,
    subjectIsViewer: subjectIsViewer,
    suggestedForm:
        grammaticalFormFromWire(raw['suggestedForm'] as String?) ??
        GrammaticalForm.feminine,
    subjectRole:
        raw['subjectRole'] == 'author' || raw['subjectRole'] == 'recipient'
        ? raw['subjectRole'] as String
        : null,
    feminineTokens: _parseMessageTokens(
      raw['feminineTokens'],
      '$before$feminine$after',
    ),
    masculineTokens: _parseMessageTokens(
      raw['masculineTokens'],
      '$before$masculine$after',
    ),
  );
}

List<MessageToken> _parseMessageTokens(Object? raw, String expectedText) {
  final parsed = <MessageToken>[];
  if (raw is List) {
    for (final value in raw) {
      if (value is! Map || value['text'] is! String) continue;
      parsed.add(
        MessageToken(
          text: value['text'] as String,
          gloss: value['gloss'] as String?,
          romanization: value['roman'] as String?,
          isContent: value['isContent'] as bool? ?? true,
        ),
      );
    }
  }
  return sanitizeMessageTokens(parsed, expectedText);
}

List<GrammaticalFormAlternatives> parseGrammaticalFormAlternativesList(
  Object? raw,
) {
  final values = raw is List ? raw : <Object?>[raw];
  return values
      .map(parseGrammaticalFormAlternatives)
      .whereType<GrammaticalFormAlternatives>()
      .toList(growable: false);
}

Future<Map<String, dynamic>> _defaultInvoke({
  required String messageId,
  bool forceRefresh = false,
  String? targetLang,
}) async {
  FunctionResponse response;
  try {
    response = await Supabase.instance.client.functions.invoke(
      'translate-message',
      body: {
        'messageId': messageId,
        if (forceRefresh) 'forceRefresh': true,
        'targetLang': ?targetLang,
      },
    );
  } on FunctionException catch (error) {
    final details = error.details;
    final reason = details is Map ? details['error']?.toString() : null;
    final diagnostic = details is Map ? details['reason']?.toString() : null;
    if (kDebugMode) {
      debugPrint(
        'Translation function failed: status=${error.status}, '
        'reason=${reason ?? 'unknown'}, '
        'diagnostic=${diagnostic ?? 'none'}',
      );
    }
    if (reason == 'translation_limit_reached') {
      final rawRetryAfter = details['retryAfterSeconds'];
      final retryAfterSeconds = switch (rawRetryAfter) {
        num value => value.ceil(),
        String value => int.tryParse(value),
        _ => null,
      };
      throw MessageTranslationFailed(
        'translation_limit_reached',
        retryAfter: retryAfterSeconds == null
            ? null
            : Duration(seconds: retryAfterSeconds.clamp(1, 86400)),
      );
    }
    throw MessageTranslationFailed(reason ?? 'invoke_failed');
  }
  final data = response.data;
  if (targetLang != null &&
      (data is! Map || data['targetLang'] != targetLang)) {
    throw MessageTranslationFailed('translation_target_mismatch');
  }
  if (data is Map<String, dynamic>) return data;
  if (data is Map) return Map<String, dynamic>.from(data);
  throw StateError('unexpected_payload');
}

final messageTranslatorProvider = Provider<MessageTranslator>(
  (ref) => MessageTranslator(),
);

Map<String, dynamic>? parseAuthoredCorrection(Object? tokens) {
  if (tokens is! List) return null;
  for (final token in tokens) {
    if (token is Map && token.containsKey('blabAuthoredCorrection')) {
      final raw = token['blabAuthoredCorrection'];
      return raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
    }
  }
  return null;
}

Map<String, dynamic>? parseGenerationEnvelope(Object? value) {
  if (value is! Map) return null;
  if (value.containsKey('generationEnvelope')) {
    final raw = value['generationEnvelope'];
    return raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
  }
  for (final key in ['formAlternatives', 'form_alternatives']) {
    final forms = value[key];
    if (forms is Map && forms.containsKey('blabGenerationEnvelope')) {
      final raw = forms['blabGenerationEnvelope'];
      return raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{};
    }
  }
  return null;
}
