import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/data/signup_ai_consent.dart';
import '../../../shared/services/supabase_auth_service.dart';
import '../../auth/auth_screen.dart';
import '../../../app/onboarding_tokens.dart';
import '../widgets/onboarding_scaffold.dart';
import '../widgets/onboarding_top_bar.dart';
import '../widgets/interface_language_menu.dart';
import '../../../shared/widgets/actions/blab_auth_method_button.dart';

class AuthMethodScreen extends StatefulWidget {
  const AuthMethodScreen({
    required this.mode,
    required this.interfaceLanguageCode,
    required this.onBack,
    required this.onGoogle,
    this.onApple,
    required this.onEmail,
    required this.onSwitchMode,
    required this.onChangeInterfaceLanguage,
    required this.onTerms,
    required this.onPrivacy,
    this.aiConsentRequired = kRequireSignupAiConsent,
    this.onAiConsentChanged,
    this.onAiDetails,
    this.onAcceptAgreement,
    this.onDeleteAccount,
    this.testerReentry = false,
    this.onTesterAiContinue,
    this.freshAccountRefused = false,
    super.key,
  });

  final AuthMode mode;
  final String interfaceLanguageCode;
  final VoidCallback onBack;
  final Future<void> Function() onGoogle;
  final Future<void> Function()? onApple;
  final VoidCallback onEmail;
  final VoidCallback onSwitchMode;
  final Future<void> Function(String languageCode) onChangeInterfaceLanguage;
  final VoidCallback onTerms;
  final VoidCallback onPrivacy;
  final VoidCallback? onAiDetails;

  /// Reuses the existing permission controls after sign-in, without offering
  /// any account creation or login methods on the required route.
  final Future<void> Function()? onAcceptAgreement;
  final VoidCallback? onDeleteAccount;

  /// Whether new sign-ups must accept the AI permission before continuing.
  /// Defaults to the single release switch; tests and previews force it.
  final bool aiConsentRequired;

  /// Reports every acceptance change, including the accepting change that
  /// immediately precedes a sign-up action, so the caller can bind the
  /// permission to the account that is actually created.
  final ValueChanged<bool>? onAiConsentChanged;
  final bool testerReentry;
  final VoidCallback? onTesterAiContinue;

  /// A social sign-in on Log in that would have created a brand-new account
  /// was refused, because an account can only be created through sign-up
  /// with the required AI agreement accepted.
  final bool freshAccountRefused;

  @override
  State<AuthMethodScreen> createState() => _AuthMethodScreenState();
}

class _AuthMethodScreenState extends State<AuthMethodScreen> {
  bool _busy = false;
  String? _error;
  bool _aiAccepted = false;
  bool _showAiError = false;
  final _aiDetails = TapGestureRecognizer();

  bool get _agreementOnly => widget.onAcceptAgreement != null;

  bool get _aiConsent =>
      _agreementOnly ||
      (widget.mode == AuthMode.signUp && widget.aiConsentRequired) ||
      widget.testerReentry;

  void _setAiAccepted(bool value) {
    setState(() {
      _aiAccepted = value;
      _showAiError = false;
    });
    widget.onAiConsentChanged?.call(value);
  }

  void _continueSignUp(VoidCallback action) {
    if (_aiConsent && !_aiAccepted) {
      setState(() => _showAiError = true);
      return;
    }
    if (widget.testerReentry) {
      widget.onTesterAiContinue?.call();
    } else if (_aiConsent) {
      widget.onAiConsentChanged?.call(true);
    }
    action();
  }

  @override
  void dispose() {
    _aiDetails.dispose();
    super.dispose();
  }

