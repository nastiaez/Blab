import 'package:flutter/material.dart';

import '../../../app/telegram_route.dart';
import '../../../app/theme.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/data/legal_links.dart';
import '../../../shared/util/open_url.dart';
import '../../../shared/widgets/actions/blab_icon_button.dart';
import '../../../shared/widgets/inline_setting_error.dart';
import '../../../shared/widgets/navigation/blab_app_bar.dart';
import '../../../shared/widgets/selection/blab_selection_sheet.dart';

const _paperInk = Color(0xFF20313B);
const _paperActionInk = Color(0xFF402418);
const _paperSheet = Color(0xFFFBF0E9);
const _paperAction = Color(0xFFEC9465);

/// Consent is affirmatively saved before the approved branch can open Practice.
/// Back and Not now both leave the account's permission unchanged.
Future<bool> showPracticeAiConsentSheet(
  BuildContext context, {
  required Future<void> Function() onAllow,
  bool fromPractice = true,
}) async =>
    await showBlabModalSheet<bool>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: false,
      enableDrag: false,
      showDragHandle: false,
      backgroundColor: _paperSheet,
      barrierColor: const Color(0x521E1A17),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) =>
          _PracticeAiConsentSheet(onAllow: onAllow, fromPractice: fromPractice),
    ) ??
    false;

class _PracticeAiConsentSheet extends StatefulWidget {
  const _PracticeAiConsentSheet({
    required this.onAllow,
    required this.fromPractice,
  });

  final Future<void> Function() onAllow;
  final bool fromPractice;

  @override
  State<_PracticeAiConsentSheet> createState() =>
      _PracticeAiConsentSheetState();
}

class _PracticeAiConsentSheetState extends State<_PracticeAiConsentSheet> {
  bool _saving = false;
  bool _failed = false;

  Future<void> _allow() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _failed = false;
    });
    try {
      await widget.onAllow();
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PopScope(
      canPop: !_saving,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 18),
        child: SingleChildScrollView(
          key: const Key('practice-ai-consent-sheet'),
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFB6ACA5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Semantics(
                header: true,
                child: Text(
                  l.practiceAiConsentTitle,
                  style: const TextStyle(
                    color: _paperInk,
                    fontSize: 23,
                    height: 28 / 23,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
              ),
              const SizedBox(height: 11),
              Text(
                l.practiceAiConsentBody,
                style: const TextStyle(
                  color: _paperInk,
                  fontSize: 16,
                  height: 23 / 16,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  key: const Key('practice-ai-consent-details'),
                  onPressed: _saving
                      ? null
                      : () => Navigator.of(context).push(
                          telegramRoute<void>(const _PracticeAiDetailsPage()),
                        ),
                  style: TextButton.styleFrom(
                    foregroundColor: _paperActionInk,
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(44, 44),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    alignment: AlignmentDirectional.centerStart,
                  ),
                  child: Text(
                    l.practiceAiConsentDetails,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 22 / 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              if (_failed) ...[
                InlineSettingError(
                  text: l.couldNotSavePreference,
                  onRetry: _allow,
                ),
                const SizedBox(height: 8),
              ],
              FilledButton(
                key: const Key('practice-ai-consent-allow'),
                onPressed: _saving ? null : _allow,
                style: FilledButton.styleFrom(
                  backgroundColor: _paperAction,
                  foregroundColor: _paperActionInk,
                  minimumSize: const Size(0, 52),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _saving
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        widget.fromPractice
                            ? l.practiceAiConsentAllowAndStart
                            : l.practiceAiConsentAllow,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 22 / 16,
                          letterSpacing: 0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
              const SizedBox(height: 7),
              TextButton(
                key: const Key('practice-ai-consent-not-now'),
                onPressed: _saving
                    ? null
                    : () => Navigator.of(context).pop(false),
                style: TextButton.styleFrom(
                  foregroundColor: _paperActionInk,
                  minimumSize: const Size(0, 48),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  l.notNow,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 22 / 16,
                    letterSpacing: 0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PracticeAiDetailsPage extends StatelessWidget {
  const _PracticeAiDetailsPage();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      key: const Key('practice-ai-details-page'),
      backgroundColor: BlabColors.appBackground,
      appBar: BlabAppBar(
        backgroundColor: BlabColors.appBackground,
        elevation: 0,
        leading: BlabIconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).pop(),
          color: BlabColors.textPrimary,
        ),
        title: Text(l.practiceAiDetailsTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
        children: [
          _section(l.practiceAiDetailsDataTitle, l.practiceAiDetailsDataBody),
          const Divider(height: 40),
          _section(
            l.practiceAiDetailsChoiceTitle,
            l.practiceAiDetailsChoiceBody,
          ),
          const SizedBox(height: 16),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: () => openExternalUrl(kPrivacyPolicyUrl),
              child: Text(l.privacyPolicyTitle),
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, String body) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Semantics(
        header: true,
        child: Text(
          title,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
        ),
      ),
      const SizedBox(height: 8),
      Text(body, style: const TextStyle(fontSize: 16, height: 1.5)),
    ],
  );
}
