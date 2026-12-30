import 'package:shared_preferences/shared_preferences.dart';
import '../features/auth/email_code_screen.dart';
import '../shared/services/account_transition_gate.dart';
import '../shared/data/app_channel.dart';
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_messenger.dart';
import 'telegram_route.dart';
import 'email_change_feedback.dart';
import 'ui_workbench_screen.dart';

import '../features/auth/auth_screen.dart';
import '../features/auth/forgot_password_screen.dart';
import '../features/auth/forgot_password_sent_screen.dart';
import '../features/auth/reset_password_screen.dart';
import '../features/chat/chat_screen.dart';
import '../features/chat/translation_preferences_screen.dart';
import '../features/chats/chats_screen.dart';
import '../features/groups/create_group_screen.dart';
import '../features/groups/group_invite_screen.dart';
import '../features/invite/invite_continuation.dart';
import '../features/invite/invite_resolver_screen.dart';
import '../features/invite/new_chat_screen.dart';
import '../features/onboarding/auth/auth_method_screen.dart';
import '../features/onboarding/auth/email_auth_screen.dart';
import '../features/onboarding/auth/reset_link_invalid_screen.dart';
import '../features/onboarding/confirm_name_screen.dart';
import '../features/onboarding/language_you_understand_screen.dart';
import '../features/onboarding/learning_language_screen.dart';
import '../features/onboarding/state/language_draft.dart';
import '../features/onboarding/learn_in_context_screen.dart';
import '../features/onboarding/onboarding_bootstrap_screen.dart';
import '../features/onboarding/state/learning_audio.dart';
import '../features/onboarding/state/onboarding_destination.dart';
import '../features/onboarding/state/onboarding_destination_state.dart';
import '../features/onboarding/welcome_screen.dart';
import '../features/profile/change_email_screen.dart';
import '../features/profile/change_password_screen.dart';
import '../features/profile/delete_account_screen.dart';
import '../features/profile/edit_profile_screen.dart';
import '../features/profile/interface_language_screen.dart';
import '../features/profile/known_languages_screen.dart';
import '../features/profile/privacy_screen.dart';
import '../features/profile/notification_settings_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/profile/translation_language_screen.dart';
import '../features/share/share_image_screen.dart';
import '../l10n/l10n.dart';
import '../shared/data/legal_links.dart';
import '../shared/data/languages.dart';
import '../shared/data/signup_ai_consent.dart';
import '../shared/models/onboarding_stage.dart';
import '../shared/state/auth_state.dart';
import '../shared/state/interface_language.dart';
import '../shared/state/profile_state.dart';
import '../shared/state/chat_ai_consent.dart';
import '../shared/state/signup_ai_consent_intent.dart';
import '../shared/state/signup_ai_notice_consent.dart';
import '../shared/state/tester_ai_reentry.dart';
import '../shared/util/open_url.dart';
import 'dev_menu.dart';

const _publicPaths = <String>{
  if (kDebugMode) '/dev',
  '/bootstrap',
  '/onboarding/welcome',
  '/onboarding/learn',
  '/onboarding/context',
  '/onboarding/grammar',
  '/onboarding/learning-language',
  '/onboarding/understood-language',
  '/auth',
  '/auth/forgot',
  '/auth/forgot/sent',
  '/auth/reset',
  '/auth/reset-invalid',
  '/auth/email-changed',
  '/i',
  '/i-test',
  '/invite-channel-mismatch',
};

bool _isPublic(String location) {
  return _publicPaths.any(
    (p) =>
        location == p ||
        location.startsWith('$p?') ||
        location.startsWith('$p/'),
  );
}

Session? _currentSessionOrNull() {
  try {
    return Supabase.instance.client.auth.currentSession;
  } catch (_) {
    // Supabase not initialized (widget tests). Treat as signed out.
    return null;
  }
}

Stream<dynamic>? _authStreamOrNull() {
  try {
    return Supabase.instance.client.auth.onAuthStateChange;
  } catch (_) {
    return null;
  }
}

enum AuthCallbackRoute { none, passwordRecovery, emailChange }

enum AuthCallbackResolution {
  none,
  passwordRecovery,
  passwordRecoveryInvalid,
  emailChange,
}

typedef AuthCallbackExchange = Future<void> Function(Uri uri);

class AuthCallbackGuard {
  final Map<int, AuthCallbackResolution> _handled = {};

  Future<AuthCallbackResolution> resolve(
    Uri uri, {
    required AuthCallbackExchange exchange,
  }) async {
    final key = uri.toString().hashCode;
    final previous = _handled[key];
    if (previous != null) {
      // A reopened rejected link should explain the failure again, without
      // attempting to exchange its credentials a second time.
      return previous == AuthCallbackResolution.passwordRecoveryInvalid
          ? previous
          : AuthCallbackResolution.none;
    }
    _handled[key] = AuthCallbackResolution.none;
    final resolution = await resolveAuthCallbackUri(uri, exchange: exchange);
    _handled[key] = resolution;
    return resolution;
  }
}

AuthCallbackRoute classifyAuthCallbackUri(String location) {
  final uri = location.startsWith('${AppChannel.scheme}://')
      ? Uri.tryParse(location)
      : null;
  if (uri?.host != 'auth') return AuthCallbackRoute.none;
  return switch (uri?.path) {
    '/reset' => AuthCallbackRoute.passwordRecovery,
    '/email-changed' => AuthCallbackRoute.emailChange,
    _ => AuthCallbackRoute.none,
  };
}

Future<AuthCallbackResolution> resolveAuthCallbackUri(
  Uri uri, {
  required AuthCallbackExchange exchange,
}) async {
  final callback = classifyAuthCallbackUri(uri.toString());
  if (callback == AuthCallbackRoute.none) {
    return AuthCallbackResolution.none;
  }
  try {
    await exchange(uri);
  } catch (_) {
    return callback == AuthCallbackRoute.passwordRecovery
        ? AuthCallbackResolution.passwordRecoveryInvalid
        : AuthCallbackResolution.emailChange;
  }
  return callback == AuthCallbackRoute.passwordRecovery
      ? AuthCallbackResolution.passwordRecovery
      : AuthCallbackResolution.emailChange;
}

