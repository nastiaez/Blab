import 'package:flutter/material.dart';
import '../../../app/theme.dart';
import '../../../app/onboarding_tokens.dart';

class BlabAuthMethodButton extends StatelessWidget {
  const BlabAuthMethodButton.onboarding({
    super.key,
    required this.label,
    required this.leading,
    required this.onPressed,
    this.loading = false,
  }) : icon = null,
       intro = true;
  const BlabAuthMethodButton.account({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.icon,
  }) : loading = false,
       intro = false;
  final String label;
  final Widget? leading;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool loading, intro;
  @override
  Widget build(BuildContext context) =>
      intro ? _onboarding(context) : _account(context);
  Widget _onboarding(BuildContext context) {
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final iconSlot = loading
        ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : leading!;
    final text = Text(
      label,
      textAlign: largeText ? TextAlign.center : null,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    );
    final button = OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: OnboardingTheme.ink,
        backgroundColor: OnboardingTheme.surface,
        side: const BorderSide(color: OnboardingTheme.line),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(OnboardingTheme.controlRadius),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: largeText ? 12 : 0,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            heightFactor: largeText ? 1 : null,
            child: iconSlot,
          ),
          if (largeText)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 34),
              child: text,
            )
          else
            text,
        ],
      ),
    );
    return largeText
        ? ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: OnboardingTheme.controlHeight,
            ),
            child: button,
          )
        : SizedBox(height: OnboardingTheme.controlHeight, child: button);
  }

  Widget _account(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon:
            leading ??
            Icon(
              icon,
              size: 22,
              color: onPressed == null
                  ? BlabColors.disabledOnSurface
                  : BlabColors.textPrimary,
            ),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: onPressed == null
                ? BlabColors.disabledOnSurface
                : BlabColors.textPrimary,
          ),
        ),
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? BlabColors.selectedTint
                : BlabColors.chatSurface,
          ),
          side: const WidgetStatePropertyAll(
            BorderSide(color: BlabColors.chatDivider),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ),
    );
  }
}
