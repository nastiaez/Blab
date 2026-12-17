import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/onboarding_tokens.dart';
import '../../app/design_tokens.dart';
import '../onboarding/widgets/onboarding_scaffold.dart';
import '../onboarding/widgets/onboarding_form_top_bar.dart';

class EmailCodeScreen extends StatefulWidget {
  const EmailCodeScreen({
    super.key,
    required this.email,
    required this.verify,
    required this.changeEmail,
    required this.resend,
  });
  final String email;
  final Future<void> Function(String) verify;
  final Future<void> Function() changeEmail, resend;
  @override
  State<EmailCodeScreen> createState() => _EmailCodeScreenState();
}

class _EmailCodeScreenState extends State<EmailCodeScreen> {
  String digits = '';
  final ctl = TextEditingController();
  bool busy = false;
  String? feedback;
  bool retryable = false;
  int wait = 0;
  Timer? timer;
  void cooldown() {
    wait = 60;
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (mounted) setState(() => wait--);
      if (wait <= 0) t.cancel();
    });
  }

  @override
  void initState() {
    super.initState();
    cooldown();
  }

  @override
  void dispose() {
    timer?.cancel();
    ctl.dispose();
    super.dispose();
  }

  Future<void> check(String code) async {
    if (busy) return;
    setState(() {
      busy = true;
      retryable = false;
      feedback = context.l10n.codeVerifying;
    });
    try {
      await widget.verify(code);
    } catch (e) {
      if (mounted) {
        setState(() {
          final invalid =
              e is AuthException &&
              (e.code == 'otp_expired' || e.code == 'otp_disabled');
          feedback = invalid
              ? context.l10n.codeInvalid
              : context.l10n.somethingWentWrong;
          retryable = !invalid;
          if (invalid) {
            ctl.clear();
            digits = '';
          }
        });
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> send() async {
    if (busy || wait > 0) return;
    setState(() => busy = true);
    try {
      await widget.resend();
      if (mounted) {
        setState(() {
          feedback = context.l10n.emailSent;
          cooldown();
        });
      }
    } catch (_) {
      if (mounted) setState(() => feedback = context.l10n.somethingWentWrong);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    body: Column(
      children: [
        OnboardingFormTopBar(
          title: '',
          onBack: () {
            if (!busy) widget.changeEmail();
          },
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: OnboardingTheme.horizontalGutter,
            ),
            children: [
              const SizedBox(height: 18),
              Text(
                context.l10n.enterSignupCode,
                style: OnboardingTheme.headline,
              ),
              const SizedBox(height: 12),
              Text(
                context.l10n.signupCodeSentTo,
                style: TextStyle(
                  color: BlabColors.textMuted,
                  fontSize: 14,
                  height: 1.35,
                ),
              ),
              Text(
                widget.email,
                style: const TextStyle(
                  color: OnboardingTheme.ink,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 28),
              Stack(
                children: [
                  ExcludeSemantics(
                    child: Row(
                      children: [
                        for (var i = 0; i < 6; i++) ...[
                          if (i > 0) SizedBox(width: i == 3 ? 14 : 6),
                          Expanded(
                            child: Container(
                              height: 56,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: OnboardingTheme.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: i == digits.length
                                      ? OnboardingTheme.action
                                      : OnboardingTheme.line,
                                  width: i == digits.length ? 2 : 1,
                                ),
                              ),
                              child: i == digits.length
                                  ? Container(
                                      width: 2,
                                      height: 24,
                                      color: OnboardingTheme.ink,
                                    )
                                  : Text(
                                      i < digits.length ? digits[i] : '',
                                      style: OnboardingTheme.headline.copyWith(
                                        fontSize: 26,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Positioned.fill(
                    child: Semantics(
                      label: context.l10n.enterSignupCode,
                      child: Opacity(
                        opacity: 0.0,
                        alwaysIncludeSemantics: true,
                        child: TextField(
                          controller: ctl,
                          readOnly: busy,
                          autofocus: true,
                          keyboardType: TextInputType.number,
                          autofillHints: const [AutofillHints.oneTimeCode],
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(6),
                          ],
                          onChanged: (v) {
                            setState(() {
                              digits = v;
                              retryable = false;
                              feedback = null;
                            });
                            if (v.length == 6) check(v);
                          },
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (feedback != null)
                Text(feedback!, style: TextStyle(color: OnboardingTheme.ink)),
              if (retryable && digits.length == 6)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: busy ? null : () => check(digits),
                    child: Text(context.l10n.retry),
                  ),
                ),
              Wrap(
                spacing: 24,
                children: [
                  for (final action in [
                    (
                      wait > 0
                          ? context.l10n.sendAgainIn(wait)
                          : context.l10n.resendSignupCode,
                      wait > 0 ? null : send,
                    ),
                    (context.l10n.changeEmail, widget.changeEmail),
                  ])
                    TextButton(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      onPressed: busy ? null : action.$2,
                      child: Text(
                        action.$1,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: action.$2 == null || busy
                              ? BlabColors.textMuted
                              : BlabColors.brand,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