// All page pushes share the owner-selected motion; explicit tab pages stay still.
GoRoute _blabRoute({
  required String path,
  GoRouterWidgetBuilder? builder,
  GoRouterPageBuilder? pageBuilder,
  GoRouterRedirect? redirect,
  List<RouteBase> routes = const [],
}) => GoRoute(
  path: path,
  redirect: redirect,
  routes: routes,
  pageBuilder:
      pageBuilder ??
      (builder == null
          ? null
          : (context, state) => path.startsWith('/onboarding/')
                ? CustomTransitionPage<void>(
                    key: state.pageKey,
                    transitionDuration: const Duration(milliseconds: 240),
                    child: builder(context, state),
                    transitionsBuilder: (context, animation, _, child) {
                      if (MediaQuery.disableAnimationsOf(context)) return child;
                      return SlideTransition(
                        position: animation
                            .drive(CurveTween(curve: Curves.easeOutCubic))
                            .drive(
                              Tween<Offset>(
                                begin: Offset(
                                  state.extra == 'onboarding-back' ? -1 : 1,
                                  0,
                                ),
                                end: Offset.zero,
                              ),
                            ),
                        child: child,
                      );
                    },
                  )
                : TelegramPage<void>(
                    key: state.pageKey,
                    child: builder(context, state),
                  )),
);

final GoRouter blabRouter = _createBlabRouter(_currentSessionOrNull);

@visibleForTesting
GoRouter createBlabRouterForTest(Session? Function() currentSession) =>
    _createBlabRouter(currentSession);

