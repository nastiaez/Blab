import 'package:blab/shared/widgets/navigation/android_back_destination.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/services/supabase_auth_service.dart';
import '../../../shared/state/interface_language.dart';
import '../../auth/auth_screen.dart';
import '../../auth/widgets/password_strength.dart';
import '../../../app/onboarding_tokens.dart';
import '../../../shared/widgets/forms/blab_password_field.dart';
import '../widgets/onboarding_scaffold.dart';
import '../../../shared/widgets/forms/blab_form_field.dart';
import '../widgets/onboarding_form_top_bar.dart';
import '../../../shared/widgets/actions/blab_button.dart';

class EmailAuthScreen extends ConsumerStatefulWidget {
  const EmailAuthScreen({
    required this.mode,
    required this.onBack,
    required this.onAuthenticated,
    required this.onForgotPassword,
    required this.onExistingAccount,
    this.initialEmail,
    this.onPendingSignup,
    super.key,
  });

  final AuthMode mode;
  final VoidCallback onBack;
  final Future<void> Function() onAuthenticated;
  final ValueChanged<String> onForgotPassword;
  final ValueChanged<String> onExistingAccount;
  final String? initialEmail;
  final Future<void> Function(String)? onPendingSignup;

  @override
  ConsumerState<EmailAuthScreen> createState() => _EmailAuthScreenState();
}

class _EmailAuthScreenState extends ConsumerState<EmailAuthScreen> {
  late final TextEditingController _email = TextEditingController(
    text: widget.initialEmail ?? '',
  );
  final TextEditingController _password = TextEditingController();
  final FocusNode _passwordFocus = FocusNode();
  String? _emailError;
  String? _passwordError;
  String? _formError;
  final _loginTap = TapGestureRecognizer();
  bool _hideStrength = false;
  bool _signupUnavailable = false;
  bool _existingAccount = false;
  bool _busy = false;
  bool _submittedOnce = false;

  bool get _isSignUp => widget.mode == AuthMode.signUp;

  @override
  void dispose() {
    _loginTap.dispose();
    _email.dispose();
    _password.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  bool _validEmail(String value) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value.trim());

  void _validate() {
    setState(() {
      _submittedOnce = true;
      _emailError = _email.text.trim().isEmpty
          ? context.l10n.enterEmail
          : (_validEmail(_email.text) ? null : context.l10n.enterValidEmail);
      _passwordError = _password.text.isEmpty
          ? context.l10n.enterPassword
          : (_isSignUp && !meetsPasswordRequirement(_password.text))
          ? context.l10n.passwordMinLength
          : null;
      _formError = null;
      _signupUnavailable = false;
      _existingAccount = false;
    });
  }