  Future<void> _social(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on SocialSignInCancelled {
      // Cancelling the native account picker is not an error.
    } catch (_) {
      if (mounted) setState(() => _error = context.l10n.somethingWentWrong);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSignUp = widget.mode == AuthMode.signUp;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final scroll =
        largeText || (_aiConsent && MediaQuery.sizeOf(context).height < 760);
    _aiDetails.onTap = _aiConsent
        ? widget.onAiDetails ?? widget.onPrivacy
        : null;
    final methodControls = <Widget>[
      Text(
        _agreementOnly
            ? context.l10n.allChatAiAgreementTitle
            : isSignUp
            ? context.l10n.signupMethodTitle
            : context.l10n.loginMethodTitle,
        textAlign: TextAlign.center,
        style: OnboardingTheme.headline,
      ),
      if (!_agreementOnly) ...[
        const SizedBox(height: 52),
        BlabAuthMethodButton.onboarding(
          label: context.l10n.continueWithGoogle,
          leading: SvgPicture.asset(
            'assets/onboarding/google.svg',
            key: const Key('google-auth-icon'),
            width: 22,
            height: 22,
            excludeFromSemantics: true,
          ),
          loading: _busy,
          onPressed: _busy
              ? null
              : () => _continueSignUp(() => _social(widget.onGoogle)),
        ),
        if (!kIsWeb &&
            defaultTargetPlatform == TargetPlatform.iOS &&
            widget.onApple != null) ...[
          const SizedBox(height: 12),
          BlabAuthMethodButton.onboarding(
            label: context.l10n.continueWithApple,
            leading: const Icon(Icons.apple, size: 22),
            onPressed: _busy
                ? null
                : () => _continueSignUp(() => _social(widget.onApple!)),
          ),
        ],
        const SizedBox(height: 12),
        BlabAuthMethodButton.onboarding(
          label: context.l10n.continueWithEmail,
          leading: SvgPicture.asset(
            'assets/onboarding/email.svg',
            key: const Key('email-auth-icon'),
            width: 22,
            height: 22,
            excludeFromSemantics: true,
          ),
          onPressed: _busy ? null : () => _continueSignUp(widget.onEmail),
        ),
      ],
      if (_error != null || widget.freshAccountRefused) ...[
        const SizedBox(height: 10),
        Text(
          _error ?? context.l10n.freshAccountRequiresSignUp,
          textAlign: TextAlign.center,
          style: const TextStyle(color: OnboardingTheme.error, fontSize: 13),
        ),
      ],
      if (_aiConsent) ...[
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    label: context.l10n.onboardingAiConsentLabel,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Checkbox(
                          key: const Key('onboarding-ai-consent'),
                          value: _aiAccepted,
                          fillColor: const WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          checkColor: Colors.transparent,
                          side: BorderSide.none,
                          isError: _showAiError,
                          onChanged: (value) => _setAiAccepted(value ?? false),
                        ),
                        IgnorePointer(
                          child: SvgPicture.asset(
                            _aiAccepted
                                ? 'assets/onboarding/ai-consent-checked.svg'
                                : 'assets/onboarding/ai-consent-unchecked.svg',
                            key: ValueKey(
                              _aiAccepted
                                  ? 'ai-consent-checked'
                                  : 'ai-consent-unchecked',
                            ),
                            width: 24,
                            height: 24,
                            excludeFromSemantics: true,
                            colorFilter: ColorFilter.mode(
                              _showAiError
                                  ? OnboardingTheme.error
                                  : OnboardingTheme.warmInk,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5, right: 4),
                      child: Text.rich(
                        TextSpan(
                          text:
                              '${context.l10n.onboardingAiConsentLabel} '
                              '${context.l10n.onboardingAiConsentLearnMore} ',
                          children: [
                            TextSpan(
                              text: context.l10n.onboardingAiConsentDataLink,
                              recognizer: _aiDetails,
                              style: const TextStyle(
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const TextSpan(text: '.'),
                          ],
                        ),
                        style: const TextStyle(
                          color: OnboardingTheme.warmInk,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (_showAiError)
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 48,
                    top: 6,
                    end: 4,
                  ),
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      context.l10n.onboardingAiConsentRequired,
                      style: const TextStyle(
                        color: OnboardingTheme.error,
                        fontSize: 13,
                        height: 1.35,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
      if (_agreementOnly) ...[
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _busy
              ? null
              : () => _continueSignUp(() => _social(widget.onAcceptAgreement!)),
          child: Text(context.l10n.continueAction),
        ),
        TextButton(
          onPressed: _busy ? null : widget.onDeleteAccount,
          child: Text(context.l10n.deleteAccount),
        ),
      ] else ...[
        const SizedBox(height: 14),
        TextButton(
          onPressed: _busy ? null : widget.onSwitchMode,
          child: Text(
            isSignUp
                ? context.l10n.alreadyHaveAccount
                : context.l10n.dontHaveAccountSignUp,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: OnboardingTheme.warmInk,
              fontSize: 14,
            ),
          ),
        ),
      ],
    ];
    final screen = PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_busy && !_agreementOnly) widget.onBack();
      },
      child: OnboardingScaffold(
        body: Column(
          children: [
            OnboardingTopBar(
              languageCode: widget.interfaceLanguageCode,
              onBack: _agreementOnly ? null : widget.onBack,
              onLanguagePressed: _changeLanguage,
            ),
            Expanded(
              child: scroll
                  ? SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        OnboardingTheme.horizontalGutter,
                        40,
                        OnboardingTheme.horizontalGutter,
                        20 + MediaQuery.paddingOf(context).bottom,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ...methodControls,
                          if (isSignUp) ...[
                            const SizedBox(height: 40),
                            _LegalLinks(
                              onTerms: widget.onTerms,
                              onPrivacy: widget.onPrivacy,
                            ),
                          ],
                        ],
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: OnboardingTheme.horizontalGutter,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Spacer(flex: 5),
                          ...methodControls,
                          const Spacer(flex: 4),
                          if (isSignUp)
                            Padding(
                              padding: EdgeInsets.only(
                                bottom:
                                    20 + MediaQuery.paddingOf(context).bottom,
                              ),
                              child: _LegalLinks(
                                onTerms: widget.onTerms,
                                onPrivacy: widget.onPrivacy,
                              ),
                            ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
    if (Router.maybeOf(context) == null) return screen;
    return BackButtonListener(
      onBackButtonPressed: () async {
        if (!_busy && !_agreementOnly) widget.onBack();
        return true;
      },
      child: screen,
    );
  }

  Future<void> _changeLanguage() async {
    final selected = await showInterfaceLanguageMenu(
      context,
      selectedCode: widget.interfaceLanguageCode,
    );
    if (selected != null && mounted) {
      await widget.onChangeInterfaceLanguage(selected);
    }
  }
}

class _LegalLinks extends StatelessWidget {
  const _LegalLinks({required this.onTerms, required this.onPrivacy});

  final VoidCallback onTerms;
  final VoidCallback onPrivacy;

  @override
  Widget build(BuildContext context) {
    const plainStyle = TextStyle(
      color: OnboardingTheme.muted,
      fontSize: 12,
      height: 1.45,
    );
    const linkStyle = TextStyle(
      color: OnboardingTheme.muted,
      fontSize: 12,
      height: 1.45,
      decoration: TextDecoration.underline,
    );
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(context.l10n.onboardingLegalPrefix, style: plainStyle),
        Semantics(
          link: true,
          child: GestureDetector(
            key: const Key('auth-terms-link'),
            onTap: onTerms,
            child: Text(context.l10n.onboardingLegalTerms, style: linkStyle),
          ),
        ),
        Text(context.l10n.onboardingLegalAnd, style: plainStyle),
        Semantics(
          link: true,
          child: GestureDetector(
            key: const Key('auth-privacy-link'),
            onTap: onPrivacy,
            child: Text(context.l10n.onboardingLegalPrivacy, style: linkStyle),
          ),
        ),
      ],
    );
  }
}