GoRouter _createBlabRouter(Session? Function() currentSession) => GoRouter(
  initialLocation: '/bootstrap',
  observers: [appSnackRouteObserver],
  redirect: (context, state) async {
    final loc = state.matchedLocation;
    // Custom-scheme deep links land here as `blab://auth/...` because
    // Flutter feeds the full URI to go_router. Parse and bounce to the
    // matching path so the proper route + redirect handle the rest.
    if (loc.startsWith('${AppChannel.scheme}://')) {
      final uri = Uri.tryParse(loc);
      if (uri != null && uri.host.isNotEmpty) {
        return '/${uri.host}${uri.path}';
      }
    }
    final session = currentSession();
    final signedIn = session != null;
    if (loc == '/bootstrap' ||
        loc == '/auth/verify-email' ||
        loc == '/auth/finish-email-signup') {
      final prefs = await SharedPreferences.getInstance();
      final pending = prefs.getString(_pendingSignupKey);
      if (pending != null &&
          session != null &&
          session.user.email?.toLowerCase() == pending.toLowerCase() &&
          session.user.emailConfirmedAt != null) {
        if (loc != '/auth/finish-email-signup') {
          return '/auth/finish-email-signup';
        }
      } else if (pending != null && !signedIn) {
        if (loc != '/auth/verify-email') return '/auth/verify-email';
      } else {
        if (pending != null && signedIn) await prefs.remove(_pendingSignupKey);
        if (loc != '/bootstrap') {
          return signedIn ? '/bootstrap' : '/auth/signup/email';
        }
      }
    }
    if (!signedIn &&
        (loc == '/auth/signup' || loc.startsWith('/auth/signup/'))) {
      final draft = await LanguageDraftStore().guest();
      if (draft.learning == null) return '/onboarding/learning-language';
      if (draft.understood == null) return '/onboarding/understood-language';
    }
    if (!signedIn && !_isPublic(loc)) {
      return '/onboarding/welcome';
    }
    return null;
  },
  errorBuilder: (context, state) {
    // Custom-scheme deep-link URIs (e.g. `blab://auth/email-changed#
    // access_token=...&type=email_change`) land here because go_router
    // can't match the full URI to any route. Consume the tokens with
    // Supabase so the session reflects the new email, then bounce home.
    // BlabApp compares the authenticated account before and after refresh;
    // the route alone is not proof that an email change succeeded.
    final loc = state.matchedLocation;
    final callbackUri = loc.startsWith('${AppChannel.scheme}://')
        ? Uri.tryParse(loc)
        : null;
    final callback = classifyAuthCallbackUri(loc);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (callback == AuthCallbackRoute.passwordRecovery &&
          callbackUri != null) {
        try {
          await AccountTransitionGate.run(
            () => Supabase.instance.client.auth.getSessionFromUrl(
              callbackUri,
              storeSession: true,
            ),
          );
          blabRouter.go('/auth/reset');
        } catch (_) {
          blabRouter.go('/auth/reset-invalid');
        }
        return;
      }
      if (callback == AuthCallbackRoute.emailChange && callbackUri != null) {
        try {
          await AccountTransitionGate.run(
            () => Supabase.instance.client.auth.getSessionFromUrl(
              callbackUri,
              storeSession: true,
            ),
          );
        } catch (_) {
          // supabase_flutter may have already consumed the link.
        }
        // Force a user refresh so the in-app email shows the new value.
        try {
          await Supabase.instance.client.auth.refreshSession();
        } catch (_) {}
      }
      final signedIn = currentSession() != null;
      blabRouter.go(
        callback == AuthCallbackRoute.emailChange
            ? confirmedEmailChangeDestination(signedIn: signedIn)
            : signedIn
            ? '/bootstrap'
            : '/onboarding/welcome',
      );
    });
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  },
  refreshListenable: _AuthRefresh(_authStreamOrNull()),
  routes: <RouteBase>[
    if (kDebugMode) ...[
      _blabRoute(path: '/dev', builder: (context, state) => const DevMenu()),
      _blabRoute(
        path: '/dev/invite/:state',
        builder: (context, state) => InviteReviewFixture(
          state: state.pathParameters['state'] ?? 'not-found',
        ),
      ),
      _blabRoute(
        path: '/dev/workbench',
        builder: (context, state) => const UiWorkbenchScreen(),
      ),
    ],
    _blabRoute(
      path: '/bootstrap',
      builder: (context, state) => OnboardingBootstrapScreen(
        onResolved: (destination) =>
            _openOnboardingDestination(context, destination),
      ),
    ),
    if (kRequireSignupAiConsent)
      _blabRoute(
        path: kRequiredAiPermissionLocation,
        builder: (_, _) => const _RequiredAiPermissionRoute(),
      ),
    _blabRoute(
      path: '/onboarding/welcome',
      builder: (context, state) => Consumer(
        builder: (context, ref, _) {
          final locale = ref.watch(interfaceLanguageProvider);
          return WelcomeScreen(
            interfaceLanguageCode: locale.code,
            onContinue: () => context.go('/onboarding/learn'),
            onChangeInterfaceLanguage: (code) => ref
                .read(interfaceLanguageProvider.notifier)
                .set(interfaceLanguageForCode(code)),
          );
        },
      ),
    ),
    _blabRoute(
      path: '/onboarding/learn',
      builder: (context, state) => Consumer(
        builder: (context, ref, _) {
          final locale = ref.watch(interfaceLanguageProvider);
          final audio = ref.watch(learningAudioProvider);
          return LearnInContextScreen(
            interfaceLanguageCode: locale.code,
            onBack: () =>
                context.go('/onboarding/welcome', extra: 'onboarding-back'),
            onContinue: () => context.go('/onboarding/context'),
            // Bypass all demos via the established resolver; keep preferences.
            onSkip: () => _completeLearningIntro(context, ref),
            onChangeInterfaceLanguage: (code) => ref
                .read(interfaceLanguageProvider.notifier)
                .set(interfaceLanguageForCode(code)),
            onPlayAudio: audio.speakExquisite,
            onStopAudio: audio.stop,
          );
        },
      ),
    ),
    _blabRoute(
      path: '/onboarding/context',
      builder: (context, state) => Consumer(
        builder: (context, ref, _) {
          final locale = ref.watch(interfaceLanguageProvider);
          final audio = ref.watch(learningAudioProvider);
          return LearnInContextScreen(
            demoStep: 2,
            interfaceLanguageCode: locale.code,
            onBack: () =>
                context.go('/onboarding/learn', extra: 'onboarding-back'),
            onContinue: () => context.go('/onboarding/grammar'),
            onSkip: () => _completeLearningIntro(context, ref),
            onChangeInterfaceLanguage: (code) => ref
                .read(interfaceLanguageProvider.notifier)
                .set(interfaceLanguageForCode(code)),
            onPlayAudio: audio.speakExquisite,
            onStopAudio: audio.stop,
          );
        },
      ),
    ),
    _blabRoute(
      path: '/onboarding/grammar',
      builder: (context, state) => Consumer(
        builder: (context, ref, _) {
          final locale = ref.watch(interfaceLanguageProvider);
          final audio = ref.watch(learningAudioProvider);
          return LearnInContextScreen(
            demoStep: 3,
            interfaceLanguageCode: locale.code,
            onBack: () =>
                context.go('/onboarding/context', extra: 'onboarding-back'),
            onContinue: () => _completeLearningIntro(context, ref),
            onSkip: () => _completeLearningIntro(context, ref),
            onChangeInterfaceLanguage: (code) => ref
                .read(interfaceLanguageProvider.notifier)
                .set(interfaceLanguageForCode(code)),
            onPlayAudio: audio.speakExquisite,
            onStopAudio: audio.stop,
          );
        },
      ),
    ),
    _blabRoute(
      path: '/onboarding/learning-language',
      builder: (context, state) => const _GuestLanguageRoute(learning: true),
    ),
    _blabRoute(
      path: '/onboarding/understood-language',
      builder: (context, state) => const _GuestLanguageRoute(learning: false),
    ),
    _blabRoute(
      path: '/auth/signup',
      builder: (context, state) =>
          _authMethodRoute(context: context, mode: AuthMode.signUp),
    ),
    _blabRoute(
      path: '/auth/login',
      builder: (context, state) => _authMethodRoute(
        context: context,
        mode: AuthMode.logIn,
        fromTesterReentry: state.uri.queryParameters['ai-reentry'] == '1',
        freshAccountRefused:
            state.uri.queryParameters['new-account-refused'] == '1',
      ),
    ),
    _blabRoute(
      path: '/auth/finish-email-signup',
      builder: (_, _) => const _FinishSignup(),
    ),
    _blabRoute(
      path: '/auth/verify-email',
      builder: (context, state) => FutureBuilder<SharedPreferences>(
        future: SharedPreferences.getInstance(),
        builder: (context, snapshot) {
          final prefs = snapshot.data;
          final email = prefs?.getString(_pendingSignupKey);
          if (email == null || prefs == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return EmailCodeScreen(
            email: email,
            verify: (code) async {
              final result = await AccountTransitionGate.run(
                () => Supabase.instance.client.auth.verifyOTP(
                  email: email,
                  token: code,
                  type: OtpType.signup,
                ),
              );
              if (result.session == null) {
                throw StateError('Missing verified session');
              }
              if (context.mounted) context.go('/auth/finish-email-signup');
            },
            resend: () async {
              await Supabase.instance.client.auth.resend(
                type: OtpType.signup,
                email: email,
              );
            },
            changeEmail: () async {
              await prefs.remove(_pendingSignupKey);
              if (context.mounted) {
                context.go(
                  Uri(
                    path: '/auth/signup/email',
                    queryParameters: {'email': email},
                  ).toString(),
                );
              }
            },
          );
        },
      ),
    ),
    _blabRoute(
      path: '/auth/signup/email',
      redirect: (context, state) {
        if (!kRequireSignupAiConsent) return null;
        final accepted = ProviderScope.containerOf(
          context,
          listen: false,
        ).read(signupAiConsentIntentProvider).accepted;
        return accepted ? null : '/auth/signup';
      },
      builder: (context, state) => _emailAuthRoute(
        context: context,
        state: state,
        mode: AuthMode.signUp,
      ),
    ),
    _blabRoute(
      path: '/auth/login/email',
      builder: (context, state) =>
          _emailAuthRoute(context: context, state: state, mode: AuthMode.logIn),
    ),
    _blabRoute(
      path: '/onboarding/name',
      builder: (context, state) => const _ConfirmNameRoute(),
    ),
    _blabRoute(
      path: '/onboarding/language',
      builder: (context, state) => const _LanguageSetupRoute(),
    ),
    _blabRoute(
      path: '/auth',
      redirect: (_, state) => !kRequireSignupAiConsent
          ? null
          : state.uri.queryParameters['mode'] == 'login'
          ? '/auth/login'
          : '/auth/signup',
      builder: (context, state) {
        final q = state.uri.queryParameters;
        final mode = q['mode'] == 'login' ? AuthMode.logIn : AuthMode.signUp;
        final continuation = InviteContinuation.fromQuery(q);
        return AuthScreen(
          initialMode: mode,
          inviterName: continuation.inviterName,
          learnCode: continuation.learningLanguage,
          inviteToken: continuation.token,
        );
      },
    ),
    _blabRoute(
      path: '/auth/forgot',
      builder: (context, state) => ForgotPasswordScreen(
        prefilledEmail: state.uri.queryParameters['email'],
      ),
    ),
    _blabRoute(
      path: '/auth/forgot/sent',
      builder: (context, state) => ForgotPasswordSentScreen(
        email: state.uri.queryParameters['email'] ?? '',
      ),
    ),
    _blabRoute(
      path: '/auth/reset',
      builder: (context, state) => const ResetPasswordScreen(),
    ),
    _blabRoute(
      path: '/auth/reset-invalid',
      builder: (context, state) => ResetLinkInvalidScreen(
        onRequestNewLink: () => context.go('/auth/forgot'),
        onBackToLogin: () => context.go('/auth/login'),
      ),
    ),
    // Deep-link landing for email-change confirmation. supabase_flutter
    // consumes the tokens before this builds. The authenticated user change,
    // not visiting this route, owns the success acknowledgement.
    _blabRoute(
      path: '/auth/email-changed',
      redirect: (context, state) {
        final signedIn = currentSession() != null;
        return confirmedEmailChangeDestination(signedIn: signedIn);
      },
    ),
    _blabRoute(
      path: '/chats',
      pageBuilder: (context, state) => NoTransitionPage<void>(
        key: state.pageKey,
        child: const _OnboardingGuard(child: ChatsScreen()),
      ),
    ),
    _blabRoute(
      path: '/chats/new',
      builder: (context, state) => _OnboardingGuard(
        child: NewChatScreen(initialToken: state.uri.queryParameters['token']),
      ),
    ),
    _blabRoute(
      path: '/groups/new',
      builder: (context, state) =>
          const _OnboardingGuard(child: CreateGroupScreen()),
    ),
    _blabRoute(
      path: '/group/:id/invite',
      builder: (context, state) => _OnboardingGuard(
        child: GroupInviteScreen(
          chatId: state.pathParameters['id'] ?? '',
          initialToken: state.uri.queryParameters['token'],
        ),
      ),
    ),
    _blabRoute(
      path: '/group-invite/:token',
      builder: (context, state) {
        final page = GroupJoinScreen(
          token: state.pathParameters['token'] ?? '',
        );
        return kRequireSignupAiConsent ? _OnboardingGuard(child: page) : page;
      },
    ),
    _blabRoute(
      path: '/chats/empty',
      builder: (context, state) =>
          const _OnboardingGuard(child: ChatsScreen(preview: true)),
    ),
    _blabRoute(
      path: '/share/image',
      builder: (context, state) =>
          const _OnboardingGuard(child: ShareImageScreen()),
    ),
    _blabRoute(
      path: '/',
      pageBuilder: (context, state) => NoTransitionPage<void>(
        key: state.pageKey,
        child: const _OnboardingGuard(child: ChatsScreen()),
      ),
      routes: [
        _blabRoute(
          path: 'chat',
          pageBuilder: (context, state) => TelegramPage<void>(
            key: state.pageKey,
            child: const _OnboardingGuard(child: ChatScreen(chatId: 'aswin')),
          ),
        ),
        _blabRoute(
          path: 'chat/:id',
          pageBuilder: (context, state) => TelegramPage<void>(
            key: state.pageKey,
            child: _OnboardingGuard(
              child: ChatScreen(chatId: state.pathParameters['id'] ?? 'aswin'),
            ),
          ),
        ),
        _blabRoute(
          path: 'chat/:id/translation-preferences',
          builder: (context, state) => _OnboardingGuard(
            child: TranslationPreferencesScreen(
              chatId: state.pathParameters['id'],
              partnerName: state.uri.queryParameters['name'],
              initialSubjectIsViewer:
                  switch (state.uri.queryParameters['subject']) {
                    'viewer' => true,
                    'partner' => false,
                    _ => null,
                  },
            ),
          ),
        ),
      ],
    ),
    _blabRoute(
      path: '/invite-channel-mismatch',
      builder: (context, state) => const InviteChannelMismatchScreen(),
    ),
    _blabRoute(
      path: '/i-test/:token',
      builder: (context, state) => AppChannel.isTest
          ? InviteResolverScreen(
              token: state.pathParameters['token'] ?? '',
              returnToChats: state.uri.queryParameters['entry'] == 'chats',
            )
          : const InviteChannelMismatchScreen(),
    ),
    _blabRoute(
      path: '/i/:token',
      builder: (context, state) => InviteResolverScreen(
        token: state.pathParameters['token'] ?? '',
        returnToChats: state.uri.queryParameters['entry'] == 'chats',
      ),
    ),
    _blabRoute(
      path: '/profile',
      pageBuilder: (context, state) => NoTransitionPage<void>(
        key: state.pageKey,
        child: const _OnboardingGuard(child: ProfileScreen()),
      ),
      routes: [
        _blabRoute(
          path: 'edit',
          builder: (context, state) =>
              const _OnboardingGuard(child: EditProfileScreen()),
        ),
        _blabRoute(
          path: 'translation-preferences',
          builder: (context, state) =>
              const _OnboardingGuard(child: TranslationPreferencesScreen()),
        ),
        _blabRoute(
          path: 'password',
          builder: (context, state) =>
              const _OnboardingGuard(child: ChangePasswordScreen()),
        ),
        _blabRoute(
          path: 'email',
          builder: (context, state) =>
              const _OnboardingGuard(child: ChangeEmailScreen()),
        ),
        _blabRoute(
          path: 'privacy',
          builder: (context, state) =>
              const _OnboardingGuard(child: PrivacyScreen()),
        ),
        _blabRoute(
          path: 'notifications',
          builder: (context, state) =>
              const _OnboardingGuard(child: NotificationSettingsScreen()),
        ),
        _blabRoute(
          path: 'interface-language',
          builder: (context, state) =>
              const _OnboardingGuard(child: InterfaceLanguageScreen()),
        ),
        _blabRoute(
          path: 'known-languages',
          builder: (context, state) =>
              const _OnboardingGuard(child: KnownLanguagesScreen()),
        ),
        _blabRoute(
          path: 'translation-language',
          builder: (context, state) =>
              const _OnboardingGuard(child: TranslationLanguageScreen()),
        ),
        _blabRoute(
          path: 'delete-account',
          builder: (context, state) =>
              const _OnboardingGuard(child: DeleteAccountScreen()),
        ),
      ],
    ),
  ],
);