  Future<void> _submit() async {
    if (_busy) return;
    _validate();
    if (_emailError != null || _passwordError != null) return;
    setState(() => _busy = true);
    try {
      await ref.read(emailAuthActionProvider)(
        EmailAuthRequest(
          mode: widget.mode,
          name: '',
          handlePendingSignup: widget.onPendingSignup != null,
          email: _email.text,
          password: _password.text,
          interfaceLanguage: ref.read(interfaceLanguageProvider).code,
        ),
      );
      if (mounted) await widget.onAuthenticated();
    } on SignupCodeRequired {
      if (mounted) await widget.onPendingSignup!(_email.text.trim());
    } catch (error) {
      if (!mounted) return;
      final message = SupabaseAuthService.messageFor(error);
      setState(() {
        _existingAccount =
            message == 'An account with this email already exists';
        if (_existingAccount) _hideStrength = true;
        _signupUnavailable =
            _isSignUp &&
            !_existingAccount &&
            !{
              'Password must be at least 6 characters',
              'Enter a valid email address',
            }.contains(message);
        _formError =
            _signupUnavailable &&
                message != 'Too many attempts. Try again later.'
            ? context.l10n.signupUnavailable
            : localizedAuthMessage(context.l10n, message);
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screen = OnboardingScaffold(
      body: Column(
        children: [
          OnboardingFormTopBar(
            onBack: widget.onBack,
            title: _isSignUp
                ? context.l10n.signUpWithEmail
                : context.l10n.logIn,
          ),
          Expanded(
            child: AutofillGroup(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(
                  OnboardingTheme.horizontalGutter,
                  18,
                  OnboardingTheme.horizontalGutter,
                  24 + MediaQuery.viewInsetsOf(context).bottom,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    BlabFormField.onboarding(
                      controller: _email,
                      label: context.l10n.email,
                      hintText: context.l10n.emailHint,
                      errorText: _emailError,
                      enabled: !_busy,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      onSubmitted: (_) => _passwordFocus.requestFocus(),
                      onChanged: (value) {
                        if (_existingAccount || _signupUnavailable) {
                          setState(() {
                            _signupUnavailable = false;
                            _existingAccount = false;
                            _formError = null;
                          });
                        }
                        if (_submittedOnce && _emailError != null) {
                          setState(() {
                            _emailError = _validEmail(value)
                                ? null
                                : context.l10n.enterValidEmail;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    BlabPasswordField.onboarding(
                      controller: _password,
                      focusNode: _passwordFocus,
                      label: context.l10n.password,
                      errorText: _passwordError,
                      enabled: !_busy,
                      textInputAction: TextInputAction.done,
                      autofillHints: _isSignUp
                          ? const [AutofillHints.newPassword]
                          : const [AutofillHints.password],
                      onSubmitted: (_) => _submit(),
                      onChanged: (value) {
                        _hideStrength = false;
                        if (_submittedOnce ||
                            _passwordError != null ||
                            value.isEmpty) {
                          setState(() {
                            _passwordError = value.isEmpty
                                ? context.l10n.enterPassword
                                : (_isSignUp &&
                                      !meetsPasswordRequirement(value))
                                ? context.l10n.passwordMinLength
                                : null;
                          });
                        } else if (_isSignUp) {
                          setState(() {});
                        }
                      },
                    ),
                    if (_isSignUp && !_hideStrength && !_signupUnavailable)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: PasswordGuidance(password: _password.text),
                      )
                    else if (!_isSignUp)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(
                              OnboardingTheme.minimumTapTarget,
                              OnboardingTheme.minimumTapTarget,
                            ),
                          ),
                          onPressed: _busy
                              ? null
                              : () =>
                                    widget.onForgotPassword(_email.text.trim()),
                          child: Text(
                            context.l10n.forgotPassword,
                            style: const TextStyle(
                              color: OnboardingTheme.warmInk,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),
                    if (_formError != null) ...[
                      if (_isSignUp && _existingAccount)
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    '${_formError!}${_existingAccount ? "." : ""} ',
                              ),
                              TextSpan(
                                text: context.l10n.logIn,
                                style: const TextStyle(
                                  color: OnboardingTheme.error,
                                  decoration: TextDecoration.underline,
                                  decorationColor: OnboardingTheme.error,
                                ),
                                recognizer: _loginTap
                                  ..onTap = _busy
                                      ? null
                                      : () => widget.onExistingAccount(
                                          _email.text.trim(),
                                        ),
                              ),
                              const TextSpan(text: '.'),
                            ],
                          ),
                          key: const Key('existing-message'),
                          style: const TextStyle(color: OnboardingTheme.error),
                        )
                      else
                        Text(
                          _formError!,
                          key: const Key('email-auth-form-error'),
                          style: const TextStyle(color: OnboardingTheme.error),
                        ),
                      SizedBox(height: _isSignUp ? 24 : 8),
                    ],
                    BlabButton.onboarding(
                      label: _isSignUp
                          ? context.l10n.createAccount
                          : context.l10n.logIn,
                      onPressed: _submit,
                      loading: _busy,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
    return AndroidBackDestination(onBack: widget.onBack, child: screen);
  }
}
