part of '../chat_screen.dart';

const _chatMenuLabelStyle = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.w400,
  color: BlabColors.sendButton,
);
const _chatMenuValueStyle = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w400,
  color: BlabColors.warmMuted,
);

List<Widget> buildChatMenuEntries(
  BuildContext context, {
  required BlabLanguage learningLanguage,
  required VoidCallback onLearningLanguageTap,
  required VoidCallback onTranslationPreferencesTap,
}) => _buildChatMenu(
  context,
  learningLanguage: learningLanguage,
  onLearningLanguageTap: onLearningLanguageTap,
  onTranslationPreferencesTap: onTranslationPreferencesTap,
).entries;

({double width, List<Widget> entries}) _buildChatMenu(
  BuildContext context, {
  required BlabLanguage learningLanguage,
  required VoidCallback onLearningLanguageTap,
  required VoidCallback onTranslationPreferencesTap,
}) {
  const horizontalPadding = 16.0;
  const valueGap = 12.0;
  const arrowGap = 4.0;
  const arrowSize = 20.0;
  const rowChrome = 2 * horizontalPadding + arrowGap + arrowSize;
  final learningLabel = context.l10n.learningLanguage;
  final preferencesLabel = context.l10n.translationPreferences;
  final language = localizedLanguageName(context.l10n, learningLanguage.code);
  final fontFamily = Theme.of(context).textTheme.bodyMedium?.fontFamily;
  final labelStyle = _chatMenuLabelStyle.copyWith(fontFamily: fontFamily);
  final valueStyle = _chatMenuValueStyle.copyWith(fontFamily: fontFamily);

  double measure(String text, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: DefaultTextStyle.of(context).style.merge(style),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      locale: Localizations.localeOf(context),
      maxLines: 1,
    )..layout();
    final width = painter.width.ceilToDouble();
    painter.dispose();
    return width;
  }

  // Give both rows the same finite width; wrap only when the screen requires it.
  final learningWidth = measure(learningLabel, labelStyle);
  final languageWidth = measure(language, valueStyle);
  final preferencesWidth = measure(preferencesLabel, labelStyle);
  final media = MediaQuery.of(context);
  final maxWidth = (media.size.width - media.padding.horizontal - 24).clamp(
    rowChrome + valueGap,
    440.0,
  );
  final width = math.min(
    maxWidth,
    rowChrome +
        math.max(preferencesWidth, learningWidth + valueGap + languageWidth),
  );
  final textBudget = width - rowChrome - valueGap;
  final valueWidth = math
      .min(
        languageWidth,
        (textBudget * languageWidth / (learningWidth + languageWidth))
            .roundToDouble(),
      )
      .clamp(0.0, textBudget);

  Widget entry(
    String label,
    VoidCallback onPressed, {
    String? value,
  }) => SizedBox(
    width: width,
    child: MenuItemButton(
      onPressed: onPressed,
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(0, 52)),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 12),
        ),
        textStyle: WidgetStatePropertyAll(labelStyle),
        foregroundColor: const WidgetStatePropertyAll(BlabColors.sendButton),
      ),
      child: SizedBox(
        width: width - 2 * horizontalPadding,
        child: Row(
          children: [
            Expanded(child: Text(label, style: labelStyle)),
            if (value != null) ...[
              const SizedBox(width: valueGap),
              SizedBox(
                width: valueWidth,
                child: Text(value, textAlign: TextAlign.end, style: valueStyle),
              ),
            ],
            const SizedBox(width: arrowGap),
            const BlabIcon(
              name: 'nav-arrow-right - 20',
              size: arrowSize,
              color: BlabColors.warmMuted,
            ),
          ],
        ),
      ),
    ),
  );
  return (
    width: width,
    entries: [
      entry(learningLabel, onLearningLanguageTap, value: language),
      const Divider(height: 1, color: BlabColors.chatDivider),
      entry(preferencesLabel, onTranslationPreferencesTap),
    ],
  );
}