Future<void> _openOnboardingDestination(
  BuildContext context,
  OnboardingDestination destination,
) async {
  final location = switch (destination) {
    OnboardingDestination.legacyAuth => '/auth',
    OnboardingDestination.testerAiLogin => '/auth/login?ai-reentry=1',
    OnboardingDestination.requiredAiPermission => kRequiredAiPermissionLocation,
    OnboardingDestination.welcome => '/onboarding/welcome',
    OnboardingDestination.confirmName => '/onboarding/name',
    OnboardingDestination.language => '/onboarding/language',
    OnboardingDestination.chats => '/chats',
    OnboardingDestination.resetPassword => '/auth/reset',
    OnboardingDestination.resetLinkExpired => '/auth/reset-invalid',
    OnboardingDestination.emailChange => '/auth/email-changed',
    OnboardingDestination.bootstrap || OnboardingDestination.retry => null,
    OnboardingDestination.pendingInvite => null,
  };
  if (destination == OnboardingDestination.chats ||
      destination == OnboardingDestination.pendingInvite) {
    ProviderScope.containerOf(context).invalidate(currentProfileProvider);
  }
  if (destination == OnboardingDestination.pendingInvite) {
    final token = await loadPendingInvite();
    if (!context.mounted) return;
    context.go(
      token == null
          ? '/chats'
          : InviteContinuation(token: token).postAuthResolverLocation,
    );
    return;
  }
  if (location != null && context.mounted) context.go(location);
}

Future<void> _completeLearningIntro(BuildContext context, WidgetRef ref) async {
  if (context.mounted) context.go('/onboarding/learning-language');
}

Future<void> _bindGuestLanguageChoices(
  User? user, {
  bool emailSignup = false,
}) async {
  await LanguageDraftStore().bindNewAccount(
    userId: user?.id,
    isNewAccount:
        user != null &&
        (emailSignup ||
            isNewAuthAccount(
              createdAt: user.createdAt,
              lastSignInAt: user.lastSignInAt,
            )),
  );
}

class _GuestLanguageRoute extends ConsumerWidget {
  const _GuestLanguageRoute({required this.learning});
  final bool learning;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(languageDraftProvider)
        .when(
          loading: () => const _ProfileLoadingScreen(),
          error: (_, _) => _ProfileLoadingScreen(
            error: true,
            onRetry: () => ref.invalidate(languageDraftProvider),
          ),
          data: (draft) {
            Future<void> save(String code) => ref
                .read(languageDraftProvider.notifier)
                .choose(
                  learning: learning ? code : null,
                  understood: learning ? null : code,
                );
            void selection(String code) {
              unawaited(save(code).catchError((Object _) {}));
            }

            void back() => context.go(
              learning
                  ? '/onboarding/grammar'
                  : '/onboarding/learning-language',
              extra: 'onboarding-back',
            );
            void next() {
              if (learning) {
                context.go('/onboarding/understood-language');
                return;
              }
              if (draft.learning == null) {
                context.go('/onboarding/learning-language');
                return;
              }
              if (ref.read(supabaseAuthServiceProvider).currentSession ==
                  null) {
                context.go('/auth/signup');
              } else {
                unawaited(_acknowledgeIntroAndResolve(context, ref));
              }
            }

            return learning
                ? LearningLanguageScreen(
                    initialLanguageCode: draft.learning,
                    onBack: back,
                    onComplete: next,
                    onConfirm: save,
                    onSelectionChanged: selection,
                  )
                : LanguageYouUnderstandScreen(
                    initialLanguageCode: draft.understood,
                    onBack: back,
                    onComplete: next,
                    onConfirm: (code) async {
                      final auth = ref.read(supabaseAuthServiceProvider);
                      final userId = auth.currentUser?.id;
                      final store = ref.read(languageDraftStoreProvider);
                      await save(code);
                      if (userId == null) return;
                      if (auth.currentUser?.id != userId) {
                        throw StateError('account_changed');
                      }
                      await store.bindSelectedLanguages(
                        userId,
                        LanguageDraft(
                          learning: draft.learning,
                          understood: code,
                        ),
                      );
                      if (auth.currentUser?.id != userId) {
                        throw StateError('account_changed');
                      }
                    },
                    onSelectionChanged: selection,
                  );
          },
        );
  }
}

Future<void> _acknowledgeIntroAndResolve(
  BuildContext context,
  WidgetRef ref,
) async {
  try {
    await ref.read(profileServiceProvider).acknowledgeOnboarding();
  } catch (_) {
    // Failing closed is intentional: bootstrap replays the introduction.
  }
  ref.invalidate(currentProfileProvider);
  ref.invalidate(onboardingDestinationProvider);
  if (context.mounted) context.go('/bootstrap');
}

/// Drops a pending sign-up acceptance when the account picker is cancelled or
/// fails, so a later sign-in can never inherit it.
void _discardSignupAiConsent(WidgetRef ref) {
  if (!kRequireSignupAiConsent) return;
  ref.read(signupAiConsentIntentProvider).clear();
}

/// Binds a sign-up acceptance to the account that just signed in. Never
/// readable from the outside: the intent is consumed here or not at all.
Future<void> _bindSignupAiConsent(WidgetRef ref) async {
  if (!kRequireSignupAiConsent) return;
  final intent = ref.read(signupAiConsentIntentProvider);
  final userId = ref.read(supabaseAuthServiceProvider).currentUser?.id;
  if (userId == null) {
    intent.clear();
    return;
  }
  final container = ProviderScope.containerOf(ref.context, listen: false);
  await bindSignupAiConsent(
    intent: intent,
    consent: ref.read(chatAiConsentServiceProvider),
    notice: ref.read(signupAiNoticeServiceProvider),
    userId: userId,
  );
  container.invalidate(chatAiConsentProvider);
}

Future<void> _bindTesterAiReentry(ProviderContainer container) async {
  final user = container.read(supabaseAuthServiceProvider).currentUser;
  await container
      .read(testerAiReentryProvider)
      .bind(
        authenticatedUserId: user?.id,
        markedTester: user?.appMetadata[testerAiReentryMarker] == true,
        save: (id) => container
            .read(signupAiNoticeServiceProvider)
            .accept(
              id,
              noticeVersion: kSignupAiNoticeVersion,
              includeTranslation: false,
            ),
      );
  container.invalidate(chatAiConsentProvider);
}

Future<void> _continueWithGoogle(
  BuildContext context,
  WidgetRef ref, {
  required bool testerReentry,
  required AuthMode mode,
}) async {
  final container = ProviderScope.containerOf(context);
  try {
    await ref.read(socialAuthActionProvider)('google');
  } catch (_) {
    _discardSignupAiConsent(ref);
    if (testerReentry) container.read(testerAiReentryProvider).discardChoice();
    rethrow;
  }
  if (!testerReentry && await _refuseFreshSocialAccount(ref, mode)) {
    return;
  }
  if (testerReentry) {
    await _bindTesterAiReentry(container);
  } else {
    await _bindSignupAiConsent(ref);
  }
  if (!context.mounted) return;
  final user = ref.read(supabaseAuthServiceProvider).currentUser;
  await queueGuestInterfaceLanguageSync(
    isNewAccount:
        user != null &&
        isNewAuthAccount(
          createdAt: user.createdAt,
          lastSignInAt: user.lastSignInAt,
        ),
    userId: user?.id,
  );
  await _bindGuestLanguageChoices(user);
  ref.invalidate(languageDraftProvider);
  if (context.mounted) {
    await _acknowledgeIntroAndResolve(context, ref);
  }
}

/// Log in must never create an account: every account is created through
/// sign-up with the required AI agreement accepted. A social sign-in that
/// produced a brand-new identity is signed out again and reported as an
/// error. An existing account without the agreement keeps the ordinary
/// required-agreement route.
Future<bool> _refuseFreshSocialAccount(WidgetRef ref, AuthMode mode) async {
  if (mode != AuthMode.logIn || !kRequireSignupAiConsent) return false;
  final auth = ref.read(supabaseAuthServiceProvider);
  final user = auth.currentUser;
  if (user == null ||
      !isNewAuthAccount(
        createdAt: user.createdAt,
        lastSignInAt: user.lastSignInAt,
      )) {
    return false;
  }
  // An account that already holds the current agreement was created through
  // sign-up as intended, even if it signs in again immediately.
  try {
    final receipt = await ref
        .read(chatAiConsentServiceProvider)
        .read(user.id);
    if (receipt.acceptedAllChatAgreement) return false;
  } catch (_) {
    // Unconfirmed permission is treated as no agreement for a brand-new
    // identity, so Log in still cannot be a way around sign-up.
  }
  _discardSignupAiConsent(ref);
  await auth.signOut();
  blabRouter.go('/auth/login?new-account-refused=1');
  return true;
}

Widget _authMethodRoute({
  required BuildContext context,
  required AuthMode mode,
  bool fromTesterReentry = false,
  bool freshAccountRefused = false,
}) {
  return Consumer(
    builder: (context, ref, _) {
      final locale = ref.watch(interfaceLanguageProvider);
      final reentry = ref.read(testerAiReentryProvider);
      final testerReentry =
          kRequireSignupAiConsent &&
          testerAiReentryEnabled &&
          fromTesterReentry &&
          reentry.needsLogin;
      if (mode == AuthMode.logIn) {
        ref.read(signupAiConsentIntentProvider).clear();
      }
      return AuthMethodScreen(
        key: ValueKey((mode, testerReentry, freshAccountRefused)),
        freshAccountRefused: mode == AuthMode.logIn && freshAccountRefused,
        testerReentry: testerReentry,
        onTesterAiContinue: testerReentry ? reentry.choose : null,
        mode: mode,
        interfaceLanguageCode: locale.code,
        aiConsentRequired: kRequireSignupAiConsent,
        onAiConsentChanged: (accepted) {
          if (!kRequireSignupAiConsent) return;
          final intent = ref.read(signupAiConsentIntentProvider);
          if (accepted) {
            intent.record();
          } else {
            intent.clear();
          }
        },
        onBack: () {
          reentry.discardChoice();
          context.go(
            testerReentry
                ? '/onboarding/welcome'
                : '/onboarding/understood-language',
            extra: 'onboarding-back',
          );
        },
        onGoogle: () => _continueWithGoogle(
          context,
          ref,
          testerReentry: testerReentry,
          mode: mode,
        ),
        onApple: () async {
          final container = ProviderScope.containerOf(context);
          try {
            await ref.read(socialAuthActionProvider)('apple');
          } catch (_) {
            _discardSignupAiConsent(ref);
            if (testerReentry) reentry.discardChoice();
            rethrow;
          }
          if (!testerReentry &&
              await _refuseFreshSocialAccount(ref, mode)) {
            return;
          }
          if (testerReentry) {
            await _bindTesterAiReentry(container);
          } else {
            await _bindSignupAiConsent(ref);
          }
          if (!context.mounted) return;
          final user = ref.read(supabaseAuthServiceProvider).currentUser;
          await queueGuestInterfaceLanguageSync(
            isNewAccount:
                user != null &&
                isNewAuthAccount(
                  createdAt: user.createdAt,
                  lastSignInAt: user.lastSignInAt,
                ),
            userId: user?.id,
          );
          await _bindGuestLanguageChoices(user);
          ref.invalidate(languageDraftProvider);
          if (context.mounted) {
            await _acknowledgeIntroAndResolve(context, ref);
          }
        },
        onEmail: () => context.go(
          mode == AuthMode.signUp
              ? '/auth/signup/email'
              : testerReentry
              ? '/auth/login/email?ai-reentry=1'
              : '/auth/login/email',
        ),
        onSwitchMode: () {
          reentry.discardChoice();
          context.go(mode == AuthMode.signUp ? '/auth/login' : '/auth/signup');
        },
        onChangeInterfaceLanguage: (code) => ref
            .read(interfaceLanguageProvider.notifier)
            .set(interfaceLanguageForCode(code)),
        onTerms: () => openExternalUrl(kTermsUrl),
        onPrivacy: () => openExternalUrl(kPrivacyPolicyUrl),
        onAiDetails: () => openExternalUrl(kAiProcessingPolicyUrl),
      );
    },
  );
}

const _pendingSignupKey = 'pending_email_signup_v1';

class _FinishSignup extends StatefulWidget {
  const _FinishSignup();
  @override
  State<_FinishSignup> createState() => _FinishSignupState();
}

class _FinishSignupState extends State<_FinishSignup> {
  bool failed = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) finish();
    });
  }

  Future<void> finish() async {
    setState(() => failed = false);
    try {
      await _finishEmailAuth(context, AuthMode.signUp, pending: true);
    } catch (_) {
      if (mounted) setState(() => failed = true);
    }
  }

  @override
  Widget build(BuildContext context) =>
      _ProfileLoadingScreen(error: failed, onRetry: finish);
}

Future<void> _finishEmailAuth(
  BuildContext context,
  AuthMode mode, {
  bool pending = false,
  bool testerReentry = false,
}) async {
  final container = ProviderScope.containerOf(context);
  if (mode == AuthMode.signUp) {
    await bindSignupAiConsentForContainer(container);
    if (kRequireSignupAiConsent) container.invalidate(chatAiConsentProvider);
  } else if (kRequireSignupAiConsent) {
    container.read(signupAiConsentIntentProvider).clear();
    if (testerReentry) {
      await _bindTesterAiReentry(container);
    } else {
      container.read(testerAiReentryProvider).discardChoice();
    }
  }
  await queueGuestInterfaceLanguageSync(
    isNewAccount: mode == AuthMode.signUp,
    userId: container.read(supabaseAuthServiceProvider).currentUser?.id,
  );
  await _bindGuestLanguageChoices(
    container.read(supabaseAuthServiceProvider).currentUser,
    emailSignup: mode == AuthMode.signUp,
  );
  container.invalidate(languageDraftProvider);
  try {
    await container.read(profileServiceProvider).acknowledgeOnboarding();
  } catch (_) {
    if (pending) rethrow; // Retry setup rather than replaying the introduction.
  }
  container.invalidate(currentProfileProvider);
  container.invalidate(onboardingDestinationProvider);
  if (pending) {
    await (await SharedPreferences.getInstance()).remove(_pendingSignupKey);
  }
  if (context.mounted) context.go('/bootstrap');
}

Widget _emailAuthRoute({
  required BuildContext context,
  required GoRouterState state,
  required AuthMode mode,
}) {
  final testerReentry =
      kRequireSignupAiConsent &&
      testerAiReentryEnabled &&
      mode == AuthMode.logIn &&
      state.uri.queryParameters['ai-reentry'] == '1';
  return Consumer(
    builder: (context, ref, _) => EmailAuthScreen(
      mode: mode,
      initialEmail: state.uri.queryParameters['email'],
      onBack: () {
        ref.read(testerAiReentryProvider).discardChoice();
        context.go(
          mode == AuthMode.signUp
              ? '/auth/signup'
              : testerReentry
              ? '/auth/login?ai-reentry=1'
              : '/auth/login',
        );
      },
      onPendingSignup: mode != AuthMode.signUp
          ? null
          : (email) async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString(_pendingSignupKey, email);
              if (context.mounted) {
                context.go('/auth/verify-email', extra: email);
              }
            },
      onAuthenticated: () =>
          _finishEmailAuth(context, mode, testerReentry: testerReentry),
      onForgotPassword: (email) async {
        // If they use the recovery link instead, the next successful login
        // must present the unchecked choice again.
        ref.read(testerAiReentryProvider).discardChoice();
        if (testerReentry) {
          context.go(
            Uri(
              path: '/auth/forgot',
              queryParameters: {if (email.isNotEmpty) 'email': email},
            ).toString(),
          );
          return;
        }
        await context.push(
          Uri(
            path: '/auth/forgot',
            queryParameters: {if (email.isNotEmpty) 'email': email},
          ).toString(),
        );
      },
      onExistingAccount: (_) => context.go('/auth/login'),
    ),
  );
}

class _ConfirmNameRoute extends ConsumerWidget {
  const _ConfirmNameRoute();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(currentProfileProvider);
    return profile.when(
      data: (value) {
        final user = ref.read(supabaseAuthServiceProvider).currentUser;
        final metadata = user?.userMetadata;
        final blankEmailName = metadata?['onboarding_name_blank'] == true;
        final providerName =
            metadata?['full_name']?.toString() ?? metadata?['name']?.toString();
        return ConfirmNameScreen(
          initialName: onboardingNameSuggestion(
            savedDisplayName: value.displayName,
            providerDisplayName: providerName,
            startBlank:
                blankEmailName && value.onboardingStage == OnboardingStage.name,
          ),
          onBack: () =>
              context.go('/onboarding/learn', extra: 'onboarding-back'),
          onComplete: () {
            context.go('/bootstrap');
            ref.invalidate(currentProfileProvider);
            ref.invalidate(onboardingDestinationProvider);
          },
        );
      },
      loading: () => const _ProfileLoadingScreen(),
      error: (_, _) => _ProfileLoadingScreen(
        error: true,
        onRetry: () => ref.invalidate(currentProfileProvider),
      ),
    );
  }
}

class _LanguageSetupRoute extends ConsumerWidget {
  const _LanguageSetupRoute();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(currentProfileProvider);
    return profile.when(
      data: (value) => LanguageYouUnderstandScreen(
        initialLanguageCode: value.hasExplicitTranslationLanguage
            ? value.primaryKnownLanguage
            : null,
        onBack: () => context.go('/onboarding/name', extra: 'onboarding-back'),
        onComplete: () {
          ref.invalidate(onboardingDestinationProvider);
          context.go('/bootstrap');
        },
      ),
      loading: () => const _ProfileLoadingScreen(),
      error: (_, _) => _ProfileLoadingScreen(
        error: true,
        onRetry: () => ref.invalidate(currentProfileProvider),
      ),
    );
  }
}

class _RequiredAiPermissionRoute extends ConsumerWidget {
  const _RequiredAiPermissionRoute();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(interfaceLanguageProvider);
    final auth = ref.watch(supabaseAuthServiceProvider);
    ref.watch(authSessionProvider);
    final userId = auth.currentUser?.id;
    if (userId == null) return const _ProfileLoadingScreen();
    return AuthMethodScreen(
      key: ValueKey(userId),
      mode: AuthMode.logIn,
      interfaceLanguageCode: locale.code,
      onBack: () {},
      onGoogle: () async {},
      onEmail: () {},
      onSwitchMode: () {},
      onChangeInterfaceLanguage: (code) => ref
          .read(interfaceLanguageProvider.notifier)
          .set(interfaceLanguageForCode(code)),
      onTerms: () => openExternalUrl(kTermsUrl),
      onPrivacy: () => openExternalUrl(kPrivacyPolicyUrl),
      onAiDetails: () => openExternalUrl(kAiProcessingPolicyUrl),
      onDeleteAccount: () => openExternalUrl(kDeleteAccountUrl),
      onAcceptAgreement: () async {
        final notice = ref.read(signupAiNoticeServiceProvider);
        final consent = ref.read(chatAiConsentServiceProvider);
        await notice.accept(
          userId,
          noticeVersion: kSignupAiNoticeVersion,
          includeTranslation: true,
        );
        final receipt = await consent.read(userId);
        if (!context.mounted) return;
        if (auth.currentUser?.id != userId ||
            !receipt.acceptedAllChatAgreement) {
          throw StateError('All-chat AI agreement not confirmed');
        }
        ref.invalidate(chatAiConsentProvider);
        ref.invalidate(onboardingDestinationProvider);
        context.go('/bootstrap');
      },
    );
  }
}

class _OnboardingGuard extends ConsumerStatefulWidget {
  const _OnboardingGuard({required this.child});

  final Widget child;

  @override
  ConsumerState<_OnboardingGuard> createState() => _OnboardingGuardState();
}

class _OnboardingGuardState extends ConsumerState<_OnboardingGuard> {
  OnboardingDestination? _delivered;

  @override
  Widget build(BuildContext context) {
    final destination = ref.watch(onboardingDestinationProvider);
    return destination.when(
      skipLoadingOnRefresh: !kRequireSignupAiConsent,
      data: (value) {
        if (value == OnboardingDestination.chats) {
          _delivered = null;
          return widget.child;
        }
        if (value == OnboardingDestination.retry) {
          return _ProfileLoadingScreen(
            error: true,
            onRetry: () {
              _delivered = null;
              ref.invalidate(onboardingDestinationProvider);
            },
          );
        }
        if (_delivered != value) {
          _delivered = value;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _openOnboardingDestination(context, value);
          });
        }
        return const _ProfileLoadingScreen();
      },
      loading: () => const _ProfileLoadingScreen(),
      error: (_, _) => _ProfileLoadingScreen(
        error: true,
        onRetry: () {
          _delivered = null;
          ref.invalidate(onboardingDestinationProvider);
        },
      ),
    );
  }
}

class _ProfileLoadingScreen extends StatelessWidget {
  const _ProfileLoadingScreen({this.error = false, this.onRetry});

  final bool error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      body: SafeArea(
        child: Center(
          child: error
              ? TextButton(onPressed: onRetry, child: Text(context.l10n.retry))
              : const CircularProgressIndicator(color: Color(0xFFF88C5A)),
        ),
      ),
    );
  }
}

class _AuthRefresh extends ChangeNotifier {
  _AuthRefresh(Stream<dynamic>? stream) {
    _sub = stream?.listen(
      (_) => notifyListeners(),
      onError: (_, _) => notifyListeners(),
    );
  }
  StreamSubscription<dynamic>? _sub;

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
