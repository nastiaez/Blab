## Required AI checkbox cutover · 28501 · [ ] ← in progress
- The cutover hides the Settings switch and retires the legacy Practice consent bottom sheet; without the cutover the existing consent path remains available. Focused consent tests and chat analysis pass. No rollout.
- 28539: Local tester re-entry candidate reuses Log in only for the server-marked tester cohort when required AI and the temporary tester rollout are both enabled. An approved tester or ordinary login is unchanged. Consent is bound to the exact returning account, not a different selected identity. Public deletion stays accessible without the checkbox. No tester account flags or sessions changed.
- 28572 / 28574: Use the supplied outlined checked-box artwork for the shared sign-up/tester login checkbox; remove the Delete account button from the login screen only. The standalone public deletion page and in-app account controls are unchanged.
- Automated verification: 29 focused checks and scoped analysis pass. Native login/re-login screenshots and a reviewed privacy basis/withdrawal path still required before activation. Configure only the approved cohort and retire the temporary login rollout after migration; do not broaden it to ordinary login.

## Chats account-switch privacy 25017 · [ ] ← in progress
- Defensive local candidate on pinned main d303002 (US-006 / US-031). Chats requires matching account ownership for cached/live rows and invitations; late work from a previous identity cannot republish the list. Same-account last-known data remains available through offline refresh. No layout, language preference, server, or release change.
- Native synthetic verification outstanding: use a disposable loopback backend and isolated read-only Android AVD to verify sign-out, first Chats frame after switching, slow list/invitation responses, and offline same-account cache. Keep build 142 on hold; no acceptance implied.

## Practice Mode AI consent 24817 · candidate awaiting merge checks
- Dedicated candidate from main bbfd900. While permission is off, every Practice tap presents the approved sheet; Not now stays in the same Normal chat. Details and Back save no choice; Allow waits for the account-scoped server receipt. Settings → Privacy can revoke. No signup or first-Chats prompt change.
- Disposable server verification: 363 Deno tests and five PostgreSQL suites passed, including zero provider calls for denied sends and source-only direct/group positive controls. Only fresh, explicitly marked Supabase Practice messages can qualify. Translation-only processing, new Deep Dive generation, Stream-origin AI, and production rollout remain held. Existing push delivery no longer includes message bodies in this candidate. No production service or data changed.
- Final Android synthetic flow passed on emulator-5566; six screenshots inspected, three-step walkthrough delivered in Telegram 24823. iPhone simulator build installed, but Flutter debug discovery timed out and launchd denied a direct launch (Operation not permitted); no iPhone screenshots or acceptance. Web is unverified. Analyzer clean. Full Flutter: 1,579 pass, 36 skip, one onboarding golden matching prior main’s 4/4/9/4/2 local mismatch. Full privacy details still need verified production routes, data locations, and retention. Evidence: Kingston qa-artifacts/practice-ai-consent-24817/. No integration or distribution as of this check. <!-- project: github.com/aswinckr/clawdbot -->

## Invitation logo21955 - in progress
- Both static invitation routes now use the byte-exact official black wordmark in the unchanged 99×36 slot with contain fitting; copy, routes, token forwarding and store links unchanged. Actual 390×844 mobile and 1440×900 desktop browser screenshots inspected; Nastia approved both screenshots21958/21959 in message21962 and authorized canonical website release; integration/deployment verification in progress. No Android/iOS/backend change. <!-- project: github.com/aswinckr/clawdbot -->

## Demo title and swipe21914 - in progress
- Exact21905 approved21911; integration/Android delivery authorized21914. Native candidate accepted; integrated signed Android and delivery pending. No backend/iOS release. <!-- project: github.com/aswinckr/clawdbot -->

## BLA-57 · Corrected-word tap targets · [ ] ← in progress
- Scope approved Nastia topic7420/20870+20872: struck originals open mistake explanations; bold replacements open normal word meaning, one tapped word at a time. Chat bubble selection, translation policy and BLA59 offsets remain unchanged.
- Current-main isolated candidate; full client1474 pass/36 skipped, focused producer-provenance4-case red-green, analysis clean. Actual Android offline synthetic taps,5 screenshots and21.7862s recording inspected; visual/journey approval pending. iOS paused. Evidence: `qa-artifacts/bla57/RESULT.md` (local only).
- Visual/workflow approved by delegated owner Nastia topic7420/message20906 after final preview20905 (review20903). Authorized main integration and existing Android Test release preparation; iOS paused. Signed integrated verification and notification approval remain separate delivery gates. Worktree retained for future BLA58; no BLA58 implementation.

## BLA-53 · Group translation lease recovery · owner-closed
- Backend guard repair deployed to staging; Nastia confirmed successful Retry (19780), then explicitly approved main integration and local retirement (19832). 291 backend tests pass.
- Production deployment and app releases are not authorized by this integration. Full native/live-provider QA remains incomplete; owner-requested Linear Done is administrative.

## BLA-52 · Translation toggle visibility · [ ] ← in progress
- Scope: preserve existing translation appearance/copy and keep its Show/Hide control visible after explicit repeated toggles; no translation-policy/cache/backend change.
- Done when: incoming/outgoing short/long journeys remain tappable without manual scrolling on Android and iOS; actual screenshots/motion reviewed and accepted.
- Candidate19547: focused red-green4-case regression and static analysis pass; native verification and owner review pending. No merge or release.

- Android alternative19577: distinct offline QA identity on existing bob emulator5582; incoming/outgoing × short/long all4 native scenarios PASS including repeated hide/show without manual scroll.24 actual screenshots captured; selected review states and recording frames inspected. Installed public/test112 identities retain prior firstInstall/lastUpdate dates. Temporary Android identity configuration restored; no shared app uninstall or data reset in this run. Evidence qa-artifacts/bla52-isolated19577/.
> **Pending:** Owner visual review, connected-backend journey and iOS verification remain open. Only1.7GiB disk headroom; no further broad cleanup performed. No merge or release. 2026-11-13

> **BLA-43 (7 November 2026):** Nastia18294/18297 selects tap URL to external browser; long press URL to existing floating link container; long press non-link message area to existing reactions/actions. No competing menus or bottom-sheet redesign. Nastia approved18395 visuals in18499 and commit/main integration in18502; distribution is not authorized in this step.

## BLA-39 · Profile photos · [ ] ← in progress
- Approved static Paper V2 and Google one-time initialization/name-only signup: Nastia18455,7 November2026.
- Dedicated current-main worktree; implementation and verification ongoing. No integration or distribution authorized before implementation review.
- Done when: native add/replace/crop/cancel/save/remove/relogin journeys, authorized peer visibility and both-platform screenshot review pass; Google actual consent evidence and privacy disclosure review recorded.

> **OpenAI Luna17985 ·backend configured/deployed:** functional794f429 integrated in main b251805; candidate CI41834845610 and integrated CI41836980802 all3 checks pass. Local ignored0600 configuration merged; staging and production exact provider/model/key digests verified, both deployed function sources match integrated main, manifest and runtime method-guard checks pass. Live bounded generation+worker synthetic-adapter probes pass; no real history/cache updates. Hosted end-to-end provider execution and Alice/Bob UI remain unverified, local persistent function server absent. No mobile distribution. [Final receipt](../docs/qa/2026-11-04-openai-luna/FINAL.md).

> **BLA38 release17773 ·Android tester51 DELIVERED:** approved runtime c5f5730, all3 CI checks pass. Signed50→51 smoke preserves German setting/firstInstallTime; Firebase same13testers, download-back hash matches. Signed-in test deferred to owner. iOS/backend/public app unchanged; reminder unchanged(API403), use App Tester. [Receipt](../docs/qa/2026-11-03-bla38/RELEASE-17773.md).

> **iOS parity17634 ·DELIVERED:** Blab-test50 available in TestFlight, beta APPROVED, internal1/external15 memberships unchanged; test/iOS notice50 active. Native chooser, links, Safari, mentions and header checks pass with documented simulator/physical limits. BLA37/40 now delivered on iOS; BLA36 retained; BLA31 unfinished on both, excluded. Main runtime unchanged. Both-platform delivery default recorded in parent AGENTS.md. [QA](../docs/qa/2026-11-03-ios-parity/README.md).

# Progress: Building Blab

> **Names/tag retries17616 ·DELIVERED:** runtime04d2173 integrated; both hosted backends deployed/source+live verified; historical50 rows unchanged. Signed Android Blab-test50 distributed to unchanged13 testers, downloaded artifact hash verified, test/android notice50 active. Integrated native chooser/locale journey passes. Mixed-language explicitly deferred; no public-store/iOS release. Supersedes older name candidate/release-held statements below. [Final receipt](../docs/qa/2026-11-02-name-conflicts/RELEASE-17582.md).

> **Scope17575:** mixed-language bug explicitly deferred as separate work, no longer a name/tag release blocker. Name candidate still awaits owner review/live verification; no merge/deployment/release authorized by this status question.

> **Continuation17542 ·review ready, release held:** fresh current-main candidate at ../blab-name-choice-17542; full1204pass/17skip, backend228pass, focused22pass, analysis/format/diff clean. Native own/partner chooser-select-Change-clear journey and en/de/es/uk100/200% chooser checks passed;18 screenshots inspected, four screenshots/video delivered17560–17564. Existing chooser labels localized and long choices wrap. Mixed-language negation still fails across40 diagnostic model calls; no experimental policy adopted. Docker unavailable; live two-account/SQL gates and owner review remain open. No commit/merge/deploy. [Evidence](../docs/qa/2026-11-02-name-conflicts/CONTINUATION-17542.md).

## BLA-40 · Inline links · [ ] ← in progress
- Scope: [approved contract](../docs/specs/2026-11-02-bla40-inline-links.md), Normal/Practice URL rendering and separate anchored Open/Copy menu; no translation/cache/backend mutation.
- Done when: actual native screenshot/motion journey reviewed and explicitly accepted, full target/scroll/gesture/layout checks retained with platform limits.
- Status: approved candidate committed191933a from ed2ac549;1128 full client checks pass/17 skips,93 focused and224 pure backend pass; analysis/format/diff clean. Android8-case link matrix, native keyboard/draft, genuine German correction/different English comprehension, exact native clipboard including1209-character target and external Chrome handoff/Back pass. Browser webpage load/iOS/physical/live-provider/two-account unverified. Actual inspected screenshots/recordings and limitations: [QA](../docs/qa/2026-11-02-bla40/README.md). Visual/journey and commit/main integration approved17374. Integration gates/native recheck pending; release explicitly held.

> **Implementation17414 ·review candidate:** profile-name metadata removed; existing form chooser offered when no preference is saved, saved choices retained.228 backend/48 focused Flutter checks pass; analysis clean. Full suite stalled653pass/17skip, not complete. Test preview prepared; native/owner acceptance and mixed-language quality pending. No commit/merge/deploy. [Evidence](../docs/qa/2026-11-02-name-conflicts/IMPLEMENTATION-17414.md).

> **Registered direction17409:** remove extra profile-name input, retain authored names and both grammatical alternatives, ask for grammatical form instead of name-derived guessing. Model test evidence recorded; asking/saved-choice journey and mixed-language diagnosis remain pending. Documentation only, nothing live changed. [Decision](../docs/qa/2026-11-02-name-conflicts/DECISION-17409.md).

> **Profile-name removal17399 ·2 November2026:**48 isolated calls, unchanged prompt. Case-insensitive name preservation10/10 vs baseline6/10; tags6/6. Both forms/roles6/6 but name-derived suggestions2/6; mixed-language candidate0/2. Promising, not release-ready; no runtime/live changes. [Evidence](../docs/qa/2026-11-02-name-conflicts/NO-PROFILE-NAMES-17399.md).

> **Name separation17379 ·2 November2026:**48 live calls; separate grammatical-name field rejected. Corrected case-insensitive scoring per17394: baseline6/10,candidate8/10; candidate tags6/6 and forms5/6. No runtime/live changes. [Evidence](../docs/qa/2026-11-02-name-conflicts/SEPARATED-17379.md).

> **Name conflict17358 ·2 November2026:** isolated prompt replacement tested against current main;40 live model calls. Names still changed; candidate rejected, no runtime/hosted change.12/12 tag cases preserved handles, not app-rendering proof. [Evidence](../docs/qa/2026-11-02-name-conflicts/README.md).

> **BLA-17 approval16778 ·29 October2026:** corrected native implementation clip accepted; scoped current-main reconciliation, commit and integration authorized after verification. Message/text tap opens separate matching-cream anchored functions/reactions; composer retained, scrolling finite and panels fixed in stable viewport. Writing-field tap immediately deselects/closes both panels without changing native keyboard/draft behavior; Edit remains separate. Newer mention identity/styling/picker-overlay behavior must survive. Distribution/uploads/notices/tester sends remain held. Tiny/top fallback, universal readability and async lifecycle are not inferred approved. Evidence: [integration QA](../docs/qa/2026-10-29-bla17-integration/README.md).

> **Purpose:** a step-by-step build plan. Each step ends in something **runnable and testable** on an Android device or emulator. No step claims completion without a verifiable outcome.
>
> **Inputs:** [`prd-blab.md`](./prd-blab.md) (the *what*), [`tech-spec.md`](./tech-spec.md) (the *how*).
>
> **Conventions:**
> - Each step has: **Scope** (which PRD items), **Done when** (the test), **Out of scope** (what we are NOT doing in this step).
> - Mark a step `[x]` only after the "Done when" rubric passes on a real Android device or emulator.
> - One step at a time. No skipping ahead — Phase N depends on Phase N-1.
> - "Test" = humans can actually use the feature, not just "code compiles".

---

## Phase 0 — Foundations

### Step 0.1 — Flutter project bootstrap  `[x]`
- **Scope:** create the Flutter project, configure Android target, set up lints.
- **Done when:**
  - `flutter run` launches the default counter app on an Android emulator
  - `flutter analyze` returns 0 issues
  - `.gitignore` ignores `build/`, `.dart_tool/`, `*.iml`, `.idea/`, `android/local.properties`
- **Out of scope:** any app-specific UI, iOS configuration.

### Step 0.2 — Theme + design tokens  `[x]`
- **Scope:** strip the counter, replace with one blank `Scaffold`. Apply theme.
- **Done when:**
  - App background uses the prototype's neutral; primary color resolves to `#5B4FE8`
  - System font stack used (no custom font yet — confirm Roboto on Android)
  - One golden screenshot saved as baseline
- **Out of scope:** screens, routing.

### Step 0.3 — Routing skeleton  `[x]`
- **Scope:** install `go_router`, define one placeholder route per PRD flow (auth, chats, chat, invite, profile).
- **Done when:**
  - Tapping debug buttons on a temporary "/dev" route navigates to each placeholder
  - Each placeholder shows its name + the US range it will cover
- **Out of scope:** real screens, deep links.

---

## Phase 1 — Static UI (no backend)

### Step 1.1 — Auth screens UI  `[x]`
- **Scope:** US-001, US-002, US-003, US-004, US-005 (UI only, mock submit).
- **Done when:**
  - Sign up / Log in tab toggle works; Name field hides on Log in
  - Email validates on blur with inline error
  - Password strength bar appears during signup
  - Eye toggle shows/hides password
  - Forgot password screen + sent confirmation screen render
  - Language picker bottom sheet opens from globe icon
  - All field-level errors visible (empty submit)
- **Mock:** submit just navigates to the chats placeholder. No auth backend.

### Step 1.2 — Chat list + empty state  `[x]`
- **Scope:** US-006, US-007.
- **Done when:**
  - With seeded mock chats, list renders with avatar initial, name, last message, timestamp, unread badge
  - Flipping a feature flag to "no chats" shows the empty state with "Invite someone" CTA
  - "+" button navigates to New Chat placeholder

### Step 1.3 — New chat + share sheet  `[x]`
- **Scope:** US-008, US-009.
- **Done when:**
  - Language list scrollable, search filters in real time
  - Selecting collapses list, shows confirmed card + Change link
  - "Share invite link" button enables only after selection
  - Mock share sheet (WhatsApp / iMessage / Telegram / Email / Copy link) renders; tapping app icons animates; Copy link shows hint

### Step 1.4 — Profile + Edit profile + Change password  `[x]`
- **Scope:** US-010, US-011, US-012, US-034.
- **Done when:**
  - Profile hero (avatar initial + name + Learning chip) renders
  - Settings card: Interface language | Edit profile | Change password | Log out | Delete account (red)
  - Edit profile: avatar with camera overlay, photo action sheet (Take photo / Choose / Remove / Cancel)
  - Change password: 3 fields, strength bar on new, toast on save
  - Log out returns to auth with all fields cleared

### Step 1.5 — Chat view scaffold (header + messages + input)  `[x]`
- **Scope:** US-013, US-014, US-015, US-016, US-017, US-023.
- **Done when:**
  - Chat header: back, avatar, name, "● Online" indicator, ··· menu
  - ··· menu: Show translations and corrections toggle + Learning language ›
  - Translations toggle hides/shows all `transl-line` rows in messages only
  - Incoming bubbles (white, left) with translation subtitle render
  - Outgoing bubbles (purple, right) with SVG double-tick (gray → purple after 1500ms)
  - Consecutive outgoing messages grouped (reduced gap, timestamp only on last)
  - Date divider "Today" above first message of the day
  - Auto-growing input, send dims when empty
- **Mock:** messages seeded in code; sending appends locally.

### Step 1.6 — Tappable words + word popup  `[x]`
- **Scope:** US-018, US-029, FR-12, FR-24.
- **Follow-up (2026-08-23):** replaced the word-popup speaker artwork with the approved `sound-base`, `sound-wave-1`, and `sound-wave-2` layers while preserving the existing wave animation and tap behavior. Confirmed on the Samsung S25 during the 2026-08-24 popup restyle pass.
- **Done when:**
  - Every content word in target-language messages is independently tappable
  - Popup shows word, romanization, English, 🔊 button
  - Popup positions above the tapped word, clamps to screen bounds
  - 🔊 plays on-device TTS; disabled with tooltip if TTS missing for language
  - Tap outside popup closes it; tapping a word does not also long-press the bubble

### Step 1.7 — Long-press actions + reply bar  `[x]`
- **Scope:** US-019, US-020, US-021.
- **Done when:**
  - Long-press (500ms) on outgoing → Reply / Edit / Copy / Delete
  - Long-press on incoming → Reply / Copy only
  - Reply bar with purple left border + quoted preview + × cancel
  - Send threads the quoted block into the bubble
  - Copy on outgoing copies English; copy on incoming copies original language
  - Delete shows "Message deleted" toast with Undo for 3 seconds

### Step 1.8 — Change learning language sheet  `[x]`
- **Scope:** US-022.
- **Done when:**
  - Sheet opens from ··· menu and from "Change language" actions
  - 11 languages, checkmark on current
  - Selecting updates chat header + ··· menu labels
  - Done button + backdrop tap both close

### Step 1.9 — Invite landing + invitee signup + Aswin's chat  `[x]`
- **Scope:** US-024, US-025, US-026, US-027, US-028, US-037.
- **Done when:**
  - Invite landing shows logo + "[name] invited you to learn [lang] together [flag]" + exchange card + Accept & join
  - Signup form same validation as Flow 1
  - On success: in-app banner "Aswin joined!" navigates to chat list
  - Aswin sees Nastia's chat at top with "Now" timestamp + invite-state styling
  - Empty chat shows exchange card centered; disappears on first message
  - Expired link: "This invite has expired" page (no form)
  - Used link: "This invite has already been claimed" page (no form)

### Step 1.10 — Cross-cutting polish: loading, offline, length cap, accessibility  `[x]`
- **Scope:** US-031, US-032, US-033, US-036.
- **Done when:**
  - Chat list and chat view show skeleton states on cold launch
  - Connectivity-loss banner appears within 3s; recovery hides within 3s
  - Pending messages render as clock icon; mock toggle simulates failure → ⚠ + retry sheet
  - Message length: 2000 cap, counter at 1800+, send disabled over limit
  - TalkBack reads through auth → chat list → chat view without dead ends
  - Tap targets measured ≥ 44pt in dev tools overlay
  - Font scaling at 200% does not clip critical UI

**End of Phase 1: the entire app is navigable and demoable on an Android device with mock data. No backend.**

---

## Phase 2 — Backend wiring

> Decisions in [`tech-spec.md`](./tech-spec.md) § Open Decisions #2, #3, #4, #6 must be made *before* starting Phase 2.

### Step 2.1 — Auth backend  `[ ]` ← in progress
- **Scope:** US-001…US-005, US-034, US-035 (delete account).
- **Done when:** real signup, login, SSO (Apple + Google), password reset email send, delete account all work end-to-end with the chosen backend.
- **Progress:**
  - [x] `supabase_flutter` wired (URL + publishable key, `Supabase.initialize` in main).
  - [x] `SupabaseAuthService` + Riverpod `authSessionProvider` + router redirect for unauthenticated.
  - [x] Email signup, log in, password-reset email all hit Supabase Auth.
  - [x] Log-out calls `signOut`; profile displays real session name.
  - [x] End-to-end verification on Samsung S931B: email signup → chats, log out → log in, forgot password → email arrives → reset deep link → new-password screen → log in with new password, delete account (Google account) → bounce to login.
  - [x] Google SSO configured (Google Cloud OAuth web + Android clients, Supabase Google provider, `google_sign_in` 6.x wired via `signInWithIdToken`). Verified end-to-end on Galaxy S25.
  - [ ] Apple SSO — deferred to Phase 3 (iOS); requires Apple Developer membership.
  - [x] Delete-account edge function + sheet wiring (deployed, verified end-to-end on Samsung S931B with a Google-auth account).

### Step 2.1b — Onboarding and authentication refresh `[ ]` ← in progress
- **Design:** `docs/superpowers/specs/2026-09-30-onboarding-auth-refresh-design.md`.
- **Plan:** `docs/superpowers/plans/2026-09-30-onboarding-auth-refresh.md`.
- **Scope:** US-001…US-005B, US-034. Replace the combined auth presentation with Welcome, Learn in context, separate signup/login methods and email forms, recovery states, Confirm name, and Language you understand while retaining the working auth engine.
- **Done when:**
  - New, returning, migrated, interrupted, recovery, invite, logout/reinstall, revoked-session, and account-switch journeys resolve without setup bypass or forced logout
  - Versioned setup state and self-only atomic operations preserve saved names, interface locale, sessions, and existing known languages
  - All canonical screens and failure states fit the approved Paper/HTML references at supported sizes, 200% text, TalkBack, keyboard/autofill, and EN/DE/ES/UK localization
  - Learn motion and reduced motion match the approved behavior
  - Automated gates and the exact Android build pass; the owner accepts the complete journey before the legacy fallback is removed
- **Progress (2026-09-30):**
  - [x] Versioned, resumable onboarding and the remote rollout fallback are implemented
  - [x] Welcome, Learn, email/Google method screens, recovery, Confirm name, and Language are implemented and localized
  - [x] Invite continuation waits for required setup and remains account-scoped across resume/reconnect and account switches
  - [x] Owner UI review changes are applied: centered Welcome title, plain account-switch copy, leading password recovery, consistent field focus, and Ukrainian `Спілкуйся з друзями та практикуй мову`
  - [x] Accessibility, localization, interruption/offline, motion, and Android screenshot checks pass
  - [x] Publication gate passes: 787 Flutter checks, 15 environment-only skips, 35 database checks, clean static analysis/formatting/diff checks, and a debug Android build
  - [ ] Private Android delivery must opt into the refreshed onboarding without enabling the public rollout; exact signed-update journey verification is in progress (2026-10-10).
  - [ ] Configured-device Google auth, real two-account invite continuation, final overlay review, and owner acceptance remain

### Step 2.2 — Chat persistence + real-time transport  `[x]`
- **Scope:** US-015, US-016, US-026. Plaintext bodies for now — encryption moves to Step 2.6 (hard gate before any external tester).
- **Done when:**
  - [x] Two real accounts can send and receive messages live via Supabase Realtime
  - [x] Read-receipt transport updates based on partner scroll-into-view and respects the symmetric privacy toggle; Step 2.13 owns the launch single-gray → double-gray presentation
  - [x] Chats survive app restart, hydrated from Postgres on cold launch
  - [x] Offline → bubbles stay on screen, last-known data preserved; pending sends queue + retry on reconnect
  - [ ] Ciphertext-only rows — **deferred to Step 2.6** (encryption is its own milestone)
- **Verified on Samsung S931B (RFCY20SH9SF):** sign-out / sign-in across two accounts, dev pair-with-email creates symmetric chat tiles, messages round-trip, scroll-into-view marks read across accounts, airplane mode keeps the chat screen populated, force-stop + reopen preserves history.
- **Known gaps (own follow-up steps):**
  - Live two-device sync demo not exercised in one sitting (emulator crashed; revisit when a second physical device is available).
  - Offline read of historical messages survives in-memory only — true local cache lands in its own sub-step before Step 2.5.
  - Real invite-link path (Step 2.3) — pairing is done via the dev sheet for now.

### Step 2.3 — Invite link generation + validation  `[x]`
- **Scope:** US-024, US-025, US-037, FR-4.
- **Done when:**
  - Real invite URLs generated server-side, single-use, 48h TTL enforced
  - Android App Link routes the URL into the installed app
  - Expired and used states served from the same endpoint

### Step 2.3b — Invite-flow redesign `[ ]` ← in progress
- **BLA-6 follow-up (2026-10-21, request14913/retry14941):** User confirmed the unwanted post-login screen is Choose a language to practice. Saved invitation continuation now claims then lands on Chats, without automatically opening ChatScreen; its working language sheet remains chat-tap-only. Separate Language you understand onboarding untouched. A full pending-invite login regression fails before/passes after;35 focused checks pass. Final987 pass/16 skips and analysis clean; revised Android+iOS post-login pending-invite journeys pass. Latest review media14959/14960/14973/14974 supersede the earlier Back-only proof. Reviewed journey accepted14989; commit/main integration and existing tester deployment explicitly requested. Fix5adc7ea merged into main; final integrated-source3ef97cf regression1031 pass/16 skips and analysis clean. Final Android login/pending-invite/Chats/tap/Back/retry/reopen replay passes, five captures byte-identical to inspected approved states. Exact signed31→33 emulator replacement retains DE. Firebase test33 release40sh8vdu7beag distributed to the same9 testers; downloaded bytes match55973e185cc702457a65c4e0faae7dea30719bdc7de526864fe75ff145ba7e36. Android only; no iOS33/production rollout or notice activation. No owner-manual checkbox completion or production rollout inferred. Evidence: `docs/qa/2026-10-21-bla6/README.md`.
- **Language-sheet visual acceptance (2026-09-14):** The owner accepted the browser + Android comparison after the required first-time sheet adopted the handled Settings sheet's height. Both now use the same `567 / 932` viewport-height proportion, capped at 567 logical px plus the bottom safe area; interaction differences remain unchanged.
- **Real installed-link test (2026-09-10):** Default Android browser tap opens the public download page instead of installed Blab; reproduced before and after removing a temporary user link override. Under that explicitly temporary override, existing-pair reuse, signup of a fresh local Bob, independent English/German setup, Back/reopen, two-way messages, cold-start repeat link, claimed/invalid recovery and one-chat-per-pair checks pass. No full installed-link pass claimed. Evidence: `docs/qa/2026-09-10-installed-invite/`. Prior sharing/Copy owner acceptance is unchanged.
- [x] **Owner-approved sharing/copy acceptance (2026-09-10):** Owner reviewed the exact clipboard contents and explicitly requested this task be marked done. Acceptance covers the narrowed social-app handoff/Copy check, not a claim of WhatsApp or authenticated delivery testing. Browser/emulator connection evidence is retained; final owner review of the remaining invite behavior and verified installed-app/Play-install handoff stay open.
- **Owner scope change (2026-09-10):** Cancelled Telegram authentication/browser testing and closed the pending browser login at the owner's request. Narrow check only: select Telegram in native sharing and review copied text. Android successfully dispatches ACTION_SEND text/plain to Telegram; signed-out Telegram immediately returns to Blab, which rotates the link. Actual native clipboard pasted into an empty local draft matches `Let’s chat on Blab` plus the full HTTPS invite URL; draft cleared without sending. WhatsApp not installed/tested. Full logged-in composer/delivery acceptance remains open, but no further login is requested.
- **No-SMS Telegram continuation (2026-09-10):** Owner explicitly rejected all purchases and requested Telegram testing without SMS. Opened official Telegram Web's QR login as a supported free alternative; awaiting owner scan from an existing session. Browser verification will be recorded separately from native Android sharing, which remains untested. No QR tokens or login credentials stored in repository evidence.
> **Historical blocker — cancelled by owner scope change:** Owner-supplied email verification succeeded, but Telegram requires UAH 28.75 for one week of Premium before phone SMS verification. No purchase made; Telegram sharing remains untested. · 2026-09-10
- **Telegram emulator setup (2026-09-10):** Owner selected emulator login instead of a physical phone. Installed official Telegram Android app and reached phone-number entry; phone-call access declined. Waiting for owner login information, not claiming Telegram sharing passed. Screenshot 06 in the sharing checkpoint.
- **Sharing checkpoint (2026-09-10):** Messages receives the exact invite text; cancelling its draft returns to Invite a friend with a fresh token. Native dismissal retains the token and Copy rotates it. No SMS sent. Gmail opens but requires account setup; WhatsApp/Telegram are absent. Remaining app tests await a signed-in phone. Evidence: `docs/qa/2026-09-10-share-targets/`; no owner acceptance changed.
- **Browser + emulator pass (2026-09-09):** At the owner’s request, restored the local backend without deleting test data and tested Alice browser ↔ Bob Android: same-pair invite reuse, messages both ways, native Copy/fresh token and dismissal, plus a fresh Bob QA signup → required sheet → independent English/German selection → messages. Outside tap, Back/reopen, offline save error/retry, claimed and invalid states pass. Fresh local integration (including 49-hour-old link) and 15 database checks pass. Evidence: `docs/qa/2026-09-09-browser-emulator/`. Explicit Android VIEW intents do not prove domain association; every share app and Play install remain unverified.
- **Failure/retry checkpoint (2026-09-09):** Reviewed current repairs; reproduced and fixed an older chat-list response reopening setup after a successful language choice. Added sharing-failure recovery, dismissed-share preservation, and next-link preparation retry coverage. All 78 focused checks and targeted analysis pass; Android debug output compiles and installs on `emulator-5554`. Cached Chats remains usable with No connection while the local backend is unavailable. Prior 7–8 September database/integration evidence is retained, but no fresh database or full two-device pass is claimed. Repair source and evidence committed/pushed as `9e66db4` on `fix/invite-flow-verification`; owner checks remain open.
- **Completion pass started (2026-09-09):** Owner requested priority execution: verify remaining failure/retry and no-expiry behavior, prepare Android review, commit/push the current invite work, then run owner two-device/share-target checks and final store handoff. Plan: `docs/superpowers/plans/2026-09-09-invite-completion.md`. Existing domain publication is complete; signed-app/store and owner device gates remain open.
- **Sheet spacing and background refinement (2026-09-08):** Increased language tap targets to 56 px and sheet content height to 520 px; suppressed the empty-state card until mandatory language selection completes. Rebuilt and verified the installed Android screen (screenshot 28), including 56 px native row bounds, absent empty-state copy, and scrolling to Ukrainian. All eight focused empty-state/required-sheet checks pass; owner launch gates remain open.
- **Checkmark asset correction (2026-09-08):** Reusing the owner’s existing `assets/icons/check - 20.svg` in the required language sheet; removed the redundant newly drawn asset. Rebuilt and installed on Android, verified four focused recovery checks, and captured the selected/saving state in screenshot 27. English persisted after the capture; owner launch gates remain open.
- **Required-sheet visual refinement (2026-09-08):** Applied the owner’s warm surface, outline/shadow, 24 px top corners, typography, compact divided rows, slim scrollbar, and 8% warm veil. Verified the installed Android screen at normal and 1.3× text size, scrolling to Ukrainian, and Back/reopen; focused recovery checks pass. Screenshots 24/25 in `docs/qa/2026-09-08-invite-flow/screenshots/`. This supersedes the earlier undimmed-sheet treatment; initial choice remains unselected. Owner launch gates stay open.
- **Owner copy refinement (2026-09-08):** Updated the helper to `Only one friend can use this link`; rebuilt, installed, and visually verified on Android in screenshot `docs/qa/2026-09-08-invite-flow/screenshots/23-invite-only-one-friend.png`. Placement and sharing behavior are unchanged; owner launch gates remain open.
- **Owner refinement (2026-09-08):** Moved `One friend can use this link` below the invite card without a bullet, preserving its typography and aligning it with the card text. Built, installed, and visually checked on the Android emulator; screenshot: `docs/qa/2026-09-08-invite-flow/screenshots/22-invite-helper-below-card.png`. Owner launch gates remain open.
- **Verification (2026-09-08):** Local Alice/Bob invite creation, native Copy, signup continuation, required English/German setup, two-way translated messages, existing-pair reuse, installed Android recipient, and Back/offline states exercised. Screenshot gallery and acceptance evidence: `docs/qa/2026-09-08-invite-flow/index.html` and `README.md`. Final recovery-race checks are included in this pass. Production Loveblab domain/store linking is explicitly deferred by the owner; this step and owner tracker checks remain unchecked until the remaining domain/device rubric and owner manual confirmation pass.
- **Design:** `docs/superpowers/specs/2026-09-07-invite-flow-redesign-design.md`.
- **Scope:** US-006…US-009, US-024…US-028, US-031, US-037, US-048, US-049, FR-4…FR-6, FR-22, FR-26, FR-42, FR-43. Replace the old language-first, 48-hour invite path with the approved minimal messenger-style flow.
- **Done when:**
  - Invite a friend is the only invite entry screen: no contacts permission, discovery list, or pre-invite language selection
  - New and existing unclaimed links have no time expiry and remain valid until one successful claim; claimed, invalid, self-link, repeat-link, and same-pair paths follow the approved states
  - Native sharing, page return, fresh-link preparation, online error retry, and offline disabled state match the spec
  - The static `loveblab.com` landing, verified app-link handoff, standard email-auth continuation, and post-auth claim work as one journey
  - Both users enter the same new chat state, select their own practice language in the mandatory sheet with its subtle warm veil, and see the approved once-only mode tips
  - Browser/emulator evidence covers same-pair reuse without duplicate chats or language reset. Owner accepted social-app handoff and Copy on 2026-09-10 in place of the exhaustive share-target test; logged-in Telegram/WhatsApp delivery was not verified. Final verified installed-app and Play-install journeys remain required.

### Step 2.4 — Send-failure + offline queue  `[x]`
- **Scope:** US-030, US-031.
- **Done when:**
  - Force-airplane-mode → send → bubble shows clock → exit airplane → bubble flips to delivered
  - Force a server 5xx → bubble shows `Not sent · Tap to try again` with no standalone icon; tapping the row retries
  - Failed messages survive app restart
- **Progress (2026-06-09):**
  - [x] Offline-aware send path: `addOutgoing` lays the optimistic bubble, then *queues it on the clock when offline* instead of failing. A network drop mid-send keeps the bubble queued; a genuine server rejection while online flips it to ⚠ failed (retry sheet). New `isOnlineProvider` gives the send path a synchronous online read.
  - [x] Auto-flush on reconnect + on chat open: new `ChatNotifier.flushPending()` re-sends every still-queued message when connectivity returns; an in-flight guard prevents double-sends. Wired from the chat screen so it also fires after a cold launch once the persisted queue hydrates.
  - [x] Queue already persists to disk (`pending_sends:<chatId>`), so an interrupted/failed send survives an app kill and goes out (or shows ⚠) on reopen.
  - [x] Wired the previously-dead dev-menu "failed-send" switch into the send path so the ⚠ + retry flow can be forced on a real device without a genuine outage.
  - [x] `flutter analyze` clean; `flutter test` 39/39 green incl. new `test/send_failure_test.dart` (online send → delivered, offline → stays queued, server-error → failed, forced dev-failure → failed, no-op flush while offline, and offline-enqueue → restart → reconnect-flush → delivered).
  - [x] **Android emulator verification (2026-09-21):** an offline send showed the clock, stayed visible after force-stop and offline reopen with no cached history, then auto-delivered after reconnect. A forced server failure showed `Not sent · Tap to try again`, its retry succeeded, and repeated recovery created no duplicate message.

### Step 2.4a — Offline chat photos `[ ]` ← in progress
- **Found 2026-08-28 (Samsung S25 offline review).** Originals are present in private Supabase Storage, but the chat retains only a temporary signed link and an in-memory image. Going offline after eviction/restart therefore shows the framework's red broken-image state even though the stored file still exists.
- **Scope:** US-047, FR-41. Persist a chat-sized preview on the device for every synced photo; retain the full-size file after it has been opened; use the stored preview at available quality while offline; use a same-size neutral `#EAE6E0` photo placeholder only when no preview has ever downloaded. No visible error copy, red cross, or dim overlay.
- **Done when:**
  - A synced photo remains visible in chat after airplane mode and app restart.
  - A previously opened photo can open full-screen offline; a preview-only photo opens at its cached quality.
  - A never-downloaded photo shows the approved neutral placeholder and loads automatically after reconnection.
  - Cache cleanup never deletes the Supabase original and never affects the other participant.
- **Progress (2026-08-28):**
  - [x] Connected Samsung Galaxy S25 verified: the existing chat photo remained visible after network loss, force-stop, and restart; the offline chat kept its approved geometry with no red framework error.
  - [x] The same cached photo opened full-screen while offline.
  - [x] Automated recovery hardening (2026-09-12): one corrupt or wrong-type legacy photo value no longer hides cached messages; synced previews remain outside the 20 MiB full-photo LRU; an uncached history failure now shows a localized Retry state and disables sending until recovery.
  - [x] Full automated verification (2026-09-12): `flutter test` passed 489 checks with 15 environment-gated skips; `flutter analyze` and `git diff --check` are clean.
  - [x] Android emulator pass (2026-09-13): a never-downloaded photo showed the neutral placeholder offline and recovered automatically after reconnection; an opened original remained available full-screen offline.
  - [x] Alice/Bob matrix (2026-09-13): cached preview, opened full image, damaged legacy photo, browser account switch, and empty-history service Retry/reconnect all passed with proof screenshots in `docs/qa/2026-09-13-offline-history-photos/`.
  - [x] Captionless-photo correction (2026-09-13): repeated the Android offline, damaged-cache, placeholder/recovery, and service Retry states with empty photo captions; no unsupported-language hint appears on either photo. Alice web still shows the hint only for an actual unsupported Chinese text message.

### Step 2.5 — Push notifications  `[ ]` — **DEFERRED to v1.1** (2026-06-01 ship-fast decision)
- **Scope:** US-038, FR-29.
- **v1 substitute:** in-app foreground banner only (no FCM, no permission prompt).
- **Done when (when un-deferred):**
  - Permission prompt fires after first chat open, not at launch
  - Real push delivered to Android via FCM when partner sends a message and app is backgrounded
  - Tapping the notification deep-links to the correct chat
  - Push payload contains no message plaintext (title/body generic or client-decrypted post-delivery)

### Step 2.6 — End-to-end encryption  `[ ]` — **DEFERRED to v1.1** (2026-06-01 ship-fast decision)
- **v1 substitute:** plaintext bodies + Supabase RLS + EU region. Privacy screen text rewritten to be honest about this in Step 3.5.
- **Scope:** PRD § Security & Encryption. Cross-cuts Steps 2.1, 2.2, 2.5.
- **Done when:**
  - Per-device keypair generated on-device on first launch; public key uploaded to Supabase, private key in Android Keystore (iOS Keychain in Phase 3)
  - Crypto library decided in tech-spec (`cryptography` vs `sodium`) and locked in Resolved Decisions
  - Outgoing message: client generates random content key → encrypts payload (XChaCha20-Poly1305 or AES-GCM) → wraps content key for each recipient device (X25519 + HKDF or sealed box) → inserts ciphertext + wrapped keys
  - Incoming message: client unwraps key with its private key → decrypts payload locally; server-side code path never observes plaintext
  - RLS enabled on every table and Storage bucket; `service_role` key absent from the Flutter binary (verified by grep on the release APK)
  - Edge Function logs and Sentry breadcrumbs contain no plaintext or key material (verified by triggering a send and inspecting logs)
  - Key-loss / device-loss recovery policy written in tech-spec (even if v1 = "old messages unrecoverable")

---

### Step 2.7 — Translation in real chats (bilingual-authoring model) `[x]`
- **Scope (revised 2026-09-14):** users may write in any language. On success, each viewer gets a Learning Language result for Practice and a Primary Known Language result for Normal/learning explanations; an author who writes in neither selected language retains the exact original through Original. Author mistakes in their Learning Language use inline correction marks, while recipients see only clean corrected output. Turning learning aids off prevents new OpenRouter calls and shows only the original. All 11 learning and known-language targets remain available; Interface Language is limited to English, Ukrainian, German, and Spanish and controls app chrome only.
- **Done when:**
  - Real chats translate via the authenticated Supabase Edge Function `translate-message` (OpenRouter → an eligible ZDR endpoint for `openai/gpt-4o-mini`); the client supplies only a message ID, and the server derives source, Learning Language target, and Primary Known Language target
  - Successful bubbles show the correct mode result, deduplicate matching output, and preserve an unexpected third-language original for its author
  - Word popup pulls a Primary Known Language gloss + romanization from the live translation tokens (no bundled dictionary)
  - Failure (offline / 5xx / timeout) → authored text remains usable with muted "Translation unavailable" above it
  - Retryable learning-aid failures show an error icon and isolated Retry action; tapping message padding opens an action sheet that displays the exact original beside a visibility icon without intercepting word-definition taps
  - Server-verified Learning Language and Primary Known Language outputs are cached in Postgres by message and both learning-aid targets. Matching senders/receivers reuse translations, corrections, and `none` results; clients cannot write cache rows
- **Progress:**
  - [x] Edge function `translate-message` implemented across all 11 `LANG_NAMES`, romanization guidance for non-Latin scripts (ta/uk/hi), JWT-verified, 2,000-character cap
  - [x] `MessageTranslator` service + `messageTranslationsProvider` per-chat cache landed (Riverpod)
  - [x] Real chat bubble wired: trigger uses source=`auto`, target=viewer's learning language, and renders authored/loading/normalized/error states via `TranslationSubtitle`
  - [x] Live verification (Tamil) on Samsung S931B: Nastia sends English in real chat with Aswin → shimmer → Tamil bubble + tappable tokens + English subtitle
  - [x] DB-side cache shipped: `message_translations` table (migration `20260607000001`, applied on remote, RLS scoped to chat members), prefetch-on-open + per-message writeback + bulk hydrate. Cold reopen reads cached rows instead of re-firing the LLM
  - [x] Device verification (Nastia, confirmed 2026-06-09): non-Tamil translation + DB-cache cold reopen both checked working on a prior live test. Step 2.7 fully closed.
  - [x] L-13 security controls (2026-07-17, provider policy revised 2026-07-21): message-ID-only authorization, active-member checks, durable per-account quotas, server-only source-versioned cache writes, ZDR/data-collection-denied routing across eligible endpoints, and retirement of the unused public portfolio translator.
  - [x] L-15 writing correction extension (2026-07-18): provider modes `translation|correction|none`, author-only inline correction marks, recipient-clean corrected output, localized author explanations, shared authorized cache/RLS, and dual learning/interface output lanes.

### Step 2.8 — Grammatical-form preferences `[ ]` ← in progress
- **Automatic-form simplification started (2026-09-11):** Owner approved full sentences, name suggestions with feminine fallback, one `Using … forms for … · Change` note per person/chat, and existing Translation preferences navigation. Supersedes required markers/chooser and next-message expiry. Includes correct participant attribution; implementation underway.
- **Correction window locally verified (2026-09-11):** Change and matching Settings update only the latest explicitly chosen message until next same-chat send/receive; survives restart/overnight, then completed history remains fixed. Fixed accessibility-triggered chooser remount, controlled selection and prepared alternatives hydration. Android/browser packaged; 33 focused + 52 regression tests pass. Evidence: `docs/qa/2026-09-10-form-correction-window/README.md`. Owner acceptance and upstream person/language fixes remain open.
- **Immediate-correction rule approved; implementation started (2026-09-10):** Most recently explicitly chosen message per chat remains revisable through Change/Settings until the next new same-chat message; send date/visibility do not define eligibility. Preserve other completed history. Design/plan: `2026-09-10-form-correction-window`; upstream person/language bugs remain separately open.
- **Root-cause investigation (2026-09-10):** Confirmed unchecked wrong-person metadata; wrong source-language/none accepted as success, suppressing Retry; prepared-history loading drops form alternatives; temporary choice can override updated settings; selection/confirmation condition fails in isolated and full-chat diagnostics. Externally selected Change control passes, so the exact prior inert tap still needs integration isolation. Existing spec intentionally leaves older completed messages unchanged after settings changes. No fixes made. See `docs/qa/2026-09-10-ukrainian-forms/ROOT-CAUSES.md`.
- **Ukrainian manual test (2026-09-10):** Alice browser/Bob emulator reproduced three failures: incoming “you” chooser identifies/saves the partner instead of the viewer; temporary Change does not reopen options; outgoing English “I was tired yesterday.” remains English for Ukrainian (stored source uk, aid mode none). Feminine rendering and settings fallback persistence across restart pass in isolation. No fixes made; full matrix stays open. Evidence: `docs/qa/2026-09-10-ukrainian-forms/README.md`.
- **Ukrainian owner-requested test started (2026-09-10):** Alice browser and Bob Link QA emulator; verify unknown-form prompt, feminine/masculine resolution and memory. Test-only pass; no product changes or completion claimed.
- **Scope:** US-042, FR-34, FR-35. Unknown required feminine/masculine forms use persistent inline markers with a non-blocking default-open chooser. Self preferences are account-wide; partner fallbacks and conversation tone are private to each chat; saved forms remain authoritative until changed in Translation preferences.
- **Done when:**
  - Unknown required forms show an ellipsis marker for one subject or numbered markers for multiple subjects; choosing resolves linked agreement and a temporary confirmation offers Change
  - Form and tone preferences persist with the correct account/chat ownership; profile and chat settings expose them
  - Text and photo-caption translation payloads respect the resolved form and tone; the first authored form is learned silently and later opposite forms receive the normal visible correction
  - Unresolved markers persist in history; the newest opens on chat reopen, and later choices quietly resolve matching earlier markers
  - Manual language QA covers the supported-language matrix, including French/Hindi linked agreement and Tamil third-person-only cases
- **Progress (2026-08-24):**
  - [x] Local preference foundation: account-wide self form, per-chat private partner fallback, and per-chat conversation tone with constrained database values
  - [x] Profile and chat entry points now open Translation preferences; inline generated alternatives render as a non-modal chooser and a selected form resolves in place with Change
  - [x] Generated-translation contract now carries natural linked feminine/masculine alternatives plus participant and tone context for every supported target language where the sentence needs it
  - [x] Unresolved-form safeguard: a focused agreement audit now prevents the general translator from silently caching one grammatical form. Verified on Samsung S931B with `Did you go to the supermarket yesterday?` → Ukrainian feminine/masculine chooser while both preferences remained `Not set`
  - [x] Updated inline choice treatment (2026-08-26): unresolved output now uses compact ellipsis/number markers, chooser pills follow the approved surface and typography tokens, first-time guidance is shown once per learning language, and chat choices keep a temporary `Change` confirmation without rewriting authored history.
  - [ ] Persisted-cache hydration, authored-form contradiction handling, localized interface copy, and language-matrix device QA remain

---

## Phase 2.5 — Portfolio polish (Track A — do FIRST, parallel to 2.2 wrap-up)

> Added 2026-06-01 via ship-fast plan. Goal: portfolio-ready screenshots before any more backend work.

### Step A1 — Brand swap in-app (purple → orange) `[x]`
- **Scope:** apply final orange palette + type tokens across every existing screen. Replace every `BlabColors.brand` purple reference + every hard-coded purple hex. Update gradients, switches, tick marks, buttons, focus states, link colors.
- **Done when:**
  - Nastia has signed off on final orange palette + type tokens (logged in tech-spec Resolved Decisions)
  - No purple visible anywhere in the app on emulator + phone
  - All Phase 1 screens still pass their original "Done when" rubrics with the new palette
  - Icon + app match

### Step A2 — Hero demo chat polish `[x]`
- **Scope:** the seeded Tamil↔English chat used for screenshots. Tighten message copy, balance incoming/outgoing, pick words that demo the popup well, time-stamps believable.
- **Done when:** Nastia approves the demo chat as portfolio-grade.

### Step A3 — Screenshot pass `[x]`
- **Scope:** capture portfolio shots on phone (and emulator if needed): chat list, chat view, word popup, language picker, profile, invite landing, empty state, offline banner.
- **Done when:** ≥6 portfolio-ready images exported under `docs/portfolio/`.

### Step A2.5 — Portfolio mode: live English → Tamil send `[x]`
- **Scope:** in portfolio mode, the user types any English in the Aswin chat and sees the bubble appear immediately, then the bubble swaps to a real Tamil translation with tappable per-word tokens (English gloss + romanization). On failure the bubble stays English with a muted "Translation unavailable" subtitle.
- **Done when:**

  1. Type English in portfolio Aswin chat → bubble appears with shimmer subtitle → bubble swaps to Tamil with tappable tokens that match the curated-chat word popup format.
  2. Word popup on the new bubble shows English + romanization.
  3. Airplane mode → "Translation unavailable" subtitle, no failed-message sheet.
  4. Flipping portfolio mode off → on resets the chat to the curated 7 messages.
  5. Off-mode chat send path unchanged. `flutter analyze` clean, `flutter test` green.
- Spec: `docs/superpowers/specs/2026-06-02-portfolio-live-translate-design.md`.
- Plan: `docs/superpowers/plans/2026-06-02-portfolio-live-translate.md`.

**End of Track A: portfolio shippable. Resume Track B.**

---

## Phase 3 — Release prep (Android v1)

> iOS deferred to post-launch. v1 = Android only.

### Step 3.0 — Sentry + crash analytics `[ ]` ← in progress
- **Scope:** install `sentry_flutter`, wire DSN via `--dart-define`, capture uncaught + Flutter framework errors, redact message bodies from breadcrumbs.
- **Done when:** a manually-thrown error appears in Sentry within 1 minute; release builds upload to Sentry; no message plaintext in any breadcrumb.
- **Progress (2026-06-09):**
  - [x] `sentry_flutter` added (9.21.0 — 8.x failed the release build by pinning Kotlin language version 1.6, which the project's modern Kotlin compiler rejects; 9.x fixes it). `runApp` runs inside `SentryFlutter.init` via `bootstrap()`, so uncaught Dart, Flutter framework, and native crashes are all captured automatically.
  - [x] DSN supplied at build time via `--dart-define=SENTRY_DSN=…` (never in the repo). No DSN → Sentry is a clean no-op, so dev/tests/CI send nothing.
  - [x] Private crash data redacted: `beforeBreadcrumb` removes free text and arbitrary non-HTTP data while keeping only safe HTTP method/path/status metadata; `beforeSend` strips query strings, fragments, headers, cookies, account details, tokens, and message text from the event envelope. `sendDefaultPii = false`, tracing off. Pure scrub helpers are covered by focused regression tests.
  - [x] Dev-menu "Throw test error" button (uncaught throw → framework handler → Sentry) for end-to-end verification on device.
  - [x] `flutter analyze` clean; `flutter test` 54/54 green; **release** APK builds with the DSN wired (`flutter build apk --release --dart-define=SENTRY_DSN=…`).
  - [x] **L-18 re-verification:** distinct staging and production Sentry DSNs
    are present only in ignored environment config, both guarded release builds
    pass, and a deliberate staging error arrived with redacted message content
    and the correct `staging` environment label.

  - [x] **Deployment parity recovery (2026-10-02):** staging and production manifests now include the existing authenticated `prepare-message-jobs` function, with a repository contract test preventing function/JWT-policy drift.
  - [ ] **Live check during manual test** (Nastia): on the installed release build, dev menu → "Throw test error" → confirm the event lands in Sentry within ~1 min and carries no message text.

### Step 3.1 — iOS build  `[ ]` ← in progress (owner request 2026-10-15)
> **In progress:** Apple Developer authentication and active Individual membership verified; App Store Connect first-use terms accepted and Apps page accessible. Xcode 26.3 (17C529) installed at /Applications/Xcode.app, selected, license accepted and first-launch components installed successfully. iOS 26.2 SDK available. iOS 26.3.1 arm64 Simulator runtime downloading (8.39 GB); first simulator build fetching Swift packages · 2026-10-15
- Initial iOS target generated in dedicated worktree; not compiled or tested. Configure signing, Firebase/APNs, Google/Apple login, permissions, icon/splash and universal links before acceptance. No TestFlight upload yet.
- **Done when:** every Phase 1 + Phase 2 step passes its "Done when" rubric on an iOS device or simulator.

### Step 3.2 — Universal Links  `[ ]` — **DEFERRED to post-launch**
- **Done when:** invite URLs route into the iOS app via Associated Domains.

### Step 3.3 — App icons, splash, store assets  `[ ]`
- **Done when:** Play Store internal track accepts the build. (TestFlight removed — iOS deferred.)
- **Progress (2026-06-09):** app icon (adaptive) + splash (incl. Android 12) already generated and wired from an earlier session — verified present. Remaining: feature graphic (1024×500, design work, Nastia) + reuse Track A screenshots. Folds into the Step 3.5 listing.

### Step 3.3a — Branded opening animation  `[ ]` ← signed emulator verified; owner-phone review pending
- **Scope:** US-052 / FR-46 — icon-free native cream launch handoff into the exact Blab wordmark assembling as `a → la → bla → blab`, including the intact `a` raising its upper curve from a planted foot, a duplicated `b` hopping over `la`, and `l` plus `a` ducking together as it passes.
- **Done when:** the owner approves the motion and the same cold-start sequence passes on the signed Android release candidate with Reduced Motion verified.
- **Progress (2026-10-10):** implemented directly in Flutter with no Rive/video dependency; bootstrap waits for both real destination resolution and the non-looping sequence. The approved 2.5-second pass starts from a clean cream surface, keeps the `a` intact while its upper form rises from a planted foot, gives `l` its restrained walk, and sends the duplicated `b` over `la` in a clean arc while `l` and `a` duck together by nine percent beneath it. Focused widget checks, targeted static analysis, profile Android packaging, emulator installation, cold/warm launch checks, and visual frame review pass. Owner motion approval was received on 2026-10-10. Signed-release verification remains.

### Step 3.5 — Play Store listing + legal `[ ]` ← in progress
- **Scope:**
  - Feature graphic (1024×500), phone screenshots (from Track A), short description (≤80 chars), long description, app category, content rating questionnaire
  - Data Safety form filled honestly (plaintext-at-rest disclosed, no third-party sharing)
  - Privacy Policy + Terms hosted at a public URL (one-page static is fine for v1)
  - Privacy screen in-app rewritten with the honest v1 posture (no E2EE in v1)
  - Demo account credentials documented for Play reviewer
- **Done when:** Play Console internal release accepted; reviewer flow walkthrough passes locally before submission.
- **Progress (2026-06-09):**
  - [x] **Honesty fix (critical):** the in-app Privacy screen claimed *"Messages are end-to-end encrypted — we can't read them"* — false in v1. Rewritten to the honest posture (secure connection, EU servers, no E2EE yet, no ads/selling). Grep confirms no other encryption overclaim anywhere in `lib/` or `web/`.
  - [x] Privacy Policy + Terms written as hostable pages (`web/privacy.html`, `web/terms.html`) on the existing Vercel host. Honest disclosure incl. the AI translation provider that processes message text, EU storage, Google SSO, scrubbed Sentry diagnostics, deletion path. Contact: me@aswin.sh.
  - [x] In-app legal links wired: auth-screen Terms/Privacy links (were placeholder toasts) + new Privacy Policy / Terms rows in the Privacy screen now open the hosted pages (`url_launcher`, shared `openExternalUrl`).
  - [x] Play listing copy + **Data Safety answers** (matched to the policy) + content-rating guidance drafted in `docs/play-listing.md`. Tester-recruitment invite + tracking in `docs/tester-invite.md`.
  - [x] `flutter analyze` clean; `flutter test` 54/54 green.
  - [x] Privacy + Terms **deployed to production** (2026-06-09) — live at `https://blab-gray.vercel.app/privacy.html` + `/terms.html` (200, verified).
  - [ ] **Nastia's to-dos:** fill the operator legal name in `web/privacy.html` (then redeploy); make the 1024×500 feature graphic; create a reviewer demo account; fill the Play forms using the drafted answers.

### Step 3.6a — In-app Report + Block (Play UGC/CSAE gate) `[x]` — complete
- **Scope:** Play requires social/messaging apps to provide a way to report objectionable content and block another user. Keep message and person reporting. The partner profile becomes a full page; person reporting uses a centered spam confirmation, while message reporting keeps the six-reason bottom sheet. Block requires confirmation, freezes sending in both directions, and keeps the readable chat visible as the V1 recovery surface with an in-place Unblock action. Reports route to the moderation store; no separate blocked-people settings screen is added in V1.
- **Why:** missing report/block is a common Play rejection for social apps; also required by the child-safety (CSAE) standards. Decision 2026-06-09: build before submission.
- **Done when:**
  - Incoming-message long-press exposes the six-reason Report sheet; the full partner-profile page exposes `Report Name` through a spam confirmation plus Block/Unblock
  - Blocking requires confirmation, stops sending in both directions, and replaces the visible chat composer with Unblock
  - Reports are recorded (server) and acknowledged in the UI
  - `flutter analyze` clean, `flutter test` green
- **Progress (2026-06-09):**
  - [x] Migration `20260609000001_reports_blocks.sql`: `blocks` + `reports` tables with RLS (you manage only your own); message-insert RLS now denies a blocked user from posting into a shared chat (via `SECURITY DEFINER` helper `is_blocked_in_chat`, mirroring `is_chat_member` to avoid recursion); `blocks` added to realtime.
  - [x] `ChatService`: `reportContent`, `blockUser`/`unblockUser`, `fetchBlockedIds`, `watchBlockedIds`. `Chat` gained `partnerId` (mapped from the chat-list view).
  - [x] State foundation: realtime `blockedUserIdsProvider`; immediate-send surfaces can exclude blocked partners.
  - [x] UI foundation: incoming-message long-press exposes Report; the partner profile Safety section exposes Report + Block/Unblock.
  - [x] Migration **applied to remote** (`supabase db push`, 2026-06-09) — `blocks` + `reports` + the updated message-insert policy are live.
  - [x] Gesture regression locked (`test/word_gesture_test.dart`): a quick tap on a learning-language word opens the word popup (not the menu); a held press opens the action sheet (incl. Report) and not the popup. Adding Report didn't change the bubble's tap/long-press routing.
  - [x] `flutter analyze` clean; `flutter test` 62/62 green (`test/report_block_test.dart` + `test/word_gesture_test.dart`); debug APK builds.
  - [x] **2026-09-15 approved redesign complete:** report acknowledgements use the passive-success pill; Block uses the concise localized confirmation; the chat stays visible and readable with `You blocked Name · Unblock`; invite reuse preserves the block; a database migration freezes sending for both participants.
  - [x] **2026-09-16 profile/reporting refinement implemented and verified:** replaced the stacked partner-profile sheet with a full page; separated the Signal-style person spam confirmation from the six-reason message report; verified Report spam / Report and block / Cancel in EN/DE/ES/UK on Android. Owner acceptance completed on 2026-09-22.
  - [x] **Device verification complete:** the existing four-interface-language Android evidence covers localized UI and action fit; the 2026-09-22 current-main Alice/Bob replay covers message/person persistence, persistent Unblock state, both-direction send denial, unblock recovery, and blocked-pair invite reuse. Owner approved the combined result.
  - [x] **2026-09-22 current-main replay approved:** message and person reports persisted with the correct evidence; the blocked chat stayed readable; both send directions were denied without persistence; invite reuse kept one chat and preserved the block; unblock restored live messaging in both directions. Baseline: 694 passed, 15 intentional skips. QA records were removed.

### Step 3.6 — Closed testing run (Play policy gate) `[ ]`
- **Scope:** Play now requires solo dev accounts to run a closed test with **≥12 testers for ≥14 continuous days** before production. Lock down tester list early.
- **Done when:** Play Console shows 12+ opt-ins active for 14+ days, no critical crashes, then production unlocks.

### Step 3.4 — Pre-release audit  `[ ]`
- **Done when:**
  - Accessibility re-checked on both platforms (US-033)
  - Crash-free sessions > 99% over 48h of internal use
  - PRD § Open Questions resolved or explicitly deferred with a written note

### Step 2.8 — Share-sheet app intents `[ ]` ← in progress
- **Scope:** wire the share-invite tiles to actually open the chosen app with the invite link pre-filled. Today the tiles just close the sheet and pretend success. Plus add a Copy row back into the share sheet.
- **Done when:** tapping any tile launches the app (or the system share sheet) with the link in the compose field; Copy row reappears below the apps; "Invite sent ✓" snack only fires after the share intent returns success.
- **Progress (2026-06-09):**
  - [x] Tile lineup decided (2026-06-09): **WhatsApp · Telegram · Email · More**. The dead **iMessage** tile (doesn't exist on Android, v1's only platform) was replaced by a **More** tile that opens Android's native share chooser via `share_plus`.
  - [x] WhatsApp (`wa.me`), Telegram (`t.me/share/url`), Email (`mailto:`) tiles deep-link via `url_launcher` with the invite text/link pre-filled. URI builders are pure + unit-tested (`share_targets.dart`).
  - [x] If a named app isn't installed (launch returns false / throws) the tile falls back to the native chooser, so a tap never dead-ends.
  - [x] **Copy link** row added below the tiles — copies the link and swaps to "Link copied · Now paste it in a chat".
  - [x] "Invite sent ✓" snack fires **only** after a real success (launch opened, or chooser completed) — a dismissed chooser stays silent. Snack routes through the global messenger so it shows after the sheet closes.
  - [x] Android 11+ package-visibility `<queries>` added for `https` + `mailto` so the tiles resolve on real devices. `share_plus` + `url_launcher` added.
  - [x] `flutter analyze` clean; `flutter test` 49/49 green (new `test/share_targets_test.dart` + `test/share_invite_sheet_test.dart`); `flutter build apk --debug` succeeds with the new native plugins + manifest.
  - [ ] **Device verification owed** (Nastia's machine): each tile opens the right app with the link pre-filled; Copy works; "Invite sent ✓" only after an actual send.

### Step 2.9 — One chat per pair of people (dedupe invites) `[ ]`
- **Found 2026-06-10 (Nastia, during manual test).** Bug: each accepted invite / pairing between the same two people creates a **new** chat, so Nastia↔Aswin ended up with 3 separate chats. Expected: exactly **one** chat per pair.
- **Scope:** when a user accepts an invite (or pairs by email) with someone they already share a chat with, reuse the existing chat instead of inserting a new one. Likely touches `claimInvite` / `pairWithEmail` (and possibly a uniqueness guard at the DB level on the member-pair).
- **Open question (decide at build time):** what happens to the learning language on re-invite — keep the existing chat's language, or update it to the newly chosen one? (Re-invite is often a "let's also do language X" intent.) Surface, don't silently decide.
- **Done when:**
  - Inviting / pairing with an existing contact opens the existing chat, no duplicate tile
  - Existing duplicate chats handled (migration or in-app merge/cleanup decision noted)
  - `flutter analyze` clean, `flutter test` green, verified on device with two accounts

### Step 2.10 — Chat modes (Normal/Practice) + Known Languages `[ ]` ← in progress
- **Visual refresh design:** `docs/superpowers/specs/2026-08-23-chat-practice-mode-ui-refresh-design.md`.
- **Scope:** replaces the old "show translations and corrections" toggle with an explicit per-chat Normal/Practice mode switch, plus a new Known Languages profile setting so a reader's own fluent languages never get run through translation. Normal mode shows each message untranslated in its original language (or translated once, silently, if the reader doesn't know it) with no inline aid; Practice mode adds the translate/play-sentence icon beside the bubble, expand/collapse, and inline word corrections. Built across a 12-task plan (`.superpowers/sdd/2026-08-11-modes-known-languages/`): schema (mode + known_languages columns, translation retargeting), `KnownLanguagesScreen` + Profile row, `Chat.mode` + `ChatService.setChatMode`, `ChatModeNotifier` replacing `ShowTranslationsNotifier`, top-of-chat mode toggle with a reset signal that collapses expanded bubbles on switch, display-rule rewrite so the translation target is derived from mode + known languages, `MessageLearningContent` single-lane-default rewrite, bubble layout with the icon beside (not inside) the bubble, and split tap targets for corrected vs. struck-through words.
- **Done when:**
  - Creating a fresh chat opens in Practice mode by default; toggling to Normal and back collapses any expanded bubble and closes open popups.
  - In Profile, a known language can be added and set primary.
  - In Normal mode, a message in a known language shows original-only with no translate icon; a message in an unknown language shows translated with no icon either.
  - In Practice mode, the translate icon appears beside the bubble (left of incoming, right of outgoing), expands/collapses, and swaps to the play-sentence icon when expanded.
  - Tapping a corrected word opens the word popup; struck-through correction text has no tap action.
  - `flutter analyze` clean, `flutter test` full suite green, `flutter build apk --debug` succeeds, manual device pass on the above confirmed by the owner.
- **Progress (2026-08-11):** Tasks 1–12 implemented, each task-reviewed (3 real bugs caught and fixed pre-merge: a `chat_list` view losing its SELECT grant, the long-press reaction-row rect including the new icon, and correction tap targets merging multi-word runs). A final whole-branch review then caught a fourth, more serious issue — the client was still sending `profiles.interface_language` where the server now expects the reader's primary known language, breaking translation for anyone whose primary known language differs from their interface language (the feature's own motivating case) — fixed in the same pass, along with 4 smaller cross-task gaps (`_QuotedReply` not respecting mode, normal-mode loading/error chrome, popups not closing on mode switch, the play-sentence icon not actually playing audio). Merged to `main` (`8b18bdf`); `flutter analyze` clean, `flutter test` 298/298 green on the merged result.
- **Follow-up (2026-08-11):** the silent-failure regression noted above is fixed (`bbdf3d2`) — normal mode now only suppresses the loading shimmer, not the error/retry chrome, so a genuine translation failure for an unknown-language message still shows "Translation unavailable" + Retry. `flutter analyze` clean, `flutter test` 298/298 green.
- **Follow-up (2026-08-12):** the three device-pass findings in `docs/superpowers/specs/2026-08-11-mode-display-fixes-design.md` are fixed. (1) Both modes now render a single plain lane while a translation resolves — the delayed shimmer widget is gone. (2) Practice mode's per-word tap padding is removed so the same message is exactly the same height in both modes (asserted by a widget test); word tap targets are unchanged, since each word's box already spans the full line. (3) Normal mode stops translating what the reader can already read: `request_message_translation` returns "no aid needed" without calling the provider when a prior resolution recorded a source language the caller already knows (migration `20260812000001`), and error/retry chrome now only appears when the app positively knows the reader can't read the message. `flutter analyze` clean, `flutter test` 303/303 green, `supabase test db` green for `translation_security` (28 assertions incl. 4 new for the bypass).
  - [ ] Make outgoing bubbles right-aligned while retaining the same 12px edge margin as incoming bubbles; verify it on device.
  - **Progress (2026-08-18):** outgoing rows now right-align; the 12px right-edge margin remains so both sides keep matching breathing room. Focused bubble-layout regression check remains required after this adjustment.
  > **Blocked:** manual on-device pass for the "Done when" bullets above still owed — no emulator/device access during implementation. · 2026-08-11
- **Deploy (2026-08-12):** production (`bhzcexhebjszwyqvcsxs`) was **7 migrations behind** — private read-state visibility, contextual translation, message reactions, media attachments, the reactions check fix, the whole modes/known-languages migration, and the new bypass. Pushing was blocked by a production-only migration (`20260723000001`) that had been applied by hand and never existed in the repo: a `waitlist_signups` email-capture table for the web landing page. Reconstructed it from the production schema into `supabase/migrations/20260723000001_waitlist_signups.sql` (idempotent, no-op against production) rather than repairing history, so both sides now agree. All 7 migrations applied and `translate-message` redeployed; `supabase migration list --linked` shows nothing pending and nothing remote-only. Note: `20260729000001` clears `message_translations`, so production's translation cache was emptied and rebuilds on demand.

### Step 2.11 — Message lifecycle and translating state `[x]`
- **Design:** `docs/superpowers/specs/2026-08-12-translating-state-animation-design.md`. Interactive reference: `docs/superpowers/prototypes/translating-state.html` (open in a browser).
- **Scope:** defines the full message lifecycle across sent, translated, corrected, unchanged, ambiguous, failed, incoming, edited, deleted, mixed-content, photo-caption, cached, mode-switch, and reduced-motion states. The approved design uses a 350ms glyph-only wave, a subtle arrival motion, measured clear → reshape → land transition, final inline retry row, and no duplicated text. See the design for all mode, cache, form-choice, and error details.
- **Done when:**
  - Sending in practice mode follows the approved under-180ms / 180–350ms / over-350ms branches; a slow message waves across glyphs only.
  - The two languages are never on screen at the same time, and no text is visible while the bubble is changing size.
  - The bubble reaches its final size in one move (width and height together) and does not resize again once the translated text has landed — verified with a translation that is longer than the original and one that is shorter.
  - A language-help failure retries quietly once for no more than 10 seconds, then preserves the original with the approved Retry row; delivery failure remains separate.
  - With reduced motion enabled, the line changes in one step with no band and no wave.
  - Incoming, photo-caption, mixed-content, edit/delete, cache, mode-switch, grammatical-form, and reduced-motion rules pass the design's manual device matrix.
  - `flutter analyze` clean, `flutter test` green, manual device pass on the above confirmed by the owner.
- **Progress (2026-08-25):**
  - [x] Implemented the outgoing Practice 180/350 ms branches, glyph-only wave, measured empty clear → reshape → land transition, and unchanged-result bypass.
  - [x] Translation starts only after delivery; one quiet retry is bounded by a shared 10-second deadline, while delivery failures remain separate.
  - [x] Incoming text and captioned photos stay hidden until language help resolves; final failure reveals the original with Retry, and retry waves over that now-visible original.
  - [x] Protected-only content skips processing; mixed content keeps protected tokens in the provider contract.
  - [x] Cache hits/off-screen completions skip replay, mode/edit/delete changes cancel stale motion, finger scrolling defers visible resolve, and reduced motion uses static status/direct swap.
  - [x] Localized translating/checking/failure states added for English, German, Spanish, and Ukrainian; automated Flutter checks pass.
  - [x] Owner device matrix passed on the Samsung Galaxy S25: longer/shorter results, mixed emoji, correction, incoming Normal, retry, caption, mode switch mid-wave, cache reopen, reduced motion, edit/delete, off-screen completion, concurrent sends, and grammatical-form transitions are confirmed.
- **Follow-up (2026-09-11):** Incoming translation misses now reuse the outgoing message lifecycle: the two neutral placeholder lines inherit the same 180/350 ms branches, line-only wave, empty reshape, and translated-text landing without revealing authored text. One pending incoming message no longer adds a redundant status row; two or more retain one accurate count. Widget coverage proves normal motion, reduced motion, cache behavior, and independent simultaneous messages. Android emulator evidence and the reproducible device preview are retained in `docs/qa/2026-09-11-message-lifecycle-parity/`.

### Step 2.11a — Incoming translation readiness + stable unread position `[ ]` ← in progress
- **Found 2026-08-28 (Alice/Bob local-device review).** A closed-chat burst is translated only after the recipient opens the chat. Three background requests finish independently, so held incoming rows appear in an unpredictable order with no header status. Their collapsed geometry can also be counted as visible and marked read before the translated message is actually shown; later row expansion and mode reflow move the reader's place.
- > **Blocked:** The linked hosted Blab Supabase project is currently `INACTIVE`; the migration push times out while creating its login role. Local schema and Samsung S25 verification continue, but hosted rollout awaits project recovery. · 2026-08-28
- **Scope:** US-044, US-045, FR-38, FR-39. Pretranslate both Normal and Practice views for the recipient before chat open; hydrate persisted results on entry; represent genuine remaining misses as normal incoming bubbles whose two `#EAE6E0` placeholder lines use the shared message lifecycle. One pending message has no separate label; two or more show one `Translating N messages…` group count. Resolve each ready message oldest-first without waiting for the rest. Count an incoming message as read only after real content crosses the 50% visibility threshold, while reaching the bottom marks every resolved incoming message through the latest as read. Open at the oldest unread message behind a centered `N new messages` divider and preserve the reader's place across mode switching.
- **Done when:**
  - Send at least 20 messages while the recipient is outside the chat; opening shows cached final results without random late arrivals under normal conditions.
  - A genuine remaining miss keeps a stable placeholder slot; bursts retain one group count, and each ready result resolves oldest-first without blocking later successes.
  - Hidden/pending incoming content never creates a read record; the record appears only after the final message is visibly read.
  - Initial entry anchors at the oldest unread message; switching mode retains the same visible message and relative position.
  - Successful translations survive chat close, app restart, and later history paging for the same language pair.
- **Progress (2026-08-28):**
  - [x] Fresh debug build launched on the connected Samsung Galaxy S25, logged into Alice's local account, and opened the persisted Bob chat in Practice mode with the existing history and photo visible.
  - [x] Focused readiness, cache, pagination, read-state, and lifecycle checks pass (46 tests); `flutter analyze` is clean and the debug APK builds successfully.
  - [ ] The 20-message unopened-chat burst, pending skeleton timing, unread-anchor movement, and mode-switch geometry still need the owner matrix.
  - [x] Account-scoped cached chats and messages now render before a stalled server request completes, so a temporary data interruption no longer traps the Chats or chat-history screen on skeletons.
  - [x] A server delivery worker now prepares viewer-specific results oldest-first before chat open, with bounded concurrency, independent retries, permanent/stale settlement, and periodic recovery. On the connected Galaxy S25, 20 messages sent while Alice stayed on Chats opened as 20 final German bubbles in order with no skeletons or late random arrivals.
  - [x] Reliability repair (2026-08-31): page hydration no longer launches provider work for every uncached message while the delivery queue is already preparing it. It now rechecks persisted results, leaving live recovery only to a bubble a person is actively viewing. A cache result that lands just after the ten-second visual boundary now replaces Retry automatically. Focused translation and chat-history checks pass. In the local browser on 2026-09-01, Bob's fresh `The window is open.` message settled as `La finestra è aperta.` without Retry; the immediate repeat, `The room is quiet.`, settled as `La stanza è silenziosa.` without Retry. Owner confirmation remains open.

### Step 2.11b — Private learning-language timeline `[ ]` ← in progress
- **Scope:** US-046, FR-40. Replace the single history cutoff with a private per-participant language timeline. Completed messages retain the learning-language result that was active for that viewer; a language change inserts the centered private marker `Now learning [language]` in the same quiet treatment as a date label, visible in both modes and never sent to the partner. Work already attached to an older message finishes in that older language above the new marker; messages delivered after the marker use the new language.
- **Done when:**
  - Changing German → Spanish preserves completed German history and uses Spanish for every message below `Now learning Spanish`.
  - Pending German work for a message above the marker can finish only as German; messages below `Now learning Spanish` can finish only as Spanish, and a mismatched late result is discarded.
  - Alice's timeline and result variants persist in Supabase, remain private from Bob, and survive restart/history paging.
  - Switching modes keeps the same marker geometry and does not move the reader's place.
- **Progress (2026-08-28):**
  - [x] Local schema smoke check confirms per-participant timeline, revision, private package RLS, and stale-job cancellation functions exist; the app reads the timeline through a viewer-scoped query.
  - [x] Fixed and device-verified the 2026-08-29 history regression: every bubble now selects its saved viewer-language revision, prepared historical results win over late live retries, replies use the quoted bubble's era, and a successful language change refreshes the private marker timeline immediately. On the connected Samsung Galaxy S25, the Ukrainian era remained Ukrainian after English and German switches, while `Now learning English` and `Now learning German` appeared at their saved boundaries.
  - [x] The last verified private timeline now persists in an account-scoped device cache and paints immediately during a stalled data request. With the local data service deliberately unavailable, the Samsung S25 reopened Alice's Bob chat from cache and retained both `Now learning English` and `Now learning German`; Bob cannot read Alice's cached timeline.
  - [ ] German → Spanish history retention and private marker behavior still need the owner matrix on the connected device.
  - [ ] **Regression repaired locally (2026-08-31):** new memberships now receive their private revision-1 language boundary, and an existing membership missing that boundary is recovered before its first switch. The browser reproduction's Alice and Bob histories now resolve to their original languages; database and app-level regressions pass. The remaining owner browser/device pass is tracked as L-25.
  - [x] Codex-browser verification from Bob's fresh session: messages above `Now learning Dutch` remained in German in both directions, while Bob's new message below the marker resolved in Dutch. Owner confirmation is still required before this step can close.
  - [x] Empty-history first-switch check: a freshly created Alice/Bob chat recorded Bob's initial German boundary and then Spanish boundary before any message existed; the empty state immediately changed to Spanish. The first post-switch message resolved as Spanish after retry, confirming the new era also works end-to-end.
  - [x] Follow-on Bob browser check: after Spanish → French, the existing `Hasta pronto.` bubble stayed Spanish above `Now learning French`; three later messages resolved in French below it. Two required the visible Retry action before resolving, while the third completed on its first attempt; the history boundary is correct, but first-attempt translation reliability remains an open separate issue.
  - [x] Third-era Bob browser check: after French → Dutch, the existing Spanish and French bubbles stayed in their own eras above `Now learning Dutch`; two later messages resolved directly in Dutch below it.

### Step 2.12 — Automatic grammatical forms + translation preferences `[ ]` ← in progress
- **Local verification (2026-09-11):** Complete-note redesign implemented and packaged for Android/web. Alice browser/Bob emulator verified recipient identity, Change → existing preferences, annotated-message correction, future masculine output, no repeated note and restart persistence. 37 focused Flutter checks and 4 new server checks pass. Independent bounded review clear. Evidence: `docs/qa/2026-09-11-automatic-forms/README.md`. Owner acceptance/full matrix remain pending; newly found canonical-form Chats preview mismatch and existing false-success Retry defect stay open.

- **Design:** `docs/superpowers/specs/2026-09-11-automatic-grammatical-forms-design.md` supersedes the 2026-08-14 chooser and 2026-09-10 expiring correction window.
- **Scope:** US-042, FR-34, FR-35. Complete automatic form: saved preference, name suggestion, feminine fallback. One quiet note per participant/chat; Change opens existing Translation preferences. Retain authored-form learning, account/private preference scope, tone and the full 11-language/caption matrix.
- **Done when:**
  - Complete sentences have no grammatical gaps or word-choice containers; ambiguous names use feminine without neutral rewriting.
  - One localized note names the correct participant; incoming you is the viewer and I is the author. Change opens existing preferences.
  - The annotated message and future messages follow preference changes even after another message; all other completed snapshots stay frozen. Clearing preferences restores a complete suggested form.
  - A first authored form is learned silently; later opposite authored forms receive the normal visible correction until the preference changes in settings.
  - Self form works account-wide; partner fallback stays private to the one-to-one relationship; tone stays per chat.
  - Translation preferences expose all three controls with correct scope and allow clearing a form to `Not set`.
  - Content QA passes for all 11 languages, including linked French/Hindi agreement, Tamil third-person forms, and no unnecessary form note in English/Turkish.
  - Accessibility, automated checks, and a manual device pass satisfy the full US-042 checklist.

### Step 2.13 — Chat UI refresh + simple long press `[ ]` ← in progress
- **Design:** `docs/superpowers/specs/2026-08-24-chat-ui-refresh-simple-long-press-design.md`.
- **Scope:** US-015…US-021, US-030, US-033, US-041; FR-13…FR-17, FR-25, FR-28, FR-31, FR-32, FR-37. Replace the per-message translation control with mode-aware long press, finish visible-text Copy/Reply, Edit, deletion, receipt, failure, icon, localization, and photo/caption behavior for launch.
- **Done when:**
  - Word tap, empty-padding tap, message long press, tap-outside, scroll dismissal, and swipe-to-reply follow the approved gesture priority without flashing or leaving stale selection UI; the reaction row sits below by default, moves above when needed, and overlaps only a viewport-filling message.
  - Practice reveals the primary-known-language line and offers Listen; Normal conditionally offers Original with open/closed-eye states.
  - Outgoing/incoming text, caption, and photo-only action matrices match the spec; five-action English, German, Spanish, and Ukrainian rows do not clip at default text size, and enlarged text wraps through 200%.
  - Copy and Reply always use the primary displayed text; Reply and photo Reply use the approved composer and quote treatments.
  - Edit opens the keyboard, preserves its draft through navigation, updates the same bubble, refreshes language help only when required, and shows permanent `edited · time · receipt` metadata.
  - Delivery failure, translation failure, reactions, and Reply coexist with the approved text-only rows and spacing; no warning/Retry icon remains.
  - Clock → single gray check → double gray check passes on two accounts; Read receipts OFF emits no read event and never reveals read state.
  - Delete confirmation removes the outgoing message for both people with no tombstone or Undo.
  - Manual Android device pass covers Normal/Practice, both directions, four interface languages, photo/caption states, failures, editing across navigation, and read-receipt ON/OFF.
- **Out of scope:** post-launch vertical action list, fancy selected-message animation/scrim, edit history, audio messages, and a separate device-received receipt state.

### Step 2.14 — Hindi and Tamil reading script `[x]`
- **Design:** `docs/superpowers/specs/2026-09-14-hindi-tamil-reading-script-design.md`.
- **Scope:** US-050, FR-44. Add one account-wide, native-default Reading script choice for Hindi and Tamil. Reuse the current Translation preferences row and checkmarked bottom sheet in Profile and chat, render complete cached Romanization only for Blab-generated learning text, preserve exact authored/Original text and native audio, and keep the language-selection sheet unchanged.
- **Done when:**
  - Profile and eligible chat preferences expose one synchronized Reading script row with the approved contextual copy; it hides outside Hindi/Tamil and restores the saved value when eligible again.
  - Hindi and Tamil generated sentences, corrections, reply previews, and word descriptions switch both current and eligible past content between native script and English letters without new translation work.
  - Incomplete Romanization keeps the complete native sentence; punctuation/protected content remains intact and no mixed-script fallback appears.
  - Native and Romanized authored input remains exact and is never corrected because of the selected reading script; word audio continues to pronounce the native-language word.
  - Automated preference/rendering regressions, the complete Flutter suite, static analysis, and the Alice-browser/Bob-Android Hindi/Tamil matrix pass.
  - Final browser and Android screenshots are sent for owner review and explicitly approved.

### Step 2.15 — Language and localization QA `[x]`
- **Design:** `docs/superpowers/specs/2026-09-14-language-localization-qa-design.md`.
- **Plan:** `docs/superpowers/plans/2026-09-14-language-localization-qa.md`.
- **Scope:** every user-facing screen and state in English, German, Spanish, and Ukrainian; all eleven Learning Languages; every Primary Known Language; word descriptions; word and sentence audio; account/language switching; normal and 200% text size.
- **Language contract:** Interface Language controls interface copy only. Primary Known Language controls Normal-mode translations, word descriptions, and correction explanations. Learning Language controls Practice-mode output plus word and sentence audio.
- **Done when:**
  - All eight interface batches complete the screenshot → owner feedback → approved fix → retest cycle, with four to eight real-app screenshots per packet.
  - All eleven Learning Language packets pass sentence translation, correction behavior, word descriptions, word audio, and sentence audio, or record an owner-accepted device limitation.
  - Primary Known Language switching refreshes Normal translations, word descriptions, and correction metadata without stale content; Interface Language switching changes interface copy only.
  - Every supported interface error is localized, no raw backend error is visible, and critical UI remains usable at 200% text size.
  - Alice in Chrome and Bob on Android pass the final two-client regression, automated localization gates pass, and the owner explicitly approves the final evidence.
  - Approved work is committed and pushed to `feat/localization`.
- **Completion:** B01A through B08, all eleven Learning Language packets, and K01 Primary Known Language switching were approved after real-client review. The final engine matches that approved revision exactly and is integrated through one forward-only cache migration. Clean-main verification passed 116 translation-engine checks, 196 database checks, 11 local integration checks with 3 provider-only skips, 786 Flutter checks with 15 environment-only skips, static analysis, formatting, and Android release packaging. Supported-build Notifications delivery/tap remains a separate physical-device gate.

### Step 2.16 — Shared mistakes for matching learning languages `[x]`
- **Design:** `docs/superpowers/specs/2026-09-30-shared-mistakes-matching-language-design.md`.
- **Scope:** US-015, US-043; FR-13. Persist whether both participants had the same Learning Language when each new message was created. In Practice, an eligible incoming correction reuses the existing inline correction marks. Struck-through text has no explanation action for either participant; corrected words retain standard word help. Mismatched and pre-feature messages remain clean; later language changes never rewrite history.
- **Done when:**
  - Message creation atomically persists matching-language eligibility, including deterministic ordering against a simultaneous language change.
  - Text messages and photo captions preserve eligibility across retries, edits, reloads, offline idempotent sends, and later language changes.
  - Incoming Practice corrections show marks only for eligible messages; outgoing corrections, Normal mode, clean text, failures, and mismatched-language messages remain unchanged.
  - Focused database and Flutter regressions, the full automated gate, and a two-participant true/false/true language-switch check pass.
- **Automated verification (2026-09-30):** Formatting, shell syntax, static analysis, and 708 Flutter tests pass with 15 documented environment-only skips. A fresh local reset applies the migration and the six-check matching-language database contract passes. The repository-wide database suite and local integration retain their existing translation-contract failures; both failure sets reproduce unchanged on the untouched `feat/localization` branch.
- **Real-client verification (2026-09-30):** Alice in Chrome and Bob on Android passed the complete German → Spanish → German sequence. The persisted eligibility values were `true → false → true`; earlier shared marks remained visible after the switch; the mismatched-period message stayed a clean Spanish translation; Normal mode stayed clean; and switching back restored incoming correction marks. The first live provider request rejected a valid correction as `openrouter_incomplete_correction`, so that first bubble used a local prepared-result fixture for UI proof; the later mismatched and switched-back messages completed successfully through the live provider. This provider reliability finding is separate from the shared-mistakes visibility contract. After removing explanations, a fresh browser build confirmed struck text is inert for both Alice and Bob while corrected-word help still opens; the updated Android debug APK also built, installed, and launched successfully. See `docs/qa/2026-09-30-correction-explanation-removal/README.md` for the exact evidence boundary.

### Step 3.7 — Static invite landing + Android App Links `[ ]` ← in progress — **PARTIAL (closed-test); remaining work required before public launch**

- **Owner deferral (2026-09-10):** Owner explicitly deferred testing automatic installed-app invite opening until after launch. Keep this test unverified and unchecked, not passed; original signing/matching-app prerequisite still applies when resumed. This deferral does not approve or complete the separate Play install → signup → invite continuation test. Existing local no-expiry, failure/retry, conditional browser/emulator and approved sharing evidence remains valid; source is committed and pushed.
- **Independent fallback test (2026-09-10):** No existing signed APK/AAB was found locally or in GitHub releases/artifacts. With temporary Android user link selection, a fresh Alice invite opened Bob Link QA’s existing chat, Bob’s new message reached Alice’s browser, and a cold-start repeat reopened the same chat. User selection was restored to disabled afterward; no forced verification or production debug certificate was used. This is conditional journey evidence, not automatic association or Play proof. See `docs/qa/2026-09-10-self-test/README.md`.

- **Google association validated (2026-09-10):** Digital Asset Links reports `linked: true` for loveblab.com and the approved controlled release identity. Original key files are still absent and bounded 1Password access did not respond; matching-device verification remains blocked on the saved backup, not website publication.
- **Association published (2026-09-10):** Owner README commit `fefed30` triggered successful Vercel publication. Live `https://loveblab.com/.well-known/assetlinks.json` now returns HTTP 200 JSON for `blab.nastia.ez` with the approved controlled release certificate. Publication blocker resolved. Matching signed-app/no-override device verification and Play app-signing/install gates remain open; the current debug-signed emulator is not authorized by this release certificate.
- **Association fix prepared/pushed (2026-09-10):** Landing repository main `db051ec` now contains the root association for the owner-approved controlled upload/release certificate, explicit JSON/cache headers, and regression coverage (failed before file addition, all four checks pass afterward). Homepage hash unchanged. GitHub-to-Vercel publication failed: `Git author aswinckr must have access to the project on Vercel to create deployments.` No direct Vercel credentials are available. Original upload signing material is absent; no current debug fingerprint was added to production trust. Owner-triggered publication and restored original signing material (or verified Play app-signing certificate for the intended Play binary) are needed before a no-override device retest can pass. No completion claimed.
- **Default installed handoff failed (2026-09-10):** Actual browser hyperlinks to Alice's real invites opened the public fallback with Blab installed, both before and after diagnostic user-link approval was removed. Association endpoint remains 404; Android status 1024 is unverified. Temporary manual approval allowed isolated downstream flow checks but is not the fix or a verified-link pass. No production association or signing change made.
> **Blocked:** Private Play installation awaits restored original upload-signing files, completed production environment settings, hosted-service verification and Play track access. The live loveblab.com association currently returns 404; the invite fallback remains 200. Actual Play app-signing certificate is needed for verified links. · 2026-09-10
- **Live verified (2026-09-09):** Owner commit `01e2651` triggered successful Vercel production publication. Both `https://loveblab.com/i/preview` and `https://blab-landing.vercel.app/i/preview` return the approved invite template (HTTP 200). Live mobile browser verification confirms the logo asset, homepage navigation, preserved Android install referrer, and no horizontal overflow at 390×844. Screenshot: `docs/qa/2026-09-08-invite-flow/screenshots/29-live-invite-page.png`. Homepage SHA-256 remains unchanged. Publication access blocker is resolved; store listings, Play signing association, and installed-app handoff remain release gates. Owner only confirmed saving the GitHub update, not the release/manual-test rubric.
- **Publication preparation (2026-09-08):** Located the recovered `blab-landing` site from Telegram’s landing-page topic and confirmed its homepage is byte-identical to both live domains. Preparing the approved invite page in that separate site without changing its homepage. The current GitHub identity cannot access `nastiaez/blab-landing`, and Nastia’s existing Vercel project is not available in the connected account; publication remains pending access.
- **Prepared (2026-09-08):** Added the approved invite template, black logo, and `/i/:token` rewrite to the recovered landing site; all three recovery tests and direct route/logo/referrer checks pass. Homepage, signup forms, and existing image assets are unchanged. No live deployment or GitHub push performed.
- **Access verified (2026-09-09):** `aswinckr` now has WRITE access to `nastiaez/blab-landing`; the recovered homepage commits are present on `main` and the local remote is configured. No Vercel deployment statuses or check runs are visible on the latest commit. The personal Vercel profile has no local credentials, so project membership and Git connection cannot yet be verified.
- **Publication attempted (2026-09-09):** Pushed the approved invite page, logo, and rewrite to `nastiaez/blab-landing` main at `7d89f47`. Recovery checks (3/3), route/logo/referrer validation, and unchanged-homepage checks passed. Vercel automatically created Production deployment `6351401730`, proving the Git connection works, but returned `failure: Deployment was blocked`. The detailed deployment page requires Vercel sign-in; no more specific reason is exposed by GitHub. Both public `/i/preview` routes still return 404; the homepage remains byte-identical.
- **Status:** a temporary static landing + verified Android App Link shipped 2026-06-07 on `blab-gray.vercel.app` with a debug signing fingerprint. It must be replaced by the approved `loveblab.com` launch presentation and release signing setup.
- **Scope:** ship the single static landing from `2026-09-07-invite-flow-redesign-design.md` on the permanent invite domain and verify Android App Links. The page must never validate, personalise, claim, or show expiry/claimed states; Blab remains the token authority.
- **Done when:**
  - `loveblab.com` serves `i/{token}` from the approved static template and its black logo links to `https://www.loveblab.com/`.
  - `.well-known/assetlinks.json` hosted at the root, listing the Play Store package id + signing fingerprint, verified via Google's App Link verification API.
  - Installed Android app opens a valid invite in Blab; a no-app recipient sees the static `You’re invited to Blab` page with equal App Store and Google Play buttons.
  - The no-app path preserves the invite through Android installation so normal sign-up can claim it afterward.
  - Old `blab://` scheme remains supported for backwards-compatibility with closed-test invite links already in flight.
- **Out of scope (v1):** dynamic recipient web pages, browser-side validation, web invite-state errors, email capture, and iOS Universal Links.

---

## How to use this file

1. Open the topmost unfinished step.
2. Read its **Scope**, then re-read the linked US in `prd-blab.md`.
3. Implement.
4. Run the "Done when" rubric on a real device or emulator.
5. Flip `[ ]` → `[x]` only after every bullet passes.
6. Commit. Move to next step.

Do not start Step N+1 until Step N is fully `[x]`.

---

## Changelog

- 2026-12-30 — FR-13 (28671): notice v3 authorizes preparation of new direct and group text in Normal and Practice via the guarded EU Vercel-to-OpenAI route only. Keep original display rules, notice v1/v2 scope, and deletion retention unchanged.

- 2026-12-29 — BLA-157 (US-014) in progress: fit the existing chat settings menu to its localized rows, align both chevrons, and keep the selected language beside its chevron. Preserve both current actions and wrap only when the screen or text size requires it. Keep the Normal/Practice switch immediately before ⋮ at standard text size; preserve the accessibility reflow when it does not fit. Approved preview (28357); 32 localized geometry cases cover both modes, chat types, standard text, and 200% text. Native verification remains open.
- 2026-12-03 — Android chat attachment picker (approval 24546): use the system picker or document fallback without media-library access; retain Camera and the existing photo preview and send flow. Native review and closed-test delivery remain separate gates.
- 2026-10-10 — Added and owner-approved the app-owned Blab opening animation from the exact orange wordmark vectors: `a → la → bla → blab`, with an intact reacting `a`, walking `l`, and duplicated `b` hopping over `la` while those letters duck together. Replaced the old completed-wordmark native splash with an icon-free warm cream surface, coordinated animation completion with the real onboarding resolver, limited playback to cold process launches, and added Reduced Motion/static fallback coverage. Focused tests, profile packaging, emulator install, cold/warm launch checks, and frame-by-frame review pass; signed-release verification remains open.
- 2026-10-02 — Recovered the owner-approved translation reliability engine from the mixed localization branch onto current `main` without its screenshots, draft plans, or stale UI documents. Consolidated eight historical cache revisions into one forward-only migration and updated database fixtures to the final contract. The recovered core is byte-identical to the approved revision; 116 translation-engine checks, 196 database checks, 11 local integration checks with 3 provider-only skips, 786 Flutter checks with 15 environment-only skips, static analysis, formatting, and Android release packaging pass.
- 2026-09-30 — Approved and started Step 2.16: when both participants had the same Learning Language at send time, Practice shares the author's correction marks. Eligibility is stored once per message; mismatched, legacy, and later language eras stay unchanged.
- 2026-09-30 — Implemented Step 2.16 in an isolated branch with a server-owned send-time eligibility snapshot, legacy-safe message/offline transport, and conditional incoming Practice correction rendering. Focused database and Flutter contracts, static analysis, formatting, shell syntax, and the 708-test Flutter suite pass. Kept the step open for the real two-client sequence; unrelated full-database and integration failures were reproduced on the untouched branch.
- 2026-09-30 — Completed Step 2.16 after Alice/browser and Bob/Android passed the real German → Spanish → German sequence, including stable old history, clean mismatched output, clean Normal mode, and restored sharing after switching back. Recorded one separate intermittent OpenRouter correction failure without treating fixture-assisted UI evidence as a live-provider pass; the next two messages completed live.
- 2026-09-30 — Owner removed correction explanations from both sides pending a better future explanation feature. Struck-through text is now display-only; corrected and unchanged words retain standard word help.
- 2026-09-30 — Verified the explanation removal with 53 focused widget tests, 706 full-suite Flutter passes plus 15 environment-only skips, clean analysis/formatting, and a fresh browser build for both author and recipient. The updated Android debug APK built, installed, and launched; the session did not expose the emulator window as a controllable screenshot surface, so no fresh Android interaction screenshot is claimed.
- 2026-09-30 — Completed the publication gate for the isolated onboarding/auth and first-time empty Chats branch: 787 Flutter checks passed with 15 environment-only skips, 35 database checks passed, static analysis/formatting/diff checks were clean, and the debug Android APK built successfully.
- 2026-09-30 — Isolated the owner-approved onboarding/auth refresh and first-time empty Chats activation from unrelated local icon and shared-learning work for publication. The empty Chats shell keeps the incumbent Blab logo, tabs, and warm cream canvas while replacing only the central illustration, copy, and Invite a friend action.
- 2026-09-30 — Applied the owner-requested onboarding consistency pass and selected Ukrainian Welcome copy. The refreshed flow retains the production-safe legacy fallback while configured-device Google auth, the real two-account invite journey, final overlay review, and complete owner acceptance remain open.
- 2026-09-23 — Updated the zero-chat activation state with the approved two-friends illustration, value-focused copy, one Invite a friend action, and no duplicate floating plus while the list is confirmed empty.
- 2026-09-16 — Expanded B07A after owner feedback to audit every chat-owned error and conditional state. Catalog-backed history, send/retry, translation/checking, edit/report, block/unblock, gallery-permission, and no-photo messages exist in EN/DE/ES/UK, but three failure branches still hardcode English: photo-picker launch plus grammatical-form and reading-script saves. Ukrainian B07 send/delete/report/edit/language-save/block/photo-permission copy still uses formal plural. Mode tips, empty-chat copy, camera/caption labels, and accessibility labels are also hardcoded English. No repair made before owner confirmation of the expanded scope.
- 2026-09-16 — Captured B07A on one stable real-client fixture in EN/DE/ES/UK. Header mode and date labels localize, but the unread divider and private language-history markers remain English; language names remain English in the composer and menu; `Translation preferences` remains hardcoded; the learning-language sheet heading, helper, and all language names remain English outside English. Ukrainian guidance and several source-audited B07 errors still use formal plural. No repair made before owner review.
- 2026-09-16 — Owner approved B06 Chats and invite localization. Relative time and the new-connection preview follow Interface Language; invite creation, loading, failure, retry, native share/email copy, recipient resolution, and fallback states use the EN/DE/ES/UK catalog. Ukrainian keeps `Чати` and uses informal singular copy. The full Flutter suite passes 589 checks with 15 environment-gated skips, static analysis is clean, and the installed Android APK matches the verified build. Final DE/ES/UK review screenshots fit without clipping.
- 2026-09-15 — Captured B06 Chats list and invite creation in EN/DE/ES/UK on the verified Android build. Localized Chats/Profile labels fit, but relative timestamps remain English-style and the new-connection preview is hardcoded English. The invite creator remains fully English in DE/ES/UK; source audit confirms its loading/failure/retry, share payload, recipient-resolution, and fallback states are hardcoded too. No repair made before owner review.
- 2026-09-15 — Owner approved B05B2/B05C in all four Interface Languages. Added one visible password rule across signup, reset, and change-password: concise localized `At least 6 characters` guidance beside the relevant field, replaced by the strength meter after typing begins; short-password errors are action-oriented, the reset filler paragraph is removed, and weak strength is no longer a hidden rejection rule. Ukrainian reset heading is informal `Установи новий пароль`. After visual feedback, the hint and strength states were aligned in the same compact six-pixel slot beneath the field; the layout regression failed at the old 18-pixel gap and passes after the repair. The full Flutter suite passes 583 checks with 15 environment-gated skips, static analysis is clean, and local Supabase accepted then deleted a disposable six-character lowercase-password account.
- 2026-09-15 — Captured B05B2 new-password form and empty-submit validation in EN/DE/ES/UK on the verified Android build. English, German, and Spanish are natural and all layouts fit. Ukrainian still uses formal plural `Установіть`, `Виберіть`, `запам'ятаєте`, and `Використайте` in the heading/helper; recommended informal singular equivalents. No repair made before owner review.
- 2026-09-15 — Owner approved the revised B05B1 password-recovery request and confirmation flow in EN/DE/ES/UK, including attached email wrapping and the supplied pixel mailbox illustration. B05B2 new-password states are next.
- 2026-09-15 — Revised B05B1 after owner feedback: removed the forced line break before the submitted address in EN/DE/ES/UK, used a non-breaking join so the address cannot be visually orphaned from `to` / `an` / `a` / `адресу`, and replaced the confirmation emoji with the owner-supplied pixel mailbox in all locales. The regression failed against the old breakable copy and passed after regeneration. Full Flutter suite: 578 passed with 15 environment-gated skips; static analysis is clean. The rebuilt APK matches the installed Android app, and all four revised confirmation screens fit cleanly. Final owner approval is pending.
- 2026-09-15 — Owner authorized the B05B1 Ukrainian confirmation repair: `Перевір пошту` and natural `на адресу {email}` wording. The focused localization regression failed against the old formal copy and passed after regeneration. The full Flutter suite passes 576 checks with 15 environment-gated skips, static analysis is clean, the rebuilt APK matches the installed Android app, and the repaired screen fits without clipping or overlap. Final owner approval is pending.
- 2026-09-15 — Captured B05B1 password-reset request and email-sent confirmation in EN/DE/ES/UK through the real local recovery request. The first capture attempt was discarded after the installed APK fingerprint exposed a shared-emulator replacement; the exact verified APK was reinstalled and hash-matched before the final packet. English, German, and Spanish pass. Ukrainian request copy is informal, but the confirmation heading still uses formal `Перевірте пошту`; recommended `Перевір пошту` plus natural `на адресу {email}` body wording. No repair made before owner review.
- 2026-09-15 — Owner approved the repaired B05A signup and login screens. Spanish uses `o usa tu correo electrónico`; Ukrainian uses Blab's informal singular voice throughout the auth flow. B05B password recovery is next.
- 2026-09-15 — Repaired B05A after owner approval. Spanish signup/login now uses `o usa tu correo electrónico`. Ukrainian signup/login, invite-auth variants, validation, and failure states use Blab's informal singular voice (`Вивчай`, `скористайся`, `Твоє`, `Не пам’ятаєш`, `Зареєструйся`, `ти`, `тобі`, `Введи`, `Перевір`, `Спробуй`). The focused localization regression failed against the old Spanish copy and passed after regeneration. Full Flutter suite: 576 passed with 15 environment-gated skips; static analysis is clean. The installed local Android APK fingerprint matches the verified build, and four repaired screens are captured for final owner approval.
- 2026-09-15 — Captured B05A signup and login in EN/DE/ES/UK on the verified Android QA build. English and German are natural and all four layouts fit. Spanish `o usa el correo` is understandable but less idiomatic than `o usa tu correo electrónico`. Ukrainian still uses formal plural wording across the tagline, email separator, name hint, recovery link, account links, and legal consent. No repair made before owner review.
- 2026-09-15 — Owner approved the repaired B04B Change Password and empty-form validation screens. The accepted Ukrainian flow uses Blab's informal voice throughout. B05 signup, login, and password recovery is next.
- 2026-09-15 — Repaired B04B after owner approval. Ukrainian Change Password now uses informal `Введи`, `Підтверди`, `Вибери`, `Увійди`, and `Спробуй`, plus the natural recovery link `Не пам’ятаєш пароль?`. The localization regression failed against the old catalog and passed after regeneration. Full Flutter suite: 575 passed with 15 environment-gated skips; static analysis and diff checks are clean. The installed local Android APK fingerprint matches the verified build, and two replacement screens are captured for final owner approval.
- 2026-09-15 — Captured B04B Change Password and empty-form validation in EN/DE/ES/UK. English, German, and Spanish copy is natural and all layouts fit. Ukrainian still uses formal `Введіть`, `Підтвердьте`, `Виберіть`, and `Спробуйте`; `Забули пароль?` is also inconsistent with Blab's informal voice. Recommended informal verbs plus `Не пам’ятаєш пароль?`; no repair made before owner review.
- 2026-09-15 — Owner approved the repaired B04A Edit Profile and Change Email screens. English, German, and Spanish remain unchanged; the accepted Ukrainian copy uses natural informal wording and a neutral email placeholder. B04B Change Password and its localized validation states is next.
- 2026-09-15 — Repaired B04A after owner feedback. Ukrainian Edit Profile now uses `Ім’я в профілі`; Change Email uses neutral `name@example.com`; related validation and confirmation copy uses informal `Введи`, `Перевір`, `Натисни`, and `твоя`. A focused regression failed against the old catalog, then passed after regeneration. Full Flutter suite: 574 passed with 15 environment-gated skips; static analysis and diff checks are clean. The installed local Android APK fingerprint matches the verified build, and two replacement screens are captured for owner approval.
- 2026-09-15 — Captured B04A Edit Profile and Change Email forms in EN/DE/ES/UK. English, German, and Spanish copy reads naturally and all layouts fit. Ukrainian uses the awkward calque `Відображуване ім'я`, the inconsistent placeholder `ви@example.com`, and formal validation/confirmation verbs behind the forms; owner review is pending before any repair. A shared-emulator APK replacement briefly showed stale mixed localization and an unsupported Notifications row; reinstalling and fingerprinting the exact verified local APK restored the correct current behavior, so no product regression was logged.
- 2026-09-15 — Owner approved the B03C Privacy persistence result and correctly noted that four localized screenshots duplicated B03A because toggling the settings changes behavior, not copy. Keep one real-client persistence proof plus automated coverage for equivalent state-only checks unless localized UI changes. Physical Notifications verification remains pending.
- 2026-09-15 — Captured B03C Privacy persistence in EN/DE/ES/UK after changing Typing Indicators to OFF and confirming the same OFF/ON state survived an app restart. All four real-client layouts fit and the focused persistence suite passes. Offline mode is not a valid failure trigger because these settings are stored locally; no synthetic error screenshot was created. Supported-build Notifications delivery/tap remains blocked on a physical Android device.
- 2026-09-15 — Started B03C Privacy preference save/persistence and failure-state review in EN/DE/ES/UK. No physical Android device is currently connected, so the supported-build Notifications delivery/tap proof remains a separate explicit blocker rather than being inferred from the emulator.
- 2026-09-14 — Owner approved the final B02A packet in English, German, Spanish, and Ukrainian. The accepted Ukrainian label is `Твоя граматична форма`, and the value plus arrow remain a compact right-aligned group. B02B selection, save, and error states is next.
- 2026-09-14 — Split the next review into B02B selection sheets and B02C save/error states so each owner packet remains within the agreed eight-screenshot limit. Started B02B in EN/DE/ES/UK.
- 2026-09-14 — Captured B02B Known Languages and grammatical-form selection states in EN/DE/ES/UK on Android. All interface copy is localized and the longest names fit without clipping or overlap. Owner review is pending before B02C.
- 2026-09-15 — Owner approved B02B Known Languages and grammatical-form selection states in all four Interface Languages. Started B02C successful-save and failure-state review.
- 2026-09-15 — Captured B02C Translation Preferences saved states and genuine offline save failures in EN/DE/ES/UK. Each failed attempt preserves the last saved grammatical form and shows the localized Snackbar without clipping. Split the equivalent Known Languages states into B02D so the owner packet remains within eight screenshots. Owner review is pending.
- 2026-09-15 — Owner approved all eight B02C Translation Preferences saved/error screenshots in EN/DE/ES/UK. Started B02D Known Languages successful-save and offline save-error review.
- 2026-09-15 — Captured B02D Known Languages saved states and genuine offline save failures in EN/DE/ES/UK. All saves persist four matching languages, failed attempts leave the database set unchanged, and localized error Snackbars fit. Initial resized-preview review incorrectly flagged screenshots 2 and 4; original-resolution inspection and an alignment regression check confirmed the Profile rows and chevrons were correct. Owner feedback changed the Ukrainian title to `Мови, які ти знаєш` and the error to informal `Спробуй ще раз.` Replacement Android screenshots are captured and awaiting approval.
- 2026-09-15 — Owner approved the repaired Ukrainian B02D screens, then approved matching direct headings for the other Interface Languages: `Languages you know`, `Sprachen, die du sprichst`, and `Idiomas que hablas`. All three fit on the real Android selector without clipping. B02D is accepted; B03 Privacy, Notifications, logout, and delete-account review is next.
- 2026-09-15 — Captured B03A Privacy and Notifications overviews in all four Interface Languages. Layouts fit at the real Android viewport. The Ukrainian Privacy descriptions still use formal `ви`, the Privacy Policy row incorrectly says `Політикою конфіденційності`, and one notification instruction uses formal `Відкрийте`. Owner review is pending; no repair has been made.
- 2026-09-15 — Repaired B03A after owner feedback. Push notifications remain available in supported builds because the feature is implemented; unsupported local QA builds now hide the Notifications entry and omit the unavailable-build warning. Ukrainian Privacy descriptions use informal `ти`, and the standalone legal row now reads `Політика конфіденційності` without changing the signup sentence's grammatical case. Full Flutter suite: 530 passed, 15 environment-gated skips; static analysis and UI-pattern checks are clean. Two replacement Android screenshots are captured and awaiting owner approval.
- 2026-09-15 — Owner approved the repaired B03A Android proofs. Split the remaining account review into B03B logout/delete confirmations and B03C Privacy preference save/failure plus physical-device Notifications verification so each owner packet stays within eight screenshots.
- 2026-09-15 — Repeated local restarts after the B03A approval exposed Android Firebase auto-initialization restoring the unsupported Notifications row. The environment gate now overrides that platform auto-start; focused configuration/Profile tests pass, and repeated real Android restarts keep the local row hidden. Captured B03B logout and delete-account confirmations in EN/DE/ES/UK. English, German, and Spanish read naturally and fit; Ukrainian delete-account copy still mixes formal address into Blab's informal interface. Owner review is pending before repair.
- 2026-09-15 — Repaired B03B after owner UX review. Logout confirmations now contain only the decision and actions. Delete account no longer blocks password, Google-only, or forgotten-password users with credential entry; the active session authorizes deletion, while a second localized confirmation makes the irreversible action explicit. Ukrainian delete copy now uses Blab's informal tone. Regression tests cover both identity types, cancel, one-time confirmation, and localized copy. Full Flutter suite: 536 passed, 15 environment-gated skips; static analysis and diff checks are clean. Revised EN/DE/ES/UK Android proofs are captured and awaiting owner approval.
- 2026-09-15 — Owner approved all eight repaired B03B proofs: minimal logout and credential-free, two-step account deletion in EN/DE/ES/UK. Approved localization work is ready for conflict review and integration into `main`; B03C has not started.
- 2026-09-14 — Repaired B02A after owner feedback: all eleven Known Language names now follow Interface Language; Translation Preferences now uses `Your grammatical form`, and its overview, values, form/tone pickers, and save errors are localized in EN/DE/ES/UK. Long labels adapt without crowding. Full Flutter suite: 522 passed, 15 environment-gated skips; static analysis and diff checks are clean. Replacement Android screenshots are captured; owner approval is pending before commit/push.
- 2026-09-14 — Captured B02A Known Languages and Translation Preferences overview in English, German, Spanish, and Ukrainian. Known-language titles and actions localize, but all eleven language names remain English; Translation Preferences remains entirely English in the three non-English interfaces. Layout stays usable. Owner review is pending before repair and B02B save/error testing.
- 2026-09-14 — Owner approved B01B after reviewing the repaired target-language Snackbar screenshots. Target-locale confirmations, Undo, and restart persistence are accepted; B02 Known Languages and Translation Preferences is next.
- 2026-09-14 — B01B confirmation repair: success text, language name, and Undo label resolve from the saved Interface Language rather than the departing screen's stale locale. Fixed Undo's disposed-screen reference discovered by regression testing. All twelve directed switches plus Undo and save-failure cases pass, alongside existing locale/Profile tests (20 total); full Flutter suite: 511 passed, 15 environment-gated skips; static analysis is clean. Android screenshots confirm all four target-language banners; Undo and restart persistence also pass. Owner approval remains pending.
- 2026-09-14 — Added Step 2.15 and the approved packet-based localization QA plan. Corrected the source of truth: Interface Language is interface copy only; Primary Known Language owns Normal translations, word descriptions, and correction explanations; Learning Language owns Practice output and word/sentence audio. Started B01A Profile overview review without marking any owner acceptance complete.
- 2026-09-14 — Repaired B01A after owner feedback: localized Profile headings, Translation preferences, and all eleven Known Language names; decoupled the legacy empty Known Language fallback from Interface Language; and added 200% row spacing, two-line wrapping, and modest icon scaling. Automated checks and replacement Android screenshots passed, and the owner approved the repaired packet. B01B Interface Language switching is next.
- 2026-09-12 — Began the approved shared language-sheet implementation in the small UI fixes workspace. Owner manual review is still required before any tracker item can be marked complete.

- 2026-09-12 — Added the approved unified learning-language-sheet design. Updated US-022, US-027, FR-20, FR-22, and tech-spec Decision #31 so the required and Settings variants share visual language while retaining their distinct dismissal and commit rules. No implementation or owner test is complete.

- 2026-08-31 — Repaired the newly created chat language-history regression by recording the initial private language boundary on membership creation and recovering a missing boundary before the first switch. Added L-25 for the required owner Alice/Bob browser or device pass; automated database and app checks pass.

- 2026-08-28 — Tightened prepared-package and delivery-job uniqueness to include both language lanes, preventing a primary-known-language change from replacing another viewer variant.

- 2026-08-28 — Final local verification pass: focused readiness/cache/lifecycle checks pass (46 tests), analyzer is clean, local migrations through `20260828000006` are applied, and the current debug build is open on the connected Samsung Galaxy S25. Hosted migration remains blocked by the linked project's inactive state.

- 2026-08-28 — Reconnected the Samsung Galaxy S25, installed the current local build, reopened Bob's chat, exercised Normal ↔ Practice, and rechecked the cached photo after force-stop plus offline restart; the photo stayed visible and opened full-screen without a crash.

- 2026-08-28 — Added prepared-package hydration on chat entry, a bounded oversized-file eviction guard, full-photo cache warming on open, and a session-stable unread-divider anchor. Device verification remains required before Steps 2.4a, 2.11a, and 2.11b can be marked complete.

- 2026-08-28 — Started implementation of the approved chat-history readiness design: account-scoped history/media recovery, bounded attachment LRU, delivery preparation queue, private language timeline markers, pending skeleton/read gating, and stable mode anchors. Device verification on the connected Samsung Galaxy S25 remains required before these steps can be marked complete.

- 2026-08-28 — Refined Step 2.11a with the approved skeleton-group treatment, oldest-first independent resolution, `N new messages` divider, final-content read threshold, and stable mode-switch position. Added Step 2.11b for the private `Now learning [language]` timeline and race-safe pending-message retargeting. Added Step 2.4a after confirming stored Supabase photos lacked a persistent device preview/full-image cache and fell into the red broken-image state offline.

- 2026-08-28 — Added Step 2.11a after the Alice/Bob device review identified open-triggered translation bursts, out-of-order incoming reveals, premature read registration for held rows, and mode-switch position drift. Server-persisted translation readiness and stable unread/message anchoring are now tracked as one follow-up.

- 2026-08-26 — Updated grammatical-form preference UI to the revised spec: compact non-slash markers, non-blocking styled chooser, first-time explanation, temporary confirmation/Change state, and safe preference-sheet dismissal.

- 2026-08-25 — Step 2.11 message lifecycle and translating-state animation passed the owner’s full Samsung Galaxy S25 device matrix and was marked complete. Background pretranslation for unopened messages remains a separate performance follow-up.
- 2026-08-25 — Reopened Step 2.11 after comparing the website’s full animation section: the four owner tasks and main Practice timing pass, but edit/delete, off-screen, concurrent-send, and grammatical-form branches still need explicit device verification.
- 2026-08-26 — Closed Step 2.11 after the owner verified the remaining edit/delete, off-screen, concurrent-send, grammatical-form, quiet-retry, final-retry, and delivery-failure branches on the Samsung Galaxy S25.

- 2026-08-24 — Refined Step 2.13 after phone review: the long-press reaction row now prefers free space below the message, moves above when the lower space is insufficient, and overlaps only when a viewport-filling message leaves neither side usable.

- 2026-08-24 — Implemented Step 2.13's automated scope: mode-aware long press, complete action eligibility, visible-text Reply/Copy, exact-text Edit, confirmed Delete, revised receipts/failures, photo/caption handling, and read-receipt privacy. Step remains in progress pending the required real-device matrix.

- 2026-08-24 — Started Step 2.13 implementation from the approved simple long-press spec. The automated pass will land now; the required real-device completion check remains pending until the owner reconnects the phone.

- 2026-08-24 — Corrected the grammatical chooser payload after device review: shared sentence text now stays in the bubble and only the shortest changing fragment appears in each option. The supermarket regression now renders `Ти [ходила / ходив]…` with compact `ходила` / `ходив` choices instead of two overflowing full-sentence buttons.

- 2026-08-24 — Fixed the grammatical-form regression where `Not set` still cached a masculine-only Ukrainian translation. Added a focused agreement audit, rejected confirmed ambiguities without both alternatives, regenerated the affected local test result, and verified the chooser on Samsung S931B; Step 2.8 remains open for persistence, contradiction, localization, and the full language matrix.

- 2026-08-24 — Added Step 2.13 and the approved `Chat UI refresh + simple long press` spec. Reconciled the canonical chat rules for long press, visible-text Copy/Reply, Practice Listen, Normal Original, Edit, deletion without Undo, text-only failure rows, single/double gray receipts, photo actions, and four-locale action-label fit; no implementation task was marked complete.

- 2026-08-23 — Extended the chat visual-refresh spec with the newly approved eye and white-flag assets, reused long-arrow-up-left for swipe to reply, and defined failed sending as red error text plus the refresh Retry asset with no standalone error icon. Close and Pending remain unchanged; Translate, sentence audio, collapse, and single-check move to the next spec.

- 2026-08-23 — Added the supplied Copy and plus-circle assets to the chat visual-refresh spec for the existing message action and reaction-row +. Clarified that View original is currently absent, previously used an eye/visibility symbol, and still needs an approved asset when restored.

- 2026-08-23 — Extended the approved chat visual-refresh spec to replace the existing long-press Reply, Edit, and Delete artwork with the supplied icons without changing the interaction; recorded Copy, Report, View original, and the reaction-row add icon as the remaining artwork decisions.

- 2026-08-23 — Locked the Normal/Practice chat visual-refresh spec from the approved Figma frames and owner decisions: switch position and active states, exact surfaces/bubbles/shadows, visible icon replacements, and the three-layer word-popup speaker. Kept the single-check receipt treatment and redesigned long press explicitly deferred.

- 2026-08-23 — Replaced the word-popup speaker artwork with the approved three-layer sound icon; kept the existing animated wave sequence and left completion open for the device pass.

- 2026-08-22 — Replaced the rewritten owner-plan checkbox labels with the owner's original wording so the checklist matches the language she uses to think about the work. Kept View original as supporting spec context rather than adding a different checkbox. No task was marked complete.
- 2026-08-22 — Promoted the owner's build plan to the top of the tracker and added its own launch-only progress bar, visible checkbox for every task, and a whole-spec checkbox for each of the five specs. The main launch audit remains underneath and is not double-counted. No task was marked complete.
- 2026-08-22 — Added and published the owner's separate five-spec build sequence in the private tracker: four Chat specs, one focused onboarding/invite copy pass, then the existing launch gates. Preserved the fancy long-press, Deep Dive, richer profile, broad polish, and logo ideas as non-launch work. No task was marked complete.
- 2026-08-22 — Added the plain-language app and feature summary, including the approved message-bubble lifecycle and the current Ukrainian past-tense grammatical-form work; linked it from the Play Store tracker and published both privately at `https://blab-play-store-progress.nastia-ez.chatgpt.site`. No completion state changed because owner device confirmation is still required.

- 2026-08-22 — Audited the current Android app and added the owner-facing `progress.html` launch dashboard. It tracks one high-priority Play Store gate plus a separate Later backlog; completion remains locked to explicit owner confirmation after manual testing.

- 2026-08-18 — Added an interactive browser preview for the direct in-sentence grammatical-form choice so the owner can review its unresolved, selected, and word-card states before visual implementation.

- 2026-08-18 — Began the owner-approved current build sequence. Added the outgoing-bubble right-edge-gap fix and its regression check to Step 2.10; gender-choice refinement, device-feedback fixes, and message-lifecycle implementation follow separately.

- 2026-08-18 — Expanded Step 2.11 from a wave-only treatment to the approved complete message lifecycle. The revised design covers timing branches, silent/visible correction rules, protected mixed content, incoming and photo-caption delivery, failure/retry, cache/mode switching, edit/delete, grammatical alternatives, and reduced motion. Added US-043 / FR-36 and aligned US-015 / FR-13 so the PRD no longer preserves the superseded two-lane or silent-failure model.

Append one line per non-trivial edit to this file (step added, scope changed, blocker logged, step split). Format: `YYYY-MM-DD — what changed and why`.

- 2026-08-14 — Added Step 2.12 for the approved grammatical-form ambiguity flow, cross-language rules, scoped memory, and Translation preferences so US-042 / FR-34 / FR-35 have an implementation and device-validation milestone.

- 2026-08-12 — Backend deploy: production was 7 migrations behind and blocked by a hand-applied, repo-less `waitlist_signups` migration (2026-07-23). Reconstructed that migration into the repo from the production schema, then pushed all 7 pending migrations and redeployed `translate-message`. Local and remote migration history are aligned again. Production's translation cache was cleared as part of `20260729000001` and rebuilds on demand.
- 2026-08-12 — Step 2.10: built the mode-display-fixes spec (`docs/superpowers/specs/2026-08-11-mode-display-fixes-design.md`). Single plain lane while loading in both modes (`_PendingTranslation` and its 350ms shimmer timer deleted); per-word tap padding removed from `MessageText` for height parity, with a widget test asserting identical rendered height across modes; normal mode's known-source bypass added server-side (`request_message_translation` returns a new `no_aid_needed` status before any quota or provider work when a cached `source_lang` for the message is in the caller's `known_languages`; `translate-message` passes it straight through) and client-side error chrome narrowed to messages whose resolved source language is outside the reader's known list — `MessageTranslationsNotifier` now remembers each message's resolved source language so a later failure can tell "can't read this" from "never found out". Spec § 2's "hit-test expansion" was not implemented as written: a hit-test-expanding render object is a no-op inside the bubble (the Column ancestor rejects out-of-bounds taps before the text sees them), and the padding never contributed to tap targets anyway — each word's box already spans the full line height, verified by a test. Second blocker logged: fix (3) needs the migration + edge function deployed remotely before it shows on device.
- 2026-08-11 — Added Step 2.10 (Chat modes + Known Languages) to Phase 2, covering the whole modes-known-languages plan (Tasks 1–12); marked in-progress pending the owner's manual device pass.
- 2026-08-11 — Step 2.10: final whole-branch review (after all 12 tasks individually passed task-scoped review) caught a Critical bug no single task's review could see — the client still sent `profiles.interface_language` where the migration had switched the server's `interfaceLang` to mean the reader's primary known language, breaking translation whenever those two differ (masked in every prior test because every fixture left primary at its default). Fixed in one consolidated pass along with 4 Important cross-task gaps. Re-review of that fix surfaced one residual regression (Normal mode now fails silently, no retry, when translation genuinely errors for an unknown-language message) — logged as a blocker above rather than looped again, per process. Branch merged to `main` (`8b18bdf`) with owner sign-off; `flutter test` 298/298 green post-merge.
- 2026-08-11 — Modes/known-languages plan, Task 12 (localization sweep, final task of the plan): swept every `context.l10n.*` key introduced by Tasks 4–11 across all of `lib/` (not just the three files the task brief named) — `knownLanguages`, `setPrimaryLanguage`, `normalMode`, `practiceMode` were already present in all four `.arb` files, added proactively by Tasks 4 and 7 rather than left for this task. No genuinely new keys were needed; the brief's suggested `knownLanguagesHelp` key was checked against the actual `KnownLanguagesScreen` build method and dropped — that screen never renders help copy, so the key would have shipped dead on arrival. Re-verified `showTranslations` ("Show translations and corrections") has zero call sites in `lib/` or `test/` now that the old menu toggle row is fully gone (only lived in the four `.arb` files and their generated Dart getters) and removed it from `app_en.arb`/`app_de.arb`/`app_es.arb`/`app_uk.arb`. Regenerated via `flutter gen-l10n`; `flutter analyze` clean, `flutter test` 291/291 green. Diff is minimal: exactly the `showTranslations` line removed from each `.arb` file plus regenerated `lib/l10n/generated/`.
- 2026-08-11 — Modes/known-languages plan, Task 10 review fix: `MessageInteractionTarget` had been wrapped around the whole practice-mode `_Bubble` (icon + gap + bubble `Row`) from `_MessageRow`, so its long-press `RenderBox` capture — which drives `_selectedBubbleRect` and the floating reaction row's horizontal centering — included the icon's 32px + 6px gap, shifting the reaction row ~19px off the bubble's true center on every practice-mode long-press. Fixed by moving `MessageInteractionTarget` from `_MessageRow` into `_BubbleState.build()`, wrapping `bubbleStack` only, before the `Row`/icon are layered on top; `_Bubble` gained `isFailed`/`onLongPress`/`onFailedTap`/`onSwipeReply` params to carry what `_MessageRow` used to hand straight to `MessageInteractionTarget`. New regression test in `test/bubble_expand_test.dart` asserts `MessageInteractionTarget`'s rendered rect equals the bubble's own bounds and excludes the icon — verified it catches the bug by reverting the fix locally and confirming the test failed (230px captured vs. the bubble's true 192px) before restoring it. `flutter test` 286/286 green, `flutter analyze` clean.
- 2026-08-11 — Modes/known-languages plan, Task 10: `_Bubble` (`chat_screen.dart`) converted from `ConsumerWidget` to `ConsumerStatefulWidget`, owning `_expanded` state and listening to `chatModeResetSignalProvider(chatId)` (Task 7) to force-collapse on mode switch. Outer layout restructured from a bare `Stack` to a `Row` wrapping that same `Stack` (unchanged internals, including the reaction badge's `Positioned` overlay) plus a new `_TranslateOrPlayIcon` — practice mode only, positioned toward the screen's horizontal center (left of an outgoing bubble, right of an incoming one); normal mode returns the original `Stack` untouched with no icon and no reserved gap, so its layout is byte-for-byte the pre-Task-10 output. The icon swaps `Icons.translate_outlined` → `Icons.volume_up_outlined` (+ a small chevron) when expanded; tapping it — or the `MessageLearningContent` wiring finished here (replacing Task 9's `expanded: false, onToggleExpanded: () {}` stopgap) — toggles the second interface-language lane. New `test/bubble_expand_test.dart` (5 cases, full `ChatScreen` host per `reply_translation_preview_test.dart`'s fake-`ChatService` convention): tap-to-expand + icon swap + collapse-back, icon-side rect checks for both an incoming and an outgoing bubble, no icon in normal mode, and mode-switch collapse via a real `chatModeResetSignalProvider` bump. `flutter test` 285/285 green, `flutter analyze` clean. Not device-verified in this pass (no emulator access) — layout reasoning documented in the task report; owner to confirm on a real device.
- 2026-08-07 — Whole-branch review fixes on the Messenger-style message interaction: the reaction row no longer disappears when the keyboard opens/closes (only a real finger drag dismisses it; the frozen bubble geometry now accounts for the keyboard that long-pressing dismisses), the row's rendered width is exported from the widget that lays it out instead of re-derived by hand in the chat screen (it was 12 px short, so the row sat off-center and could throw on a narrow split-screen window), the emoji search sheet is localized (new `searchEmoji` key in all four `.arb` files plus the picker's own locale, so search matches keywords in the interface language rather than always English), reaction buttons got screen-reader labels, `canEditMessage` / `canReplyToMessage` regained the test coverage that was lost when the old modal sheet's widget tests were deleted, and `widgets/message_action_sheet.dart` was renamed to `message_actions.dart` (it holds no widget and no sheet).
- 2026-08-07 — Message interaction redesigned from long-press modal bottom sheet to Messenger-style pattern: long-press pops a floating reaction row (6 quick-reaction emoji plus a "+" for more), followed by an inline action row (Reply / Edit / Copy / Delete / Report, respecting outgoing/incoming permissions — Report only renders on incoming messages). Tapping "+" or an existing reaction badge opens a half-screen searchable emoji picker, built on the already-present `emoji_picker_flutter` dependency. Modal-based `showMessageActionSheet` and `showReactionPickerSheet` functions and their supporting private widgets (`_ReactionPicker`, `_ActionRow`, `_OriginalMessage`, etc.) removed as dead code.
- 2026-08-07 — Reaction badge colors finalized to owner-specified hex values: sent (terracotta) fill `#F7ECE7` / border `#EFAF9D`, received (blue) fill `#EAEFF2` / border `#B4CFDA`. Dropped the "mine" brand-colored ring that had covered the base border for whichever account is testing (Blab chats are always 2 people, so solo-testing meant every visible reaction was "mine," making the ring look "always on" and the specified border colors never actually visible) — which bubble a reaction sits on already carries meaning without it.
- 2026-08-07 — Reaction badge redesign: circular chip (was a pill sized to fit inline emoji+count text), fill color now mirrors the parent bubble (brand-soft for a message you sent, the incoming-bubble blue for one you received) instead of a plain white/selected-tint fill, "your reaction" indicated by a brand-colored ring instead of fill color, and a multi-reactor count (rare in a 1:1 chat, but possible if both people pick the same emoji) now shows as a small corner badge rather than inline text so the chip stays circular. Tapping the badge now reopens just the emoji picker (new `showReactionPickerSheet` in `message_action_sheet.dart`, factored out of the long-press sheet's `_ReactionPicker`) so the viewer can pick a different reaction directly, instead of the old behavior of re-tapping the exact same emoji.
- 2026-08-07 — Found the real cause of the reaction flicker reported right after the three UI fixes below: reactions were never actually persisting at all. `ChatService.upsertMessageReaction` checked for an existing row via `.update(...).select('message_id').maybeSingle()`; postgrest-dart's `maybeSingle()` only absorbs a zero-row response for GET requests (verified in the `postgrest` package source) — for an UPDATE with zero matching rows it throws `PGRST116` instead of returning null. Every first-time reaction on a message hit exactly this, silently rolling back the optimistic UI in `react()`'s catch block (which is why it flickered/vanished and never reached the database — confirmed empty `message_reactions` table during live debugging, then confirmed live via temporary instrumentation that traced the exact throw site). Rewrote `upsertMessageReaction` to insert-first with a `23505` (unique violation) fallback to update, removing the buggy update-first branch entirely. While investigating, also found and fixed (migration `20260807000001`) a real-but-currently-harmless RLS bug: the insert/update policies' EXISTS subquery compared `messages.chat_id` to itself (`m.chat_id = m.chat_id`, an unintentional tautology from an unqualified column reference inside a correlated subquery) instead of to the reaction row's chat_id — the `(message_id, chat_id)` foreign key already prevented any real exploit, but the check now actually checks what it claims to.
- 2026-08-07 — Three reaction-flow UI bugs found in on-device testing, all fixed: (1) reacting to a message scrolled the chat to the bottom, hiding the message you just reacted to if it wasn't the latest one — root cause was the "snap to bottom when keyboard opens" listener (`chat_screen.dart`) firing unconditionally on any keyboard-inset change (including the action sheet's brief focus shift) with no "already near bottom" guard, unlike its sibling new-message listener; now guarded the same way. (2) Reaction chips rendered in normal document flow below the bubble instead of overlapping it; `_Bubble` now wraps the bubble in a `Stack` with the reaction bar `Positioned` at the bottom corner (bottom-left for incoming, bottom-right for outgoing), WhatsApp-style, with reserved bottom padding so it doesn't crowd the next message. (3) Tapping the dimmed background behind the long-press action sheet didn't dismiss it — `message_action_sheet.dart`'s `Align(alignment: bottomCenter)` had no `heightFactor`, so it silently expanded to fill the entire route height with a transparent-but-hit-testable area, swallowing taps that should have fallen through to the modal barrier; added `heightFactor: 1` to shrink-wrap it to content.
- 2026-08-07 — Replying to a caption-less photo now shows "Photo" instead of a blank line, plus a small 36x36 thumbnail of the photo, in both the composer's reply bar and the quoted-reply strip inside a sent reply bubble. New `photoMessagePreview` l10n key (en/de/es/uk). Shared the attachment→`ImageProvider` resolution logic (local bytes while uploading, network URL once sent) out of `_PhotoAttachmentView` into `_attachmentImageProvider` so the new `_ReplyThumbnail` reuses it instead of duplicating.
- 2026-08-07 — Attach flow simplified per owner feedback: the "+" button no longer opens a Gallery/Camera choice tray (`ChatAttachmentTray` and its test deleted) — it now opens the gallery sheet directly. Camera access moved inside that sheet as a static top-left tile (Viber-style, not a live preview — confirmed by owner), reusing the same camera-capture-then-caption flow as before. `ChatImagePicker.pick()` simplified to drop the now-unused `ChatImageSource` parameter/enum entirely, since both photo-pick and camera-capture return through the same gallery sheet. If gallery permission is denied, a small camera-only fallback stays available in that state so camera capture isn't blocked by a photo-library permission denial. Also fixed a source-inspection test (`first_message_empty_state_test.dart`) left stale by yesterday's header decluttering — it asserted the old "learning X with Y" header copy still existed in source, which was true only by coincidence at the time; removed since that copy is gone by design now.
- 2026-08-06 — Gallery attach picker rebuilt as a custom in-app photo grid (`photo_manager`) instead of the Android system picker, per tech-spec Resolved Decision #20. Presented as a WhatsApp/Telegram-style bottom sheet (`showGalleryPickerSheet`) — chat stays visible/dimmed behind it, drag-down or tap-scrim dismisses. Fixed on first pass: header close button and title overlapped (Stack was shrink-wrapping to the text's width since the SizedBox had no explicit `width: double.infinity`, so `Positioned(left: 4)` was relative to a box barely wider than the word "Photos"); photo order was unspecified/effectively random, fixed by passing an explicit `FilterOptionGroup` with `OrderOption(createDate, asc: false)` so the grid is newest-first.
- 2026-08-06 — Chat header decluttered: dropped the static "You're learning {language} with {name}" subtitle under the partner's name (redundant info, already known from context); the live "typing…" indicator stays and the name now centers in the freed space when not typing.
- 2026-08-06 — Hotfix translation-loading flash: bubbles from a same-language chat (e.g. an English-learner reading an English message) briefly flashed the translation-pending shimmer even though the backend was always going to answer "no aid needed" — the client has no cheap way to know that in advance since language detection is server-side. Fixed by delaying the shimmer's appearance by 350ms (`_PendingTranslation` in `message_learning_content.dart`); fast/instant resolutions (the common same-language case) never show it, genuinely slow translations still do.
- 2026-08-06 — Hotfix translation silent failure: `translate-message` had two live bugs found in on-device testing. (1) When the reader's interface language matched the message's original language, the DB save required the AI's echoed copy to match the original byte-for-byte; the model routinely added/dropped punctuation, so the save was silently rejected every time (surfaced to the client as an opaque `translation_stale` error, no visible failure state). Fixed by forcing that display line to the verbatim original in the edge function instead of trusting the model's copy. (2) The model could return `mode=none` (echoing the source text untranslated) even when the source and target language differ, especially on short/simple sentences — a straight contract violation with no code path catching it, so the bubble just never got a translation. Added a `translationNeedsRetry` guard that detects this and retries; also found retries were pointless before this because attempt 2 ran at the same `temperature: 0` as attempt 1 and reproduced the identical wrong answer — retry temperature bumped to 0.4 and the retry prompt now cites the model's own prior wrong `sourceLang` back to it. Verified end-to-end on Samsung S931B against local backend.
- 2026-08-06 — Hotfix invite deep link on local/debug builds: invite links point at the production Android App Link host (`blab-gray.vercel.app`), which only verifies for release-signed builds; a debug-signed local build can't be reached by tapping the link, so the invite silently never claims and the recipient just sees the normal empty chats screen. No code changed (this is inherent to Android App Link signing verification) — for local device testing, force-deliver the link directly to the installed debug app via `adb shell am start -a android.intent.action.VIEW -d "<invite-url>" -p blab.nastia.ez` (the explicit `-p` package bypasses Digital Asset Link verification). Worth a documented local-testing workaround in `scripts/local_test.sh` or `docs/environments.md` if native Android invite testing recurs often.
- 2026-08-05 — Hotfix photo preview: attachment preview now uses a full-screen dark composer with centered image, close button, caption bar, recipient chip, and send action, matching the approved reference pattern.
- 2026-08-03 — Hotfix translation strip: `aid_mode: none` now collapses back to the exact original message only, so no learning-aid divider or loading strip remains after the backend says no aid is needed.
- 2026-08-03 — Hotfix empty chat preview: chat-list rows without a real last message now render the muted `New connection · say hi` state, suppress unread badges, and empty chats use `Say hi` as the composer placeholder.
- 2026-08-03 — Hotfix stale translation UI: open chats now subscribe to live `message_translations` changes for loaded bubbles, refresh chat-list state on translation changes, auto-retry transient failures after reconnect, and time out stuck loading into a retryable unavailable state.
- 2026-07-31 — Hotfix word popup: visible message text now owns word tap zones, with AI token output used only as optional romanization/gloss metadata. Bad phrase-sized AI chunks no longer remove word lookup or create whole-sentence popups.
- 2026-07-18 — Removed animation between the Chats and Profile bottom tabs so switching is instantaneous like YouTube; deeper push navigation keeps its existing transitions.
- 2026-07-18 — Fixed the first-open unread-badge race introduced by fail-closed privacy hydration: incoming messages that become visible while the saved Read receipts preference is loading now stay queued, flush together when it resolves ON, and are discarded without transport when it resolves OFF. Added ON/OFF regression coverage; focused chat/privacy/list tests pass, and the full suite reaches 137 tests with only the pre-existing invite-picker copy assertion failing.
- 2026-05-25 — initial plan created from PRD + tech-spec.
- 2026-05-25 — tech-spec decisions locked: Riverpod, Supabase, Sentry. Backend-dependent steps in Phase 2 now have a concrete target (Supabase Auth, Postgres, Realtime, Storage; FCM via edge function).
- 2026-05-25 — Step 0.1 complete. Flutter 3.41.9 project scaffolded (org `sh.aswin`, name `blab`, Android-only platforms). `minSdk` set to 24 per tech-spec § Platform Targets. AVD `blab_pixel` (Pixel 7, API 34, arm64-v8a) created. `flutter analyze` clean. Debug APK installed + launched on emulator-5554; counter app rendered (screenshot `/tmp/blab-step-0.1.png`). `.gitignore` covers build/, .dart_tool/, *.iml, .idea/; `android/.gitignore` covers local.properties.
- 2026-05-25 — Step 0.2 complete. Counter app stripped. `lib/app/theme.dart` introduced with `BlabColors` tokens (brand `#5B4FE8`, app bg `#F0F0F5`, surface white, text + divider neutrals) and `blabTheme` (Material 3, ColorScheme.fromSeed). `lib/main.dart` now renders blank `Scaffold` via `BlabApp` + `_BlankHome`. Widget test rewritten — asserts theme tokens applied, no AppBar, no body. `flutter analyze` clean, `flutter test` green. Baseline screenshot saved at `docs/baselines/step-0.2-blank-themed-scaffold.png`. UI to be redesigned later per user note.
- 2026-05-25 — Communication style rule added to CLAUDE.md: user is product owner not engineer; speak plain English in chat, decide tech things autonomously, log decisions in tech-spec, only ask about product/UX or for non-technical machine walkthroughs. Saved as persistent memory `feedback_communication_style.md`.
- 2026-05-25 — Step 0.3 complete. `go_router 17.2.3` added. Routes defined: `/dev`, `/auth`, `/chats`, `/chat`, `/invite`, `/profile`. Each non-dev route renders a `FlowPlaceholder` (shared widget under `lib/features/_shared/`) with the screen name + matching user-story range. `DevMenu` at `/dev` lists 5 brand-purple buttons that `context.push` into each placeholder. `MaterialApp.router` wired in `BlabApp`. `flutter analyze` clean, two widget tests green (dev menu renders + navigation works). Verified live on emulator-5554: dev menu boots, tap "Open a chat" → chat placeholder shown with system back arrow. Baselines: `docs/baselines/step-0.3-dev-menu.png`, `docs/baselines/step-0.3-chat-placeholder.png`.
- 2026-05-25 — Communication style updated in CLAUDE.md + memory: user is a designer — short responses, UX terms welcome, no code talk, end-of-step = screenshot + 1-2 sentences + design question.
- 2026-05-25 — Step 1.3 complete. `NewChatScreen` replaces `/chats/new` placeholder. Heading "What do you want to learn?" + subcopy. Search field filters language list in real time. Selecting a language collapses the list and shows a purple-tinted "Learning [language]" card with flag + Change link, info card below ("Only one person can use this link", "Valid for 48 hours" with icons), pinned "Share invite link" CTA at the bottom. Share button opens `showShareInviteSheet` (modal bottom sheet) with WhatsApp / iMessage / Telegram / Email tiles (horizontal scroll, brand colors, tap = scale-down animation then close), Copy link row (clipboard, swaps to "Link copied" + "Now paste it in a chat" hint), and Cancel. Verified picked + info card states on emulator-5554; share sheet code in place (emulator OOM'd before final capture). Baselines: `docs/baselines/step-1.3-new-chat.png`, `docs/baselines/step-1.3-picked.png`.
- 2026-05-25 — Step 1.2 complete. `Chat` model + `kMockChats` seed (Aswin/Tamil, María/Spanish, Lukas/German) + `relativeTime` helper. `ChatsScreen` renders list of `ChatListTile`s (gradient avatar, partner name + flag, last message preview, relative timestamp, purple unread badge) with thin dividers indented past avatar; tap routes to `/chat/:id`. Empty state shows 💬 + "No chats yet" + subtitle + purple "Invite someone" CTA. Bottom tab bar (Chats + Profile) wired — Profile tab navigates to `/profile`. Top-right `+` button routes to `/chats/new` (still a placeholder). Empty state toggleable via `?empty=1` query param + dev menu entry "Your chats — empty". `chats_placeholder.dart` removed. `flutter analyze` clean. Verified on emulator-5554 — populated list + empty state both render. Baselines: `docs/baselines/step-1.2-chats.png`, `docs/baselines/step-1.2-chats-empty.png`.
- 2026-05-25 — PRD § Security & Encryption added (E2EE shape: Supabase Auth + RLS for access, on-device keys, ciphertext-at-rest, per-recipient key wrap, no plaintext in server compute; crypto recs: `cryptography`/`sodium`, XChaCha20-Poly1305 or AES-GCM, X25519+HKDF or sealed boxes; Signal/Matrix-style protocol for forward secrecy). Step 2.2 scope amended to require ciphertext-only message rows. New Step 2.6 — End-to-end encryption — added to Phase 2. Crypto-library pick + key-recovery policy still open in tech-spec.
- 2026-05-25 — Step 1.4 complete. Profile screen with hero (gradient avatar + name "Nastia" + Learning chip for Tamil), settings card (Interface language with current language name in purple → opens language picker sheet, Edit profile, Change password, Log out), and separate red "Delete account" row. Bottom-tab nav reused — Chats tab routes back to /chats. Edit profile screen: large gradient avatar with white camera-icon overlay, "Change photo" link, both open photo action sheet (Take photo / Choose from library / Remove photo / Cancel). Display name field reuses BlabTextField. Save returns to /profile. Change password screen: three PasswordFields (current, new with PasswordStrengthBar, confirm), full-width purple Save button, "Forgot your password?" link to /auth/forgot. Validates non-empty + strength ≥ fair + matching confirm, posts "Password updated ✓" SnackBar then pops to /profile. Delete-account sheet: bulleted list (chats, profile, settings) with warning_amber accent, password field, red Delete forever + grey Cancel. Auth screen US-034: fine print "By creating an account you agree to our Terms and Privacy Policy" shown only in sign-up mode below CTA, with inline brand-purple underlined Terms / Privacy Policy links via RichText + TapGestureRecognizer, each opens a SnackBar placeholder. Routes added: /profile/edit, /profile/password. profile_placeholder.dart deleted. flutter analyze clean, tests green, debug APK builds.
- 2026-05-25 — Step 1.5 complete. Chat view scaffold built — header (back arrow, gradient avatar, name, green-dot "Online", ··· menu), messages list (white incoming bubbles w/ translation subtitle, brand-purple outgoing bubbles, date dividers, 2-min grouping reducing gaps + suppressing timestamps, trailing timestamp + read-tick on last in group), and input bar (auto-growing TextField, dimmed circular send button, keyboard-inset aware). ··· menu opens a custom dropdown with a Material Switch (per-chat `showTranslationsProvider`) and a "Learning language ›" row stubbed with a SnackBar pointing at Step 1.8. Mock conversation seeded in `lib/shared/data/mock_messages.dart` (Aswin/Tamil chat only); other chat ids start empty. State layer = Riverpod 3.x `NotifierProvider.family` for both messages and translation visibility — `addOutgoing` appends a delivered message then flips to read after 1500ms. `chat_placeholder.dart` deleted; router rewired so both `/chat` and `/chat/:id` build `ChatScreen` (path param extracted, defaults to `aswin`). Verification: `flutter analyze` clean, `flutter test` 7/7 green (new `chat_state_test.dart` covers seeding, addOutgoing transition, whitespace guard, and per-chat translation toggle isolation), `flutter build apk --debug` succeeds.
- 2026-05-25 — Step 1.6 complete. Content tokens in target-language bubbles are now individually tappable via `Text.rich` + per-word `TapGestureRecognizer`s (`lib/features/chat/widgets/message_text.dart`). Tap opens a white card popup (`lib/features/chat/widgets/word_popup.dart`) inserted into the root `Overlay`: word (22 w700) + optional romanization (13 italic muted) + row of `Icons.volume_up_outlined` + English gloss, with a downward triangle tail (CustomPainter) anchored to the word's center; popup clamps inside screen ±12 px and flips below the word when there isn't room above. Full-screen invisible barrier dismisses; only one popup at a time. On-device TTS routed through existing `TtsService` (Riverpod) — `isLanguageAvailable` gates the speaker (disabled + "Voice not available" tooltip when unsupported, muted while unknown), `stop()` + `speak()` on tap so replays restart cleanly. Chat screen wires the chat's `learningLanguage.code` (Aswin → `ta`) through `_MessageList` → `_MessageRow` → `_Bubble` → `MessageText`. `flutter analyze` clean, `flutter test` 12/12 green (added `tts_service_test.dart` for locale mapping + `word_popup_test.dart` for tap-opens-popup and tokens-null fallback), `flutter build apk --debug` succeeds.
- 2026-05-25 — Step 1.7 complete. Long-press on bubbles (medium haptic) opens a modal bottom sheet (`lib/features/chat/widgets/message_action_sheet.dart`) with drag handle + Reply/Edit/Copy/Delete for outgoing, Reply/Copy for incoming. Reply mode pushes a `_ReplyBar` (purple left bar + "Replying to <name>" + ellipsised preview + ×) above the input, threading the quoted block as a tinted `_QuotedReply` inset inside the new bubble. Edit mode pre-fills the input from `originalText`, shows an orange `_EditBar`, and on send calls `editMessage` (new `ChatNotifier.editMessage`) which flips `Message.isEdited` (new field) → renders "· edited" 10 px muted in the meta row. Reply + edit modes are mutually exclusive (`replyingToProvider` / `editingProvider` clear one another). Copy → Clipboard + 1.5 s "Copied" SnackBar. Delete → `removeMessage` + 3 s SnackBar with brand-purple "Undo" that calls `insertMessage` to restore at the captured index. `flutter analyze` clean, `flutter test` 20/20 green (new `test/message_actions_test.dart` covers remove/insert/edit, replyTo wiring on `addOutgoing`, sheet contents for both directions, and send-with-reply attaching `replyTo`), `flutter build apk --debug` succeeds.
- 2026-05-25 — Step 1.1 complete. `flutter_riverpod 3.x` added. Interface-language Riverpod provider added at `lib/shared/state/interface_language.dart`, sourced from new 11-language registry in `lib/shared/data/languages.dart`. Auth flow built: `AuthScreen` with sign-up/log-in tab toggle, SSO buttons (Apple hidden on Android per prototype), Blab wordmark + tagline, email validation on blur, password show/hide eye, password strength bar (sign-up only, weak/fair/strong), name field hides in log-in mode, forgot-password link only in log-in mode. `ForgotPasswordScreen` with email field + Send + Back-to-log-in. `ForgotPasswordSentScreen` with mailbox emoji + confirmation. Globe + interface-language code top-right opens `showLanguagePickerSheet` (modal bottom sheet, 11 languages, checkmark on current, auto-saves). Shared `BlabTextField` widget owns label + bordered input + error slot. Routes: `/auth`, `/auth/forgot`, `/auth/forgot/sent?email=…`. `auth_placeholder.dart` deleted. Submit is mocked — `Create account` / `Log in` / SSO buttons all navigate to `/chats`. Backend wiring deferred to Phase 2 (Supabase Auth). `flutter analyze` clean, tests green (boot + strength estimator). Live on emulator-5554: signup, login, forgot password flow w/ inline validation, "Check your email" confirmation showing "me@aswin.sh", language picker sheet — all verified. Baselines: `docs/baselines/step-1.1-{signup,login,forgot,forgot-sent,language-picker}.png`.
- 2026-05-25 — Step 1.9 complete. Invite landing screen (`/invite`) renders three states via `?status=expired|used` query params (defaults to valid + `from=Nastia&learn=uk&teach=ta`): valid shows Blab wordmark + tagline + "Nastia invited you to learn Ukrainian together 🇺🇦" rich heading + reusable `ExchangeCard` (🇺🇦 "She teaches you Ukrainian" ⇄ 🇮🇳 "You teach her Tamil") + "Accept & join" full-width brand CTA → pushes `/invite/signup`; expired shows `Icons.timer_off_outlined` + "This invite has expired" + "Ask Nastia for a new link" + "Get the app" link; used shows `Icons.link_off` + "This invite has already been claimed" + "Get the app". Invitee sign-up screen (`/invite/signup`) mirrors `AuthScreen`'s sign-up form (Name + Email-with-blur-validation + Password + strength bar + SSO above + legal fine print); on success or SSO tap, slide-down "push-style" `OverlayEntry` banner ("Aswin joined! Start chatting.") shows for 2.5s then navigates to `/chats?as=aswin`. `ChatsScreen` now takes `asAswin`; when true, reads `kAswinMockChats` (single Nastia chat seeded with `isNewInvite: true`, `learningLanguage: Ukrainian`); `ChatListTile` renders a brand-purple `New` pill (8/2 padding, 8 radius) on the trailing edge in place of the timestamp + unread badge for invite-state rows. `findChat(id)` helper added to `mock_chats.dart` so `ChatScreen` resolves `nastia` across both POV lists; `_NastiaEmptyState` renders the same `ExchangeCard` (🇺🇦 "You learn Ukrainian" / 🇮🇳 "Help Nastia learn Tamil") centered when the message list is empty — sending the first message removes it. Chat input hint is now derived from the per-chat learning language ("English or <Name>…"). Dev menu's single "Invite landing" entry split into three QA variants + new "Aswin's chats" entry. `invite_placeholder.dart` deleted. `flutter analyze` clean (only pre-existing test-file warnings), `flutter test` 31/31 green (new `test/invite_landing_test.dart` covers all three states via the real `blabRouter`; new `test/aswin_chats_test.dart` covers single Nastia tile + "New" pill and the exchange-card → first-send transition), `flutter build apk --debug` succeeds.
- 2026-05-25 — Step 1.10 complete. Phase 1 polish pass: `connectivity_plus`-backed `onlineProvider` (StreamProvider with 200 ms debounce + `forceOfflineProvider` dev override) drives a new dark-gray `OfflineBanner` mounted above the list in `ChatsScreen` and just under the chat header in `ChatScreen` (animated slide + a11y live region). Cold-open skeletons (`ChatListSkeleton` 3 rows, `ChatViewSkeleton` 5 mixed bubbles) gated by `late final Future<void> _ready` (600 ms chats, 400 ms chat view) using `package:shimmer`; pull-to-refresh wired with brand-purple `RefreshIndicator` and 600 ms mock onRefresh. Send-failure affordances (US-030): new `simulateFailureProvider` flips outgoing sends to `pending`→`failed` after 800 ms; failed bubbles render the red `Icons.error_outline` (already in the model from Step 1.5) and now have `onTap` that opens a new `showFailedMessageSheet` (Retry / Delete) — Retry calls a new `ChatNotifier.retryFailed(id)` which drops the failed bubble and re-fires `addOutgoing`. Message length cap (US-036): chat `TextField` now has `maxLength: 2000` + `buildCounter: (…) => null`, and a custom right-aligned counter row appears below at ≥1800 chars, switching to red at 2000; send button is disabled when length > 2000 in addition to empty. Accessibility (US-033): `BlabTextField` wraps its `TextField` in `Semantics(label: …, textField: true)`; chat header back / more buttons gained tooltips; the green online dot + label are now grouped in a `Semantics(label: 'Online')`; `_StatusIcon` wraps each delivery state with a `Semantics` label (`Sending` / `Delivered` / `Read` / `Failed to send. Tap to retry.`) so read receipts aren't color-only. Dev menu (now a `ConsumerWidget`) gained two toggle rows — "Toggle offline (on/off)" and "Toggle failed-send (on/off)" — rendered as outlined cards with a Switch that reflect + flip the provider state. Verification: `flutter analyze` clean (only the 2 pre-existing test warnings remain), `flutter test` 38/38 green (new `test/step_1_10_test.dart` covers counter thresholds 1800/2000, `forceOfflineProvider=true` rendering the banner inside `ChatsScreen`, a failed bubble showing `Icons.error_outline` and tapping it opening Retry/Delete, and `retryFailed` removing + re-queueing), `flutter build apk --debug` succeeds. Files added: `lib/shared/state/connectivity_state.dart`, `lib/shared/widgets/offline_banner.dart`, `lib/shared/widgets/skeletons.dart`, `lib/features/chat/widgets/failed_message_sheet.dart`, `test/step_1_10_test.dart`. Files changed: `pubspec.yaml` (+`connectivity_plus 7.1.1`, +`shimmer 3.0.0`), `lib/app/dev_menu.dart`, `lib/features/chats/chats_screen.dart`, `lib/features/chat/chat_screen.dart`, `lib/features/chat/state/chat_state.dart`, `lib/features/auth/widgets/blab_text_field.dart`.
- 2026-05-25 — QA bugs fixed: 11 / 11 (BUG-001 through BUG-011). See tasks/qa-report.md.
- 2026-05-25 — Step 2.1 started. Supabase project `bhzcexhebjszwyqvcsxs` linked via `lib/shared/data/supabase_config.dart` (URL + publishable key — public-safe, RLS protects data). `supabase_flutter 2.12.4` added; `Supabase.initialize` runs in `main` before `runApp`. New `SupabaseAuthService` (`lib/shared/services/supabase_auth_service.dart`) wraps `signUp` / `signInWithPassword` / `resetPasswordForEmail` / `signOut` with friendly error mapping. Riverpod providers in `lib/shared/state/auth_state.dart`: `supabaseClientProvider`, `supabaseAuthServiceProvider`, `authSessionProvider` (StreamProvider on `onAuthStateChange`), `isSignedInProvider`. Router gained redirect guard (any non-public path bounces to `/auth?mode=login` when no session) + `_AuthRefresh` ChangeNotifier listening to auth events for live redirect; both tolerate uninitialized Supabase (tests). `AuthScreen` + `ForgotPasswordScreen` now call the real backend with loading spinner + red-banner error pill. Profile log-out calls `signOut` and routes to `/auth?mode=login`. Profile hero pulls display name from session user metadata (falls back to email local-part). `flutter analyze` clean (pre-existing test warnings only), `flutter test` 43/43 green, `flutter build apk --debug` succeeds. Still pending in Step 2.1: live emulator verification (real signup → confirm → log in → log out), Apple/Google SSO console setup, delete-account edge function.
- 2026-05-27 — US-039 final fixes after second round of live testing on Samsung S931B. Two more bugs: (a) premature "Email changed ✓" snack — the previous implementation listened to `AuthChangeEvent.userUpdated`, but that event fires on both the initial `updateUser({email:})` call AND the deep-link consumption, so the snack appeared next to the "Check your inbox" screen. Removed that listener; the snack is now fired only from places we know correspond to actual confirmation. (b) Browser-swallowed deep link — Samsung Internet sometimes drops the `blab://` redirect from Supabase's verify response, so the app never receives the deep-link intent (verified by absence of `app_links` / `supabase.supabase_flutter: handle deeplink uri` lines in adb logcat right after a click). Two-pronged fix: (i) added `errorBuilder` to `blabRouter` that catches stray `blab://auth/email-changed#...` URIs, manually calls `auth.getSessionFromUrl` + `refreshSession`, then bounces to /chats with the snack; (ii) added a `WidgetsBindingObserver` to `BlabApp` that on every `AppLifecycleState.resumed` calls `auth.refreshSession()` and compares the resulting `user.email` to a cached `_knownEmail` — if different, fires the snack. The resume-listener path is the one that actually rescued the test (browser consumed the redirect, app foregrounded → refresh saw the new email → snack). Also added a shared `appMessengerKey` (`lib/app/app_messenger.dart`) + `showAppSnack()` helper wired into `MaterialApp.router(scaffoldMessengerKey:)`, so router callbacks and lifecycle observers can toast without a current `BuildContext`. Known issue (not in code): Supabase free-tier SMTP rate-limits ~4 emails/hour; during testing she hit it after a few sends, recovered after ~30 min wait or by using a gmail `+alias`. Recommendation logged: hook up Resend SMTP in Supabase before any external testers see this.
- 2026-06-10 — Invite flow polish: removed the bottom "you're connected" SnackBar that covered the chat input after accepting an invite (wrong pattern — blocking + transient). Folded the reassurance + nudge into the empty-chat state instead: "🎉 You're connected with [name]" header + the exchange card + "Say hi to start — just type below 👇". Persistent, centered, never blocks the input, disappears on first message. Design option A, approved by Nastia.
- 2026-06-10 — Added Step 2.9 (one chat per pair). Bug found during manual test: re-inviting the same person creates duplicate chats (Nastia↔Aswin had 3). To fix before launch; deferred so it doesn't interrupt the current test pass.
- 2026-06-09 — Safety/legal decisions locked: (1) translator stays **faithful** — profanity/slang translated as-typed, matching HelloTalk/Tandem/Google Translate; child safety handled via age rating + report/block + CSAE policy, not censorship. (2) Minimum age **13+** (stated in Terms + confirmed at signup). (3) Strengthened Terms: explicit Acceptable Use (no illegal sales/drugs/weapons, harassment, hate, etc.) + zero-tolerance **child safety (CSAE)** section with reporting + a Reporting/Blocking section. Privacy policy Children section expanded. Added Step 3.6a (in-app Report + Block) — required by Play UGC/CSAE policy, building before submission.
- 2026-06-09 — Step 2.7 reassessed: translation is code-complete for ALL 10 non-English languages, not just Tamil. The edge function is language-agnostic and the per-message DB cache (table `message_translations`, migration `20260607000001`) was already built and applied on remote — prefetch-on-open + writeback + bulk hydrate all wired, so translations no longer re-fire on cold start. Product decision: dropped the "Translation coming soon" gate for the other 9 languages (ship all 10) — gating would deliberately disable working translation. Only remaining item is on-device verification of a non-Tamil language + DB-cache cold reopen (Nastia's machine).
- 2026-06-09 — Portfolio mode removed from the app. Deleted the dev-menu toggle, the curated demo chat + in-memory portfolio message store, the portfolio translator, and the `Message.translationState` render-hint path (real-chat live translation already covers shimmer/unavailable via the per-chat translation cache). New users now land on the real empty state — no fake demo chat ships. 7 files deleted (4 lib, 3 test), 6 core files cleaned. `flutter analyze` clean (1 pre-existing test warning), `flutter test` 33/33 green.
- 2026-06-09 — Track A (Steps A1 brand swap, A2 hero demo chat, A3 screenshot pass) marked complete per Nastia. Portfolio is shippable. Next: remove portfolio mode from the app and drive toward Play Store v1 release.
- 2026-05-27 — US-039 verified end-to-end on Samsung S931B. Two fixes during live test: (a) Supabase "Secure email change" was ON by default — confirmation went to BOTH old and new addresses, which would block the typo-recovery use case (broken old inbox can't receive); turned OFF in dashboard → Authentication → Providers → Email, so confirmation now goes to the new address only. (b) After Supabase consumed the deep-link tokens, go_router still tried to match `/auth/email-changed` and crashed with "no routes for location"; added the path as a public route that redirects to /chats (or /auth?mode=login if unauthenticated) — the "Email changed ✓" snack is fired by the `userUpdated` listener in BlabApp before the redirect lands. Verified: Edit profile → Email → new address → Send → new inbox link → Blab opens → snack → /chats; logging in with the old email now fails (account email actually swapped).
- 2026-05-27 — PRD US-039 (Change email) added under Flow 2 Profile, just after US-012 Change password. Motivation: signup is deliberately low-friction with no email-confirmation gate, so a typoed address survives signup; the Change-email flow is the deliberate fix-path. Implementation: new `lib/features/profile/change_email_screen.dart` (form → "Check your inbox" success state), new `SupabaseAuthService.updateEmail(newEmail)` wrapping `auth.updateUser(UserAttributes(email:), emailRedirectTo: 'blab://auth/email-changed')`, new public route `/profile/email`, new "Email" row in Edit profile under Display name showing current email + chevron. Confirmation deep link reuses the existing `blab://**` Redirect URLs wildcard (no dashboard change). `BlabApp` now also listens for `AuthChangeEvent.userUpdated` — when the email field actually changes, it shows a global "Email changed ✓" snack via a `ScaffoldMessengerState` key on `MaterialApp.router`. Built + installed to phone for testing.
- 2026-05-27 — Step 2.1 progress: password-reset deep link wired and verified. `sendPasswordReset` now passes `redirectTo: 'blab://auth/reset'`. Android `AndroidManifest.xml` MainActivity gained a `<intent-filter>` for `<data android:scheme="blab"/>` (BROWSABLE + DEFAULT, autoVerify=false). Supabase dashboard → Authentication → URL Configuration → Redirect URLs allow-list now includes `blab://**` (wildcard; the dashboard rejects bare custom-scheme URLs). New `ResetPasswordScreen` at public route `/auth/reset` (added to `_publicPaths` so the unauth redirect doesn't fight it) — new password + confirm, reuses `PasswordField` + `PasswordStrengthBar`, calls `SupabaseAuthService.updatePassword(pw)` which delegates to `auth.updateUser(UserAttributes(password:))`, then routes to /chats with a "Password updated ✓" snack. Initial deep-link attempt used `app_links` + a manual `getSessionFromUrl(uri)` exchange but failed with `flow_state_not_found` — supabase_flutter has its own built-in deep-link consumer that already exchanges the PKCE code before any app-level handler can see a fresh URI. Fix: dropped `app_links` and the manual exchange; `BlabApp` now listens to `Supabase.instance.client.auth.onAuthStateChange` and routes to `/auth/reset` on `AuthChangeEvent.passwordRecovery`. Verified end-to-end on Samsung S931B: forgot-password screen → email arrives → tap link → app opens directly on the new "Set a new password" screen → Save → /chats. Decision recorded in tech-spec: signup uses no email-confirmation gate (low-friction); password reset = implicit verification of a real inbox; a future Change-email flow (US-039, deferred) will be the explicit fix-path for typoed signup addresses.
- 2026-05-27 — Step 2.1 progress: delete-account verified end-to-end. `supabase functions deploy delete-account` succeeded against project `bhzcexhebjszwyqvcsxs`. Two follow-up fixes after live test on Samsung S931B (Android 16): (a) Google-only users have no email/password identity, so the sheet now branches on `SupabaseAuthService.hasPasswordIdentity` (checks `currentUser.identities` for the `email` provider) — password-identity users see the password field, Google-only users see "Type [email] to confirm" (case-insensitive exact-match guard before invoking the function); `deleteAccount({String? password})` now skips the `signInWithPassword` re-auth when password is null/empty (JWT validation in the edge function remains the actual security boundary). (b) Removed the explicit `Navigator.pop` + `context.go('/auth?mode=login')` from the success path — they raced the router's auth-session-stream redirect and threw `'!navigator._debugLocked': is not true.` after a successful delete; the redirect alone now handles the bounce to /auth. Verified flow on phone: sign in with Google → Profile → Delete account → type email → spinner → router auto-bounces to login → Supabase dashboard Users row gone.
- 2026-05-27 — Step 2.1 progress: delete-account wired. `supabase init` scaffolded `supabase/` (config.toml + functions dir). New edge function `supabase/functions/delete-account/index.ts` verifies the caller's JWT via an anon-key user-context client, then calls `admin.auth.admin.deleteUser(user.id)` with a service-role client (URL + both keys auto-injected by the runtime). `SupabaseAuthService.deleteAccount({password})` re-authenticates via `signInWithPassword(email, password)` so a wrong password short-circuits before any server call, invokes the function, and `signOut`s on success. `delete_account_sheet.dart` upgraded to a `ConsumerStatefulWidget` with `_busy` state (spinner inside the red CTA, Cancel disabled mid-call), real error surfacing (wrong password → "Email or password is incorrect", network/function failures → "Couldn't delete your account. Try again."), and on success pops the sheet then `context.go('/auth?mode=login')`. `flutter analyze` clean (pre-existing test warnings only). Pending: `supabase functions deploy delete-account` from a logged-in CLI, then live emulator test.
- 2026-05-28 — Privacy settings screen shipped (US-040 + US-041). New `/profile/privacy` route with `PrivacyScreen`: white settings-card containing two `Switch` rows ("Typing indicators" + "Read receipts"), each with a small grey caption explaining the symmetric off behavior. Below the card, a four-line muted paragraph reiterates the honest privacy promise (E2EE content, no analytics/ads/sale, these two toggles control what your phone sends). Profile card gains a "Privacy" row (shield_outlined icon, chevron) between Change password and Log out. State layer: `lib/shared/state/privacy_settings.dart` exposes `typingIndicatorsProvider` + `readReceiptsProvider` (Riverpod 3 `Notifier`s, both default `true`, hydrated from + persisted to `shared_preferences` 2.3.0 — keys `privacy_typing_indicators` / `privacy_read_receipts`). Hydration is async-fire-on-build so first frame uses the Signal default and snaps to the persisted value once disk read returns; toggles flush to disk on every change. Real enforcement (gating the realtime broadcast + receive paths) lands with Phase 2.2. Also wired log-out confirm dialog (US-010 update / Resolved Decision #15): tapping Log out now opens an `AlertDialog` titled "Log out?" with body "You'll need your email and password (or Google) to sign back in." and Cancel + Log out buttons; only Log out proceeds to `signOut` + route to `/auth?mode=login`. `flutter analyze` clean (pre-existing test warnings only), `flutter test` 43/43 green, `flutter build apk --debug` succeeds, installed on Samsung S931B.
- 2026-05-28 — All 10 PRD Open Questions resolved in one pass. Key calls: (1) multiple language exchanges per user — per-chat learning language; (2) interface-language switch re-renders existing translations immediately; (3) invite link valid until a single successful claim within 48h TTL; (4) exchange card disappears via 200 ms opacity fade; (5) Edit profile Save shows "Profile updated ✓" toast; (6) Log out shows confirm dialog before sign out (Signal-style); (7) TTS V1 = on-device only, disabled state = icon at 40% opacity, no tap/text/tooltip; (8) chat history V1 = ciphertext on server + key device-only + no key recovery → reinstall wipes history; (9) typing indicators ship as Signal-symmetric toggle (default ON, OFF = client never broadcasts AND user doesn't see partner's), **online presence feature dropped entirely** (not even a toggle); (10) Edit window 24h, Delete forever. Bonus: read receipts get the same Signal-symmetric toggle treatment (US-016 rewritten); Supabase region locked to EU (Frankfurt) for GDPR alignment with privacy positioning; Sealed Sender / Double Ratchet / X3DH / libsignal references added to tech-spec for Phase 2.6 study. PRD changes: § Open Questions → § Resolved Questions; new § Privacy posture lays out the honest external promise + technical commitments + what we explicitly don't claim; new US-040 (typing toggle) + US-041 (read receipts toggle); rewrites of US-005, US-010, US-011, US-013, US-016, US-019, US-024, US-027; FR-4 / FR-8 / FR-9 / FR-14 / FR-15 / FR-22 / FR-24 updated + new FR-30…FR-33. Tech-spec Resolved Decisions #8–#15 logged. Word popup also redesigned this session: speaker icon moved to the left of the target-word block (was beside the English translation, misleading affordance); romanization de-italicised; English now joins the same left-aligned column instead of sharing a row with the speaker; TTS-unavailable speaker dims to 40% opacity in place (US-011 / US-018 / FR-24 reflect this). `flutter analyze` clean (pre-existing test warnings only), `flutter test` 43/43 green, `flutter build apk --debug` succeeds, installed on Samsung S931B.
- 2026-05-28 — App icon + native splash shipped. Concept C ("b in a bubble") chosen — orange `#D4694A` bubble (round 3 corners + 22% radius on the bottom-left for the speech-bubble tail), white lowercase `b` glyph extracted directly from the `Logo Blab.svg` wordmark (last letter path) so the icon shares letterforms with the wordmark. White background. Source rendered at 1024×1024 via Chrome headless (`tools/render-icon.html` → `assets/icon/launcher_icon.png`, `tools/render-splash.html` → `assets/splash/blab_splash.png`). Generators wired: `flutter_launcher_icons` 0.14.4 (Android only — adaptive icon foreground = the bubble PNG with 18 px inset, background = white) and `flutter_native_splash` 2.4.6 (Android only — wordmark centered on white, Android 12+ splash uses the same image). iOS skipped — Phase 3. Tech-spec Resolved Decisions #6 (system fonts) and #7 (orange = long-term brand color, purple stays in-app until full guidelines swap) locked. `flutter analyze` clean (pre-existing test warnings only), `flutter test` 43/43 green, `flutter build apk --debug` succeeds. Install on Samsung S931B pending — phone unplugged at install time.
- 2026-05-27 — Photo actions cleanup. (a) "Remove photo" now only renders when a photo actually exists. `showPhotoSheet(context, {hasPhoto = false})` gates the third row; `_PhotoActionsCard` on Edit profile takes a matching `hasPhoto` bool — both default to `false` until Phase 2.2 wires real photo state. With no photo, the sheet collapses to two rows (Take / Choose); the inline card on Edit profile does the same. (b) Cancel button removed from the photo sheet — backdrop tap + swipe-down already dismiss; the redundant row was iOS-leftover. Real picker + Supabase Storage upload deferred to Phase 2.2. `flutter analyze` clean, `flutter test` 43/43 green, build + install on Samsung S931B succeeded.
- 2026-05-27 — Edit-photo discoverability pass. (a) Profile hero avatar (96 px gradient circle on `/profile`) is now tappable — opens the existing `showPhotoSheet` (Take photo / Choose / Remove). Pressed state = scale 0.96 + opacity 0.85, 120 ms easeOut, via the new shared `PressableAvatar` widget at `lib/features/profile/widgets/pressable_avatar.dart`. (b) On Edit profile the photo sheet is gone — three photo actions now live inline directly under the avatar in a settings-card group (white rounded container, header "PROFILE PHOTO" in muted uppercase, three `_PhotoActionRow`s: Take photo / Choose from library / Remove photo (red), divided by hairlines, matching the existing settings-card pattern). Avatar on Edit profile is no longer tappable (purely visual) — actions are right there. Stubbed `_photoAction` shows a 1-second SnackBar per row until a real picker lands. `_PressableAvatar` local class on Edit profile removed (replaced by inline avatar). `flutter analyze` clean (pre-existing test warnings only), `flutter test` 43/43 green, `flutter build apk --debug` succeeds, installed on Samsung S931B.
- 2026-05-27 — Profile UX polish. (a) "Change email" promoted to a top-level row in the profile settings card, sitting between "Edit profile" and "Change password" (icon `Icons.alternate_email`); the old `_EmailRow` inside Edit profile was removed. Pattern matches consumer-app convention (WhatsApp/Telegram/Instagram keep credentials under Account, not Edit profile) and surfaces the typo-recovery path (US-039) one tap earlier. (b) Edit-profile avatar lost both the white camera badge and the "Change photo" link; tapping the avatar still opens the existing photo action sheet. New `_PressableAvatar` wrapper provides the only tap-affordance — `AnimatedScale` 1.0 → 0.96 + `AnimatedOpacity` 1.0 → 0.85 on press, 120 ms easeOut both ways. (c) Decision logged not to add a "Forgot email?" link to the login screen — SSO + the in-app Change email flow cover the realistic recovery path (saved to memory `project_email_typo_recovery.md`). `EditProfileScreen` downgraded from `ConsumerStatefulWidget` → `StatefulWidget` since the Riverpod watch was only feeding `_EmailRow`. `flutter analyze` clean (pre-existing test warnings only), `flutter test` 43/43 green, `flutter build apk --debug` succeeds, installed on Samsung S931B (RFCY20SH9SF) for live verification.
- 2026-05-25 — Step 1.8 complete. Per-chat learning language is now mutable via a new `learningLanguageProvider` (Riverpod `NotifierProvider.family`) in `lib/features/chat/state/chat_state.dart` — seeded from `kMockChats` (Aswin → Tamil, María → Spanish, Lukas → German), falls back to English for unknown ids. New bottom sheet `lib/features/chat/widgets/learning_language_sheet.dart` mirrors the interface-language picker (20 px rounded-top, drag-handle pill, flag + name rows, brand-purple check on current) and adds a pinned brand-purple "Done" button at the bottom; tap a row returns the picked language, Done / backdrop / drag return null. Chat header subtitle replaces the old "● Online" line with a single row holding name + online dot + a 12 px muted "Learning <Name> <flag>" subtitle that reacts to the provider. The ··· dropdown row "Learning language" now shows the current language name on the right in muted gray (auto-width, no wrap — FR-19) and opens the sheet; selecting a language updates header + menu label immediately. `flutter analyze` clean, `flutter test` 26/26 green (new `test/learning_language_test.dart`: provider seeding/fallback/set-isolation + widget test driving the full menu→sheet→pick flow + Done-cancels-noop), `flutter build apk --debug` succeeds.
- 2026-05-30 — Step 2.2 in progress: chat-list Riverpod stream provider landed (Task 6 of chat-sync plan). New `lib/shared/state/chat_list_state.dart` exposes `chatServiceProvider` + `chatListProvider` (an `AsyncNotifierProvider<ChatListNotifier, List<Chat>>`). On build the notifier subscribes to `ChatService.watchMyMemberships()` and refetches `chat_list` on every emission; exposes a `refresh()` method so later message-stream consumers can poke updates without waiting for membership events. Row → `Chat` mapping handles missing `partner_name` (falls back to `?`), unknown language codes (falls back to English), null `last_at` (uses `DateTime.now()`), null `last_body` (empty string), and null `unread_count` (zero). Two unit tests in `test/chat_list_state_test.dart` cover happy-path mapping (partner name, initial, unread count, both language codes, last message) and the empty-rows case — both green. `flutter analyze` clean (pre-existing test warnings only), `flutter test` 48/48 green.
- 2026-05-30 — Step 2.2 in progress: Task 9 of chat-sync plan — dev-only "pair with email" sheet landed so we can exercise the chat flow before real invites (Step 2.3) ship. New `lib/app/dev_pair_sheet.dart` exposes `showDevPairSheet(context)` — a modal bottom sheet with heading "Dev: pair with email" + muted "TEMP — real invites land in Step 2.3" caption, a `BlabTextField` for partner email (validates non-empty + contains `@` on Pair), two language rows (I learn / Partner learns, default English, tap → existing `showLanguagePickerSheet`), full-width brand "Pair" button (shows 18 px white spinner while busy, disabled background dims to 60% alpha), and an inline red error slot. On tap → `ref.read(chatServiceProvider).pairWithEmail(...)`; success pops sheet + `showAppSnack('Paired ✓')` + `chatListProvider.refresh()` so the new tile appears immediately; `PostgrestException.message` checked for `partner_not_found` → "No account with that email.", `cannot_pair_with_self` → "You can't pair with yourself.", `not_signed_in` → "Sign in first.", anything else → "Couldn't pair. Try again." (errors do NOT pop). Wired into `DevMenu` via a new entry "Dev: pair with email…" (path sentinel `__pair__`, us caption `temp — Step 2.3`) just after "Your chats"; the existing `onPressed` handler now special-cases the sentinel to call `showDevPairSheet(context)` instead of `context.push`. `flutter analyze` clean (pre-existing test warning only), `flutter test` 15/15 green, `flutter build apk --debug` succeeds.
- 2026-05-30 — Step 2.2 in progress: Task 8 of chat-sync plan — messages now stream live from Supabase. `ChatNotifier` rebuilt as a `StreamNotifier<List<Message>>` that yields a one-shot history from `ChatService.fetchMessages` followed by realtime snapshots from `ChatService.watchMessages` (soft-deleted rows filtered client-side). `addOutgoing`, `editMessage`, `removeMessage` are now async and delegate straight to the service; outbound sends pop `chatListProvider.refresh()` so chat-list previews update without waiting on membership events. New `ChatService.restoreMessage` (`update messages set deleted_at = null`) backs a fresh `ChatNotifier.restoreMessage` that the chat screen's Undo SnackBar calls — replaces the old in-memory `insertMessage`/`removeMessage` index trick. `retryFailed` + `insertMessage` + the `simulateFailure` send branch dropped from the notifier (Task 12 reintroduces the optimistic + failure path); `simulateFailureProvider` kept for the dev-menu toggle but currently unwired. `LearningLanguageNotifier.build` now reads from `chatListProvider` (English fallback when not signed in / row missing) instead of the deleted `findChat`. Chat screen resolves the active chat via `chatListProvider` (renders `ChatViewSkeleton` while loading or unknown), wraps the messages list in `messagesAsync.when`, drops the failed-tap sheet wiring, and replaces the hardcoded `chatId == 'nastia'` empty state with a generic `_FirstMessageEmptyState` that pulls flags + names off the resolved `Chat`. Mock files deleted: `lib/shared/data/mock_chats.dart`, `lib/shared/data/mock_messages.dart`. Tests deleted (locked in mock-only behavior): `test/chat_state_test.dart`, `test/learning_language_test.dart`, `test/step_1_10_test.dart`, `test/qa_bugs_test.dart`, `test/message_actions_test.dart`. `flutter analyze` clean (pre-existing test warnings only), `flutter test` 15/15 green, `flutter build apk --debug` succeeds.
- 2026-05-30 — Step 2.2 in progress: Task 12 of chat-sync plan — optimistic pending bubbles + restart-surviving offline send queue + reconnected failed-message sheet. New `lib/features/chat/state/pending_sends_state.dart` exposes `pendingSendsProvider` (per-chat `NotifierProvider.family<PendingSendsNotifier, List<Message>, String>`) that holds outgoing messages still in flight (`MessageStatus.pending`) or already failed (`MessageStatus.failed`). State is persisted to `shared_preferences` under `pending_sends:<chatId>` on every mutation and hydrated asynchronously on `build` (returns `const []` immediately, fills in once disk read completes); corrupt payloads are wiped and reset. Serialization keeps id, chatId, originalText, sentAt (ISO 8601), status (`.name`), and a stub of the `replyTo` (`originalText` + `isOutgoing` only — the quoted-preview bubble doesn't need a full reconstruction). `ChatNotifier.addOutgoing` now lays a synthetic `Message(id: 'local-<microSinceEpoch>', status: pending)` into the pending queue, awaits `ChatService.sendMessage`, and on success drops the pending row (realtime delivers the canonical) + refreshes `chatListProvider`; on failure flips the row's status to `failed` and keeps it in the queue. New `retryFailed(localId)` removes the failed row and re-routes through `addOutgoing(originalText, replyTo: ...)`. New `dropPending(localId)` removes a row without retrying (used by the failed sheet's Delete). `chat_screen.dart`: data branch now `ref.watch`es `pendingSendsProvider(chatId)` and merges + sorts pending into the messages list before rendering; `_MessageList` + `_MessageRow` gained `onFailedTap`; failed bubbles get an `onTap` that opens the reconnected `showFailedMessageSheet` whose Retry/Delete actions call `retryFailed` / `dropPending`. The `simulateFailureProvider` dev toggle stays unwired — real network failures drive the failed path naturally. Reconnect-on-online auto-retry deferred (manual retry only for Task 12). `flutter analyze` clean (pre-existing `unused_element_parameter` warning in `word_popup_test.dart` only), `flutter test` 17/17 green, `flutter build apk --debug` succeeds.
- 2026-06-01 — Ship-fast plan locked. Spec at `docs/superpowers/specs/2026-06-01-ship-fast-plan-design.md`. Two tracks: **Track A** (portfolio first — A1 brand swap purple→orange, A2 hero demo chat polish, A3 screenshot pass) inserted as new Phase 2.5 to run in parallel with Step 2.2 wrap-up; **Track B** (Play Store v1) after Track A. Decisions: (a) Step 2.5 push notifications DEFERRED to v1.1 (in-app foreground banner only for v1); (b) Step 2.6 E2EE DEFERRED to v1.1 (plaintext + RLS + EU region for v1, privacy screen rewritten to be honest); (c) new Step 2.7 ships translation for Tamil↔EN + Ukrainian↔EN only, other 9 languages show "coming soon" hint; (d) iOS (Step 3.1 + 3.2) DEFERRED to post-launch — Android-only v1; (e) new Step 3.0 (Sentry wiring), Step 3.5 (Play listing + Data Safety + hosted Privacy/Terms + honest privacy copy), Step 3.6 (Play closed-testing 12+ testers × 14 days policy gate) added to Phase 3.
- 2026-05-30 — Step 2.2 in progress: Task 10 of chat-sync plan — scroll-into-view read receipts. New `lib/features/chat/state/message_reads_state.dart` exposes (a) `messageReadsProvider` (per-chat `NotifierProvider.family<MessageReadsNotifier, Set<String>, String>`) that collects ids via `reportVisible(id)`, dedupes within the in-flight set, and flushes through a 250 ms debounce timer to `ChatService.markRead`; errors are swallowed (next visibility tick retries); (b) `markReadFnProvider` (function-pointer indirection so tests can override per-chat without touching `ChatService`); (c) `readsForChatProvider` (`StreamProvider.family<Set<String>, String>`) that maps `ChatService.watchReads` rows, filters out the current user, and returns the set of message ids the OTHER side has read. `chat_screen.dart` changes: `_MessageList` + `_MessageRow` thread `chatId`; `_MessageRow` is now a `ConsumerWidget` and wraps INCOMING bubbles only in `VisibilityDetector` (key `msg-vis-<message.id>`) — when `visibleFraction > 0.9` we call `messageReadsProvider(chatId).notifier.reportVisible(message.id)`. `_StatusIcon` is now a `ConsumerWidget` that takes `chatId` + `messageId` + `intrinsicStatus`; when intrinsic is `delivered` and `readsForChatProvider(chatId)` contains the id, it renders as `MessageStatus.read` (brand-purple double tick). `main.dart` sets `VisibilityDetectorController.instance.updateInterval = 100 ms` before `runApp` so callbacks stay responsive. `pubspec.yaml` gained `visibility_detector ^0.4.0+2`. New test `test/message_reads_test.dart` covers (i) `reportVisible` coalesces duplicates and flushes once after the debounce window, (ii) separate chats batch independently. `flutter analyze` clean (pre-existing `unused_element_parameter` warning in `word_popup_test.dart` only), `flutter test` 17/17 green, `flutter build apk --debug` succeeds.
- 2026-06-01 — Step A1 marked complete (orange/cream tokens shipped across every screen, custom SVG icon set wired with state-aware tinting, auth screen redesigned SSO-first, all Phase 1 screens still pass their original Done-when rubrics). Step A2 started — portfolio mode for screenshots. New `lib/shared/state/portfolio_mode.dart` (`PortfolioModeNotifier`, persisted to `shared_preferences`, off by default; hydrate + toggle wrapped in try/catch so headless tests don't blow up). New `lib/shared/data/portfolio_data.dart` ships a curated Tamil↔English demo: single `Aswin` chat tile + 7-message conversation (4 incoming Tamil + 3 outgoing Nastia, all timestamped today 9:30–9:38 AM, read ticks on outgoing). Each Tamil bubble carries hand-written `MessageToken`s with English gloss + romanization picked for popup demos (காலை வணக்கம், எப்படி, இருக்கீங்க, காபி, குடித்துக்கொண்டு, அழகாக, பிடிக்கிறது, etc.). `ChatListNotifier.build` + `refresh` and `ChatNotifier.build` short-circuit to the portfolio data when the mode is on; otherwise the existing Supabase paths run unchanged. Dev menu got a new "Portfolio mode (on/off)" switch (orange toggle row, label "Track A screenshots"). `flutter analyze` clean, `flutter test` 17/17 green.

- 2026-06-01 — Step A1 fourth pass — auth screen redesign (Hinge/Tandem SSO-first pattern + no-scroll layout). Old screen had 9+ vertical chunks (top bar, logo text, tagline, segmented toggle, two big SSO buttons, divider, full form, CTA, fine print) and required scroll on 720 p Android; the bluish segmented-toggle background also competed with the cream canvas. New layout: (a) **Top bar** — globe SVG (`assets/icons/globe.svg`, new 24×24 stroke icon matching the chat/profile/sound set) + `EN ›` chevron, no flag emoji; (b) **Logo** — `assets/blab-logo.svg` rendered via `SvgPicture.asset` (40 px tall, real wordmark, brand orange); (c) **SSO picker (default state for sign-up)** — Google + Apple chips, both on the same neutral white surface (`SsoButton` rewritten — Apple's black-on-black `Continue with Apple` chip gone, both now `BlabColors.phoneSurface` + `divider` border + ink text); Apple hidden on Android via `Platform.isIOS` (ship-fast plan: Apple SSO is Phase 3 anyway), so the Android build now shows only one SSO row → less weight; (d) **"or" divider** — short, centered; (e) **Primary CTA** `Sign up with email` (orange filled) toggles `_showEmailForm` → `AnimatedSwitcher` swaps to the email form in place; (f) **Mode switch link at the bottom** — "Already have an account? Log in" / "New here? Sign up" replaces the segmented toggle entirely. Email-form state keeps the form (name + email + password + strength + CTA) plus a `← Back` link to return to the SSO picker. Tagline "Language exchange, real conversations" removed per design call. Log-in mode opens directly on the email form (returning users want email). `_Spacer`s balance the layout vertically so logo + content sit on a 720 p screen with no scrolling. Decisions recorded via AskUserQuestion: direction = Tandem-style → switched mid-flight to SSO-first per user pick; Apple = hidden on Android; language icon = globe SVG (added). `flutter analyze` clean (pre-existing test warning only), `flutter test` 17/17 green.

- 2026-06-01 — Step A1 third pass. (1) Incoming bubble color swapped to kit secondary token `#D6E2E7` (`BlabColors.bubbleIncoming`); bubble border dropped (the blue-gray fill on cream bg carries its own separation, iMessage pattern). (2) Avatar palette stripped of brand orange — partners no longer compete with the brand accent. Palette = teal `#5E8B8C`, mustard `#C99846`, ink `#1F3340`, plum `#9A6A8C`, sage `#5F7A52`. (3) Custom SVG icons wired: `assets/icons/chat.svg`, `profile.svg`, `sound.svg` registered in `pubspec.yaml`. New `lib/shared/widgets/blab_icon.dart` (`BlabIcon`) wraps `SvgPicture.asset` with a runtime `ColorFilter.mode(color, BlendMode.srcIn)` so a single stroke-color SVG tints at any state. Wired into both tab bars (chats screen + profile screen) — Material `Icons.chat_bubble_outline/chat_bubble` + `person_outline/person` replaced by `BlabIcon(name: 'chat'|'profile')`; selected tint = brand, unselected = stone. Wired into word popup speaker — `Icons.volume_up_outlined` replaced by `BlabIcon(name: 'sound')`; enabled (TTS available) = brand, disabled/unknown = stone @ 40 % alpha. `flutter_svg ^2.0.10` added. `flutter analyze` clean, `flutter test` 17/17 green.

- 2026-06-01 — Step A1 second pass — 8-issue code-review fixes. (1) **Avatar key consistency:** `_Avatar` (chat list tile) + `_HeaderAvatar` (chat) now take both `name` and `initial`; `avatarColorFor` keys on the full name everywhere (was previously single-char in those two spots), so the same partner gets the same warm swatch in list, header, and partner profile sheet (Signal/WhatsApp pattern). (2) **Orange overload:** chat-header back arrow swapped from `BlabColors.brand` → `BlabColors.textPrimary` (iMessage/Signal pattern — back arrow is ink, only Done/CTA is accent). Exchange card border swapped from `BlabColors.brand.withValues(.3)` → `BlabColors.divider` (orange-tinted borders read warning-y). Most remaining 60+ brand refs are legit accent moments (CTAs, read tick, tab bar, single auth links, send button, outgoing bubble fill) — left in place. (3) **Selected language row tint:** both pickers (`auth/widgets/language_picker_sheet.dart` interface + `chat/widgets/learning_language_sheet.dart` learning) now paint the selected row with `BlabColors.selectedTint` bg + bold (w700) name + brand check on the right (Telegram/iMessage pattern). Matches the new-chat picked-card. (4) **Word popup max width** bumped 260 → 280 px to absorb the bigger 26 px foreign word for long Tamil compounds like குடித்துக்கொண்டு. (5) Outgoing bubble warmth deferred — visual call after device check, kit ships solid brand. (6) **Header bottom border dropped** — cream ↔ white surfaces carry the separation on their own (Signal pattern), no hairline needed. (7) AnnotatedRegion location on `BlabApp` stays — verified non-conflicting. (8) **Pre-existing `message_reads_test` failure fixed:** `_flushNow` no longer fires `chatListProvider.refresh()` as fire-and-forget; the call is now awaited inside its own inner `try/catch`, so a missing chat-list provider in headless tests (e.g. un-initialized Supabase) silently no-ops instead of unhandled-throwing into the test zone. `flutter analyze` clean (pre-existing unused-param test warning only), `flutter test` 17/17 green.

- 2026-06-01 — Step A1 first pass. `lib/app/theme.dart` rewritten with final v1 tokens (tech-spec Resolved Decision #16): brand `#D4694A`, brandPress `#BB573B`, brandSoft `#F3DAD0`, cream `#EFEBE2` (app bg + chat canvas), white surface, ink `#1F3340`, stone `#9A9490`, line `#E4DCCC`, focusBorder `#E19680` (softer than brand to avoid alarm), selectedTint `#FAF1EC`, plus deterministic warm `avatarPalette` + `avatarColorFor(name)` helper keyed off codeUnits. All five purple gradient `[#667EEA, #764BA2]` avatar instances (chat list tile, chat header, partner profile sheet, profile hero, edit-profile hero) swapped to solid warm swatch via the helper. Text-field focused border in `blab_text_field.dart` + `new_chat_screen.dart` swapped from `BlabColors.brand` to `BlabColors.focusBorder`. Word popup typography updated (`lib/features/chat/widgets/word_popup.dart`): foreign word 22 → 26 px, romanization regular weight (was already non-italic, weight tagged `w400` explicitly for clarity), English translation now `BlabColors.brand` w600. New-chat "Learning [lang]" picked card swapped from brand-tinted bg (`brand.withValues(alpha:.08)` + `.3` border that read warning-y under the new orange) to `selectedTint` (`#FAF1EC`) + neutral `divider` border. Chat input bar: container background now `BlabColors.cream` (chat canvas shows through), top hairline border removed; input pill `fillColor` swapped from `Colors.grey.shade100` → `BlabColors.phoneSurface` so only the input itself is white. Chat header restructured to paint its white into the status-bar safe area: `Scaffold` body wraps in `SafeArea(top:false, bottom:false)`, header `Container` adds `MediaQuery.paddingOf(context).top` as top padding so its white bg extends behind the status bar (WhatsApp/Signal pattern); `_ChatMenu` Positioned `top` now adds the same top inset so the dropdown still sits flush with the header's bottom. `BlabApp` wraps `MaterialApp.router` in `AnnotatedRegion<SystemUiOverlayStyle>` (transparent status bar + dark icons globally) so each screen's top container colors the status bar naturally (chat = white, everything else = cream). `flutter analyze` clean (pre-existing test warning only). Two pre-existing `message_reads_test.dart` cases fail in headless tests (unrelated — `_flushNow` reaches the un-mocked Supabase via `chatListProvider.refresh()`); no behavior change on device. Live verification on phone still pending — no device connected at run-time.
- 2026-06-01 — **Step 2.2 closed.** End-to-end verified on Samsung S931B: two real accounts (Gmail / iCloud) paired via dev sheet, messages persist + round-trip, scroll-into-view read receipts work in both directions (RLS recursion + missing UPDATE policy on `message_reads` fixed; upsert switched to `ignoreDuplicates`), chat overview tile bold + unread badge update live, keyboard auto-scrolls, optimistic bubbles upgrade in place to server rows (no jump), airplane mode keeps last-known messages on screen + queues sends as pending. Architecture switched to reverse `ListView` (standard Flutter chat pattern). Ciphertext at rest deferred to Step 2.6 per the Ship-fast plan; true offline read cache gets its own sub-step before Step 2.5; live two-device sync demo blocked by emulator instability — revisit when a second physical device is around.
- 2026-06-02 — Step A2.5 code complete (portfolio-live-translate plan, Tasks 1–8 + 10). New tech-spec Resolved Decision #17 locks Anthropic Claude Haiku 4.5 via Supabase Edge Function `translate-portfolio` as the portfolio-mode live-translation backend. Code shipped: `TranslationState` optional enum on `Message` (pending/unavailable + `clearTranslationState` flag on `copyWith`); `portfolioMessagesProvider` (mutable per-chat list, append/updateById/reset, seeded from curated portfolio data); `PortfolioTranslator` service + provider (4 s timeout, injectable invoker for tests, `PortfolioTranslationFailed` with reason codes for empty/timeout/invoke/missing); `ChatNotifier` portfolio branch (already logged above); new `TranslationSubtitle` widget (3 states: pending shimmer via custom `AnimatedBuilder` gradient, ready text, muted italic "Translation unavailable" — owns its own divider); chat-screen bubble wired to render the 3 states with the `showTranslation` toggle still gating the row (FR-23 preserved); `PortfolioModeNotifier.toggle()` calls `portfolioMessagesProvider.reset()` on the off→on edge (also brings `lib/shared/state/portfolio_mode.dart` into git tracking — was previously untracked). New Supabase Edge Function at `supabase/functions/translate-portfolio/index.ts`: POST only, 400-char cap, target must be `ta`, calls Anthropic `claude-haiku-4-5-20251001` with a strict-JSON system prompt that returns `{translation, tokens[]}` reproducing the curated chat shape. Tests added: `test/portfolio_messages_state_test.dart` (7), `test/portfolio_translator_test.dart` (6), `test/portfolio_send_test.dart` (4), `test/translation_subtitle_test.dart` (3). `flutter test` 38/38 green, `flutter analyze` clean (only pre-existing `word_popup_test.dart:13` warning). REMAINING: human owner to (a) set `ANTHROPIC_API_KEY` via `supabase secrets set` + `supabase functions deploy translate-portfolio --no-verify-jwt`, then (b) device verification per plan Task 9 (type English in portfolio Aswin chat → shimmer → Tamil + tappable tokens; airplane mode → "Translation unavailable"; off→on resets to 7 seed messages; off-mode chat path unchanged). After device verification, flip Step A2.5 `[ ]` to `[x]`.

- 2026-06-02 — Step A2 extension (portfolio-live-translate plan, Task 4): `ChatNotifier` now drives the portfolio send path through the new live translator instead of early-returning. `build()` watches `portfolioMessagesProvider(chatId)` (replacing the one-shot `portfolioMessages(chatId)` yield) so portfolio mutations re-render. `addOutgoing`, when portfolio mode is on, delegates to a new `_addOutgoingPortfolio` that (a) lays an optimistic English-only bubble (`id: 'portfolio-<microSinceEpoch>'`, `status: delivered`, `translationState: pending`) into `portfolioMessagesProvider`, (b) schedules a 1.5 s delivered → read flip via `Future.delayed` + `updateById`, (c) awaits `portfolioTranslatorProvider.translate(trimmed)` and on success swaps in `translation` + `tokens` while clearing the pending hint (via `copyWith(..., clearTranslationState: true)`), or on `PortfolioTranslationFailed` flips the hint to `unavailable` (bubble stays delivered, no failed status). Whitespace-only input is dropped before any state mutation. Stale `portfolio_data.dart` import on `chat_state.dart` removed. New `test/portfolio_send_test.dart` (4 cases: pending bubble lands, success swap clears pending, failure marks unavailable without flipping to failed, whitespace drops). `flutter test` 34/34 green, `flutter analyze` clean (pre-existing `word_popup_test.dart` unused-param warning only).

- 2026-06-06 — Step 2.7 first slice shipped (Tamil incoming, real chats). Model pivoted from bundled JSON dictionaries to LLM-backed translation via new edge function `supabase/functions/translate-message/index.ts` (parametrized source + target via OpenRouter → gpt-4o-mini, JWT-verified, 400-char cap). Pivot reasons: Tamil agglutination + names + typos make flat dictionary lookups miss most words; LLM gives ~100% coverage at ~$0.001/message and reuses the portfolio infra. Spec at `docs/superpowers/specs/2026-06-06-real-chat-translation-design.md`, plan at `docs/superpowers/plans/2026-06-06-real-chat-translation.md`. New Dart units: `MessageTranslator` service + `messageTranslatorProvider` (`lib/shared/services/message_translator.dart`); `messageTranslationsProvider` per-chat in-memory cache + `translateMessageFnProvider` function-pointer indirection for tests (`lib/features/chat/state/message_translations_state.dart`, `NotifierProvider.family` keyed by chatId, state `Map<messageId, AsyncValue<MessageTranslation>>`, idempotent `ensure(...)` short-circuits on `containsKey`). New tests: `test/message_translator_test.dart` (7), `test/message_translations_state_test.dart` (4) — `flutter test` 49/49 green throughout, `flutter analyze` clean. Chat-screen rework in `lib/features/chat/chat_screen.dart`: trigger lives in `_MessageRow.build` (`Future.microtask` calling `ensure` when `languageCode == 'ta' && !portfolioMode && originalText.trim().isNotEmpty`, fires for incoming AND outgoing — pivot-English model: both sides type English, each viewer sees translation into their own learning language); `_Bubble` upgraded to `ConsumerWidget` taking `chatId`, watches `messageTranslationsProvider(chatId)[message.id]` and renders shimmer (AsyncLoading) / muted "Translation unavailable" (AsyncError) / target-lang main + English subtitle (AsyncData) — same visual layout as portfolio outgoing pending/unavailable paths, which stay intact. Edge-function system prompt iterated twice before working: (a) first pass had tokens reproduce the ORIGINAL source sentence instead of the TRANSLATION, so `MessageText` couldn't paint tappable spans (target-lang segments are what the bubble main slot shows); (b) field name "english" + ambiguous direction caused the LLM to fall back to English-only output. Fixed by rewriting the prompt: tokens reproduce the target translation (segments of Tamil), include `english` field as the source-lang gloss of each target segment, `roman` is romanization of the target (not source); added explicit EN→TA example block; reasserted DIRECTION + that `translation` must NOT echo the source. Live verification on Samsung S931B: Nastia sends English in real Aswin chat → shimmer → Tamil main bubble + tappable tokens + English subtitle. Force-stop / reopen replays translation correctly (in-memory cache only, dies on dispose). Remaining for full Step 2.7 close: English → Ukrainian (Aswin's view), DB-side cache (translations re-fire on every cold start until this lands), "Translation coming soon" copy on 9 other langs. Deploy: `supabase functions deploy translate-message` from project root; `OPEN_ROUTER_KEY` secret reused from `translate-portfolio` deploy. Build gotcha logged: `flutter install` does NOT rebuild — both initial test runs used a stale APK from 2026-06-02 and showed no shimmer; fix is `flutter build apk --release && flutter install`. In-memory cache means cached bad translations from the broken prompt survived until app was force-stopped (`adb shell am force-stop sh.aswin.blab`).

- 2026-06-06 — Step 2.7 second slice + TTS feedback polish. (a) Real-chat translation extended from Tamil-only to **{Tamil, Ukrainian}** by replacing the hard-coded `languageCode == 'ta'` checks in `_MessageRow` trigger gate + `_Bubble` cache lookup with a top-level `_kSupportedLearningLanguages` set and threading `languageCode` through as the dynamic `targetLang`. Edge function already accepted `uk` via its `LANG_NAMES` + `NON_LATIN` registries — no server change. Verified end-to-end on Samsung S931B: Aswin (chat learning language = Ukrainian) sent English → shimmer → Ukrainian main + tappable Ukrainian tokens + English subtitle. (b) Word-popup speaker icon got per-wave fade-in animation. After three implementation attempts (flicker on AnimatedOpacity per-frame; thin wave-1 path rasterized as a vertical bar by `flutter_svg` even after widening the curve; whole-icon scale pulse that the designer rejected), settled on painting the entire speaker shape via a single `CustomPainter` (path coords lifted verbatim from `sound.svg`'s 24×24 viewBox) with explicit per-wave alphas driven by an `AnimationController`. Animation cycle (900ms loop while playing): both waves at 0 alpha → wave-1 fades in over 0–0.45 → wave-2 fades in over 0.2–0.65 → both hold full from 0.65–0.85 → both fade to 0 by 1.0. Idle = both alphas pinned to 1.0 so the static icon reads as the normal sound icon, not a muted one. Speaker tap fires `HapticFeedback.lightImpact()` + flips `_isPlaying` for a fixed 1.6s (flutter_tts exposes no reliable completion callback). Icon never scales. `assets/icons/sound-base.svg` + `sound-wave-1.svg` + `sound-wave-2.svg` stay on disk but are no longer referenced — left for now (CustomPainter could be reverted if the project moves to Rive/Lottie). Verification flow gotcha: every test cycle required `flutter build apk --release` (not just `flutter install`, which reuses the cached APK), then `~/Library/Android/sdk/platform-tools/adb shell am force-stop sh.aswin.blab` to clear the in-memory translation cache before re-testing — both behaviors logged for future device verification steps. `flutter analyze` clean (only pre-existing `word_popup_test.dart` warning), `flutter test` 49/49 green throughout.

- 2026-06-07 — Step 2.7 closed end-to-end. (a) Open gate extended to all 10 non-English learning languages (`kSupportedLearningLanguages` moved into shared `lib/shared/data/translation_support.dart`). (b) Learning-language picks now persist to `chat_members` via new `ChatService.setLearningLanguage` + `chat_members_update_self` RLS policy; `LearningLanguageNotifier.set()` is async, optimistic, with rollback on failure. (c) Cross-account cache pollution fixed: `BlabApp` is now a `ConsumerStatefulWidget` and calls `ref.invalidate(messageTranslationsProvider)` whenever the auth user id changes in the existing `onAuthStateChange` listener. (d) Translations persist to a new `message_translations` Supabase table keyed by `(message_id, target_lang)` with RLS for chat members; in-memory cache key was promoted to a composite `'$messageId|$targetLang'` so the same message viewed in two different target languages caches separately. `MessageTranslationsNotifier.ensure` now checks the DB first, falls back to the LLM, then writes the result back; DB writeback failures are swallowed so they never roll back the successful in-memory `AsyncData`. (e) `MessageTranslationsNotifier.prefetchFromDb(targetLang)` bulk-hydrates the cache on chat open and on every learning-language change, then immediately fires `ensure()` for any message still uncached so the user never has to scroll past an old message to translate it. (f) `chat_list` view gained a `last_message_id` column (appended at the end to satisfy `CREATE OR REPLACE VIEW`'s column-name preservation rule); `Chat` model and `ChatListTile` thread it through. The tile is now a `ConsumerWidget` that reads `messageTranslationsProvider` and fires `ensure()` for its last message, so chat list previews render in the viewer's learning language as soon as the entry lands. Tests: new test covers same-message-different-target-langs caches independently; ensure() switched from microtask-drain to direct `await` (50/50 green, analyze clean). Verified end-to-end on Samsung S931B: change language → all messages re-translate to new target without scrolling; force-stop / reopen / cross-account switch all keep cache coherent; chat list previews swap to learning language on first paint after the per-tile `ensure()` resolves.

- 2026-06-23 — UX audit in progress (tasks/ux-audit.md). Screen 6 (invite landing valid + expired + used): removed logo/language switcher, removed periods from headings, both dead-end states got "Go to chats" CTA. Screen 6b (language picker): English names + alphabetical sort, orange tap animation, card-per-language style with crossAxisAlignment.stretch fix, "Pick a language" (no dot), hello-word CTA. Screen 3 new-chat pick step: same card-per-language layout, "Continue" button, removed step indicator + search bar. Screen 13 (interface language): replaced compact list with card-per-language (native script), pre-selects current on open, "Apply" disabled until selection changes. BlabLanguage model gained `hello` field (native greeting per language). Tests updated for copy changes.

- 2026-06-25 — UX audit continued. Screen 12 (forgot password): back button fixed (context.go → context.push), BrandButton conversion. Screen 1/1b (auth): top-bar simplified, tagline hidden on log-in, "Forgot password?" moved below password field, CTA "Join Blab" / "Log in", mode-switch at bottom, legal footer pinned outside scroll. Screen 2 (chat list): logo in AppBar, FAB (+), Aswin capitalisation fixed in tile. Screen 4 (chat view): partner name capitalised, online dot removed, ⋯ → ⋮. Screen 9 (change password): BrandButton, "Forgot your password?" moved below current-password field. Screen 10 (change email): current-email card → read-only style (cream bg, no border, muted text); helper text shortened to "We'll send a confirmation link. Your old email stays active until you confirm." Screen 11 (privacy): last-line copy fixed — "These two toggles control what other people see while you're chatting." Screen 14 (delete account): warning icons → red, "This is permanent" → bold/larger/dark, "language picks" → "preferences".

- 2026-06-09 — Step 2.3 closed. Real server-issued invite tokens + HTTPS App Link routing. Schema: `public.invites` (token PK, inviter_user_id, inviter_learning_language, 48h `expires_at` default, used_at, used_by_user_id, resulting_chat_id) plus three SECURITY DEFINER RPCs (`create_invite`, `get_invite`, `claim_invite`) — claim is atomic and races on `select … for update`. Token = first 12 hex chars of a UUID (48 bits of entropy, plenty for v1 volumes). Static landing + verified Android App Link shipped on `blab-gray.vercel.app` (vercel project `getblab`, sha-256 from the debug keystore) — pulled forward from the deferred Step 3.7 because custom-scheme `blab://` links aren't auto-detected as tappable by WhatsApp / iMessage / Telegram. Six recipient-state combinations of (inviter vs. receiver) × (valid / claimed / expired) each get their own dedicated screen: receiver lands on the existing landing widget (top bar reflowed to centered logo + globe + EN, progress bar dropped, "Nastia invited you to chat." + "Pick a language to practice."); receiver pick-language step now opens with a live outgoing-bubble preview that updates per-tap (hardcoded greeting per supported lang, no LLM round-trip) and lists all 11 languages in one stable card with a brand-tick that follows selection instead of the old CURRENT / OTHER split. Inviter self-tap routes to a new InviteOwnerScreen with three bodies: valid → "Invite a friend" + URL pill (tap-to-copy with check feedback) + "Valid until …" + full-width Share primary; claimed → success icon + "<name> joined." + "Open chat" jumping to the resulting chat (RPC now returns `resulting_chat_id` + `claimed_by_name`); expired → "Your invite expired." + "Send new invite" → `/chats/new`. Receiver dead-ends (cases 5 + 6) cleaned: dropped the placeholder "Get the app" link, tightened copy to "This invite was already claimed. Ask for a fresh link." / "This invite expired. Ask Nastia for a fresh link." Migrations: `20260607000003_invites.sql` (schema + RPCs), `20260607000004_invites_fix_ambiguity.sql` (alias resolves Postgres "column reference token is ambiguous"), `20260607000005_get_invite_more_fields.sql` (DROP + recreate to add `resulting_chat_id` and `claimed_by_name`). New constants and files: `kInviteHost` in `lib/shared/data/invite_host.dart`, `web/{index.html, i.html, vercel.json, .well-known/assetlinks.json}`, `lib/features/invite/invite_resolver_screen.dart`, `lib/features/invite/invite_owner_screen.dart`. Share sheet `Copy link` row dropped — the URL pill on the owner screen is the single copy affordance. Apps row (WhatsApp / iMessage / Telegram / Email) still fakes success — captured in new Step 2.8 below for real `Intent.ACTION_SEND` wiring before public launch.

- 2026-08-12 — Added **Step 2.11 — The translating state (the wave)** after a design pass on the practice-mode sending gap. Design spec: `docs/superpowers/specs/2026-08-12-translating-state-animation-design.md`, with an interactive reference prototype at `docs/superpowers/prototypes/translating-state.html`. It supersedes fix 1 of the display-fixes spec: that fix removed the two-lane shimmer and left a motionless line, which the device pass showed reads as a broken send. Replaced with a band of light travelling across the words while Blab works (held 350ms so fast replies never flicker), then three strictly sequential phases — words clear left to right, the bubble travels to the translation's measured size while empty, translated words land left to right. Four geometry rules came out of prototyping, each one a bug first: measure the target line by rendering it hidden inside a real copy of the bubble rather than computing the available width (the arithmetic kept missing the bubble's 28px of horizontal padding, producing a line too narrow and therefore too tall); animate width and height as one move; round frozen text widths up, never down (147.09px frozen at 147px wraps its last word and doubles the bubble height); and never let text be on screen while the box is resizing, since a bubble growing taller drags its contents regardless of anchor. Also settled incoming-message behaviour: held until translated, no animation at all, falling back to the original language if translation fails so delivery is never blocked. Still open and deliberately out of scope: what Blab does with messages that have nothing to translate (laughter, emoji, bare times, names, keyboard mashes).

- 2026-08-22 — Simplified the Play Store tracker into one roadmap: one spec-level progress bar, Chat as the expanded Current focus, collapsed Next up launch work, and collapsed After launch ideas. Preserved every launch task and its saved checkbox identity; no task was marked complete.

- 2026-08-23 — Added the unresolved check-asset/read-receipt treatment to the tracker under Chat UI refresh. No receipt behavior was changed and no task was marked complete.

- 2026-08-23 — Implemented the approved Chat / Normal + Practice visual refresh: inline header switch, exact chat surfaces and bubble treatments, supplied chat icon assets, direct failed-send Retry row, and localized Practice composer hint. Debug build and automated suite pass; real-device visual verification remains blocked while the phone is disconnected.

- 2026-08-23 — Completed the Samsung S25 visual pass for the Chat refresh: confirmed Normal and Practice switch states, mode-specific bubble treatments, Practice translate/play expansion and reset on mode switch, and the localized composer hint. Step 2.10 remains in progress pending owner confirmation.

- 2026-08-23 — Chat refresh owner feedback 1: kept the Practice composer at the same one-row height as Normal, fitted the localized reply hint beside the media action, and changed the media icon to `#231208`. Verified on the Samsung S25; Step 2.10 remains in progress for the remaining owner feedback.

- 2026-08-23 — Chat refresh owner feedback 2: restored the Practice hint to the same 15 px type as Normal and changed the guidance to `Type in [learning language] or [primary known language]`, with one-line end truncation and no authored ellipsis. The primary known language falls back to the interface language (English by default) until the user changes it; Step 2.10 remains in progress for further owner feedback.

- 2026-08-23 — Chat refresh owner feedback 3: prevented the 44 px send-button bounds from stretching its arrow artwork beyond 20 px, and added the approved subtle shadow to the round button in Practice only. Step 2.10 remains in progress for further owner feedback.

- 2026-08-23 — Chat refresh owner feedback 4: kept the Practice-only send-button shadow at its full subtle strength while the empty button itself dims, so the elevation remains visible in the default empty state. Step 2.10 remains in progress for further owner feedback.

- 2026-08-23 — Chat refresh owner feedback 5: increased the Practice-only send-button shadow from the visually disappearing 10% negative-spread treatment to a clearer 18% shadow with 3 px offset and 8 px blur; Normal remains flat. Step 2.10 remains in progress for further owner feedback.

- 2026-08-23 — Chat refresh owner feedback 6: kept the send arrow solid white in both empty and active states, moving the 40% disabled treatment to the circle fill only; the icon stays crisp while the background still communicates availability. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 7: removed the Practice-only 156 px minimum message width so short bubbles now hug their content like Normal, while longer messages retain the existing maximum width and wrap. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 8: moved reaction badges to the bubble edge nearest the conversation center — right for received messages and left for sent messages — in both modes. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 9: unified reaction badges to `#FFFCF8` fill with a `#DCD2C8` outline and limited their subtle shadow to Practice mode; Normal reaction badges remain flat. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 10: made the entire Normal/Practice switch a single toggle target, so tapping either icon, the active label, or any capsule area always flips to the other mode while preserving the existing reset behavior. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 11: added directional empty-background swipes — left moves Practice to Normal, right returns Normal to Practice, with no wraparound or page-drag animation; bubble swipes remain reserved for Reply. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 12: removed the filled pill treatment from date labels, so Today, Yesterday, and weekday labels now sit directly on the chat canvas. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 13: replaced the background mode-swipe behavior from feedback 11. Mode switching is tap-only again; swipe-to-reply now spans the full horizontal row aligned with each message, including the empty canvas beside its bubble, while open canvas outside message rows does nothing. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 14: matched the long-press action bar to the collapsed composer height, removing the 2 px message-viewport shift when selection opens. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 15: restored complete word descriptions by rejecting learning lines that omit per-word metadata and invalidating incomplete cached entries. Word popups again show the learning-language word, Latin-script transliteration, and primary-known-language translation. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 15: removed the standalone language-aid error icon and replaced its Retry artwork with the approved refresh asset. Failed sending continues to use `#C62828` text plus the same refresh asset; single-check remains deferred. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 16: corrected the header hierarchy with 10 px back/avatar/name/switch spacing, the new six-color avatar palette, a 36 px shadowed header avatar, and a 15 px heavy `#46281C` centered name. Preserved the no-presence privacy decision; only the existing `typing…` state may add a second line. The device pass reduced the initially tested 16 px identity-to-switch gap to 10 px so ordinary two-word names stay readable at 360 px. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 17: made swipe-to-reply deliberate rather than scroll-sensitive. Reply now needs 64 px of accepted horizontal travel and horizontal movement at least 1.5× the vertical movement; short drags and diagonal up/down gestures reset without replying, across both bubbles and their surrounding message-row background. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 18: fixed the translation failures introduced by the complete-word-metadata gate. Provider word tokens now recover harmless spacing/punctuation drift while retaining every gloss and transliteration, successful responses must include token data, and cache completion validates the primary known language rather than the separate app language. Verified on the Samsung S25 with both `Hi` → `Привіт` and a longer English sentence → Ukrainian; the word popup shows `Привіт`, `Pryvit`, and `Hello`. Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Chat refresh owner feedback 19: restyled the word description with a left-aligned 22 px heavy learning word, 13 px muted transliteration, 1 px divider, 14 px semibold primary-known-language translation, and a top-right ink audio action. The white card and arrow now share one `#E7D7D0` outline with an open join and no internal divider. Verified on the Samsung S25 with `Привіт` / `Pryvit` / `Hello`; Step 2.10 remains in progress for further owner feedback.

- 2026-08-24 — Implemented Step 2.11’s approved message lifecycle: delivered-only processing, 180/350 ms speed branches, glyph wave, measured clear → reshape → land, atomic incoming/caption hold, one quiet retry within 10 seconds, protected-content bypass, localized failure/status copy, cache/mode/edit/delete safeguards, scroll deferral, and reduced motion. Automated checks pass; Step 2.11 remains in progress for the owner’s connected-phone matrix.

- 2026-08-25 — Form preference changes now invalidate open-chat translation state and force a fresh server evaluation for the active target/interface pair; this prevents stale gendered cache rows from surviving a form change or `Not set`, while preserving other readers’ language caches. Added the local refresh RPC, fixed the quiet retry path, and verified the focused translation state suite plus static analysis. Step 2.11 remains in progress for the owner’s connected-phone matrix.

- 2026-08-25 — Chat translation prefetch now starts background resolution for every eligible delivered message after cache hydration, with three concurrent live requests. Existing cache hits hydrate immediately; same-language `none` results remain cached and subsequent visibility callbacks are idempotent, so scrolling no longer restarts resolved or failed states. Step 2.11 remains in progress for the owner’s connected-phone matrix.

- 2026-08-25 — Fixed two caption lifecycle defects: same-language correction candidates are rejected and retried when they drop earlier caption content, and same-language `none` results now settle into normal authored styling instead of remaining muted. Photo captions no longer begin translation while an outgoing image is still pending upload, so delivery reliably starts the approved wave. Step 2.11 remains in progress for the owner’s connected-phone matrix.

- 2026-08-25 — Removed the chat-header `Translating…` status for both outgoing and incoming processing. Translation now resolves silently inside the message lifecycle; the header’s optional second line is reserved for the partner’s real `typing…` presence only. Step 2.11 remains in progress for the remaining owner device matrix.

- 2026-08-25 — Preserved full-color emoji during the translating wave by separating the unchanged base content from a semi-transparent moving highlight layer. Text keeps the approved muted-to-light motion, while emoji no longer receive the disabled-looking gray recolor. Step 2.11 remains in progress for the remaining owner device matrix.

- 2026-08-25 — Fixed recurring translation failures caused by treating optional word-popup metadata as a hard provider requirement. Full-message translations now settle even when token glosses or transliterations are unavailable; only a cross-language response that copies the authored text is retried. Verified the Ukrainian phrase and long English message resolve through the local provider; Step 2.11 remains in progress for the remaining owner device matrix.

- 2026-08-25 — Softened the delete-message confirmation by changing Cancel from brand orange to the shared muted gray action color. The dialog surface remains Material 3 `surfaceContainerHigh`, currently `#FFF7E4E0` in the app theme; Step 2.13 remains in progress for the remaining owner device matrix.

- 2026-08-25 — Updated the delete-message confirmation to a white `#FFFFFF` surface with a 1 px `#E7D7D0` outline, preserving the rounded dialog shape; Step 2.13 remains in progress for the remaining owner device matrix.

- 2026-08-25 — Corrected long-press reaction placement after selection expands a bubble with its learning-language line or changes the list height for the action row. The floating emoji row now re-reads the selected bubble’s live geometry after layout, so it stays above or below the full highlighted message and only overlaps when the viewport leaves no clear space; Step 2.13 remains in progress for the remaining owner device matrix.

- 2026-08-25 — Changed the long-press reaction row to prefer the space above the selected bubble, keeping it away from the next message’s learning-language line. It falls below only when the upper space is unavailable, and overlaps only for a viewport-filling message; Step 2.13 remains in progress for the remaining owner device matrix.
- 2026-08-25 — Refined long-press reaction placement: the emoji row now floats over surrounding message bubbles instead of pushing the list down, while keeping the selected bubble unobstructed whenever a full row fits above or below it. Only a screen-filling selected message may be overlapped; Step 2.13 remains in progress for the remaining owner device matrix.
- 2026-08-25 — Audio playback now stops whenever the open interaction or word popup is dismissed, including taps outside a long-message Listen action. Playback requests are generation-guarded so a pending long utterance cannot restart after dismissal; Step 2.13 remains in progress for the remaining owner device matrix.
- 2026-08-26 — Unified delivery and translation error notices: both now use plain 12 px medium `#C62828` text, size to their content, and align directly to the message bubble edge without a forced-width row, icon, pill, or background; Step 2.13 remains in progress for the remaining owner device matrix.

- 2026-08-26 — Approved the grammatical-form redesign: persistent ellipsis/numbered markers, one default-open multi-person chooser, history resolution, revised beginner copy and styling, and authoritative saved forms with automatic visible correction instead of a contradiction chooser. Updated US-042, FR-34, FR-35, and Steps 2.8/2.12; device validation remains pending.

- 2026-08-26 — Updated Chats/Profile navigation artwork to the supplied 20 px assets, set the Profile name to regular `#46281C`, matched the Practice avatar shadow, and set the floating New chat button fill to `#F88C5A` while preserving its geometry and behavior.

- 2026-08-26 — Removed language flags from the Chats name row so contact names display without a leading flag.

- 2026-08-26 — Redesigned the floating New chat action as a 44 px circular `#F88C5A` button with the centered 20 px white plus asset.

- 2026-08-26 — Updated photo-free avatars in the chat header, Chats list, and Profile to show two compact white heavy initials at 12 px.

- 2026-08-26 — Tuned the two-letter fallback sizes proportionally: 12 px in the 36 px chat header, 16 px in the 48 px Chats avatar, and 28 px in the 96 px Profile avatar; all remain white and heavy.

- 2026-08-26 — Matched the floating New chat button shadow to `#231208` at 17% opacity, x 0, y 2, blur 6, replacing the default elevation shadow.

- 2026-08-26 — Softened the floating New chat shadow to 13% opacity while keeping x 0, y 2, and blur 6 unchanged.

- 2026-08-26 — Replaced the Chats wordmark with the supplied `blab-logo 2` artwork, preserving its header placement and scale.

- 2026-08-26 — Added the requested `#231208` 17% shadow (y 2 px, blur 6) beneath Chats-list profile avatars.

- 2026-08-26 — Updated the Profile surface to `#FAF7F2` and removed the visible Profile heading while preserving the existing layout spacing.

- 2026-08-26 — Added the Profile Known languages group with live selection count, primary-language star ordering, wrapping language pills, and a 44 px add-language tap target that opens the existing picker.

- 2026-08-26 — Regrouped Profile settings into Account, Settings, Log out, and Delete account sections with 24 px group spacing; preserved each existing action, with password visibility still tied to the account identity and Notifications now always listed.
- 2026-08-26 — Restyled Profile settings containers to `#FFFCF8` with `#E1DAD2` outlines and changed standard row labels to regular 15 px `#46281C`; retained the selected interface-language treatment and red Delete account styling.
- 2026-08-26 — Reordered the primary known-language pill so its language name appears before the star.
- 2026-08-26 — Replaced Profile row icons and navigation chevrons with the supplied SVG assets, using the 20 px variants for rows and the supplied 16 px star for the primary-language pill.
- 2026-08-26 — Matched the Chats and Profile surfaces and bottom navigation to `#FAF7F2`, and aligned the individual chat loading canvas to the same background.
- 2026-08-26 — Moved the reply composer divider to the top edge of the quote preview, leaving the quote and text field visually continuous beneath it.
- 2026-08-28 — Fixed word descriptions across all 11 learning languages: cached meanings now survive provider punctuation/spacing, apostrophes and hyphens remain one tappable word, Latin-script languages always receive a transliteration row, and German pronunciation plays despite Samsung's incorrect voice-availability result. On the connected Samsung S25, German audio played, tapping another word replaced the open popup in one tap, tapping elsewhere dismissed it, and long press opened message actions without opening a word description.
- 2026-08-28 — Simplified Translation preferences by removing section subtitles and using the direct rows `Your gender form`, `[Name]’s gender form`, and `Conversation tone`; Step 2.8 remains in progress for its remaining persistence and language QA.
- 2026-08-28 — Applied the approved Translation preferences visual tokens: `#FAF7F2` canvas, `#FFFCF8` header/cards, `#E1DAD2` card outlines, and the regular warm-ink title, label, and value hierarchy; Step 2.8 remains in progress pending device review and remaining QA.
- 2026-08-28 — Combined all three chat Translation preferences rows into one outlined container, reduced the page title to regular 18 px, and replaced the back/row chevrons with the supplied 20 px icons in the approved colors; Step 2.8 remains in progress pending device review and remaining QA.
- 2026-08-28 — Tightened the Translation preferences header so its title begins at the same horizontal position as the chat-header avatar, with the same compact back-control spacing; Step 2.8 remains in progress pending device review and remaining QA.
- 2026-08-28 — Restyled the floating chat settings menu as a warm elevated counterpart to Translation preferences, with the approved surface, outline, radius, typography, right-aligned supplied arrows, compact rows, divider, and subtle shadow; Step 2.8 remains in progress pending device review and remaining QA.
- 2026-08-28 — Reordered dated learning-language boundaries to date label → `Now learning [language]` → messages and tightened the marker’s lower spacing so it introduces the messages that follow; Step 2.11b remains in progress pending the owner language-history matrix.
- 2026-08-29 — Set the dated learning-language boundary rhythm to 18 px from previous bubble → date, 10 px from date → `Now learning [language]`, and 10 px from marker → next bubble; Step 2.11b remains in progress pending the owner language-history matrix.
- 2026-08-29 — Diagnosed the failed private-language-history device pass: language revisions and prepared variants save correctly, but the chat still gates history with the obsolete single cutoff and does not refresh its cached marker timeline after a language change. Step 2.11b remains in progress pending the client-era repair and a repeated device matrix.
- 2026-08-29 — Replaced the chat's obsolete single-cutoff rendering with per-message private language-era selection and refreshed the marker timeline after each saved switch. The connected Galaxy S25 now preserves Ukrainian history across later English/German eras and shows both new markers; Step 2.11b remains in progress for the remaining owner matrix.
- 2026-08-29 — Added the approved 10 px top and bottom breathing space when `Now learning [language]` sits between message bubbles; the date-led 18/10/10 rhythm remains unchanged.
- 2026-08-29 — Added unsupported-source handling: messages detected outside Blab’s supported language set keep their authored text and show a neutral localized `Blab doesn’t speak this one yet — try [learning language].` hint in 12 px `#917869`, with no Retry, Listen, Original, or word-description actions. Added CJK text eligibility so Chinese messages reach source detection. Focused tests and static analysis pass.
- 2026-08-29 — Refined source detection so expressive repeated letters, playful capitalization, chat abbreviations, and confidently identified names do not fall into the unsupported-language hint. Names retain their identity and are transliterated when the target script differs; `OMG`/similar expressions follow natural target-language meaning. The edge-function prompt and contract coverage now encode these rules.
- 2026-08-29 — Stabilized chat photo rendering while scrolling: attachment images now reuse their loaded instance and retain the current frame during chat refreshes, preventing scroll flicker in the photo bubble and reply thumbnail.
- 2026-08-29 — Made account-specific chat snapshots and language timelines open from their last verified device copy before a stalled server response; the connected Galaxy S25 retained both English and German learning markers while the local service was unavailable.
- 2026-08-31 — Reproduced the private-language-history regression from both Alice and Bob in the Codex browser and traced it to missing revision-1 timeline rows for chats created after the timeline migration; recorded the reusable bug-test flow in `docs/blab-bug-squash-draft.md`. No fix started.
- 2026-08-31 — Translation-retry reliability: stopped page-wide cache misses from competing with the delivery preparation queue; focused regression and related chat checks pass. Browser confirmation remains open because the in-app send control did not accept the automated tap.
- 2026-09-07 — Removed the 48-hour invite expiry from the product and technical rules. Added Step 2.3b so new and existing unclaimed links stay valid until one friend claims them, with no time-based expiry.

- 2026-09-07 — Approved the minimal invite-flow redesign and wrote `2026-09-07-invite-flow-redesign-design.md`. Step 2.3b now covers the full replacement: static web fallback, no contacts or pre-invite language choice, normal email-auth continuation, claim/edge states, the undimmed in-chat language sheet, first-time mode tips, and the approved invite-opening loading state. Invite creation is disabled offline; a valid claim already in progress resumes on reconnection.

- 2026-09-07 — Reorganized the owner-facing launch tracker into Current focus → Next up → After launch. Current focus now starts with Invite flow and records the locally built chat, language, offline, and surface-refresh work as spec, finish, owner-check, commit, and GitHub-push steps. The completed Practice, Chat, and message-lifecycle checks remain durable; the four remaining grammatical-form checks stay open. Added the post-launch invite-urgency exploration, while keeping any expiry conditional on a successfully created link.

- 2026-09-07 — Changed the launch-roadmap progress bar to count completed and remaining tasks, rather than only fully completed specs. It still shows the separate count of launch specs whose every task is complete.

- 2026-09-07 — Moved the “what Blab is” and “how Blab works” explanations from Invite flow into the separate Onboarding tracker flow.

- 2026-09-07 — Step 2.3b implementation plan added at `docs/superpowers/plans/2026-09-07-invite-flow-redesign.md`; the step remains in progress and all owner tracker items remain unchecked pending implementation and physical verification.

- 2026-09-07 — Local invite audit reproduced incomplete English setup, lost offline continuation, native Copy failing to rotate links, and a broken logo on nested web invite URLs. Repairing Step 2.3b and recording the separate post-domain Play-install verification in both launch trackers; no owner check marked complete.

- 2026-09-08 — Recorded local invite proof for native Copy, signup/installed recipients, required first-language selection, two-way Alice/Bob messages, existing-pair reuse and offline/Back recovery. Kept Step 2.3b and owner tracker gates open for public-domain/store verification and owner confirmation; evidence lives in `docs/qa/2026-09-08-invite-flow/`.

- 2026-09-08 — Applied the owner’s invite-card refinement: moved the one-friend helper below the card and removed its bullet. Updated US-008 and the invite design, verified the installed Android screen, and captured screenshot 22. Step 2.3b and owner launch checks remain open.

- 2026-09-08 — Refined the invite helper to the owner’s `Only one friend can use this link`; synchronized US-008 and the design and captured the updated installed Android screen (23). No launch checkbox changed.

- 2026-09-08 — Applied the owner’s required-language-sheet UI parameters, replacing the undimmed treatment with an 8% warm veil and adding the warm surface, compact divided rows, selected check, and slim scrollbar. Recorded responsive/system-font choices in tech-spec Decision #31 and verified Android captures 24/25 plus scroll/Back/retry safeguards. Invite owner checks remain open.

- 2026-09-08 — Replaced the newly drawn language-selection check with the owner’s existing 20 px check asset and removed the unused duplicate. Verified the installed Android selected/saving state in screenshot 27 and successful English persistence afterward; no GitHub push or owner completion checkbox changed.

- 2026-09-08 — Enlarged required-language tap targets from 48 to 56 px and sheet content from 442 to 520 px. Hid the empty-state card until setup completes, with a regression proving it returns afterward. Android screenshot 28 and eight focused checks verify the refinement; owner launch checks remain open.

- 2026-09-08 — Recovered the landing-topic handoff, verified the local homepage matches both live domains, and prepared the approved invite page in the separate landing site without altering the homepage. Step 3.7 is in progress but publication awaits Nastia’s GitHub/Vercel access; store listings and Play signing remain explicit release gates.

- 2026-09-09 — Verified landing-site GitHub WRITE access and recovered homepage commits; narrowed Step 3.7 access blocker to personal Vercel sign-in/project verification. Owner checks remain open.

- 2026-09-09 — Published invite source to the separate landing repository (`7d89f47`); confirmed automatic Vercel connection, but production deployment was blocked by Vercel. Public invite routes remain 404 and no owner/release check is complete.

- 2026-09-09 — Owner screenshot identified the Vercel block: Hobby private-repository author access. Guided owner-authored GitHub documentation update as the next publication attempt; no deployment success or owner check claimed.

- 2026-09-09 — Verified successful owner-triggered Vercel publication and live invite routes on both domains; captured mobile screenshot 29, verified logo navigation and install referrer, and confirmed homepage unchanged. Step 3.7 and owner release tests remain incomplete pending store/signing/install handoff.

- 2026-09-09 — Started the owner-requested ordered invite completion pass, prioritizing failure/retry verification and source preservation before two-device sharing and final store-install handoff. No owner check marked complete.

- 2026-09-09 — Fixed the confirmed setup-refresh race and verified 78 focused checks plus Android packaging; synchronized FR-22 with the already approved warm veil/hidden empty state. Local backend is unavailable, so fresh database/device integration remains pending.

- 2026-09-09 — Committed and pushed invite repairs/evidence (`9e66db4`) to `fix/invite-flow-verification`; remote hash verified. Kept owner acceptance and Step 2.3b open; next prerequisite is identifying the two Android devices and a matching reachable test version/environment.

- 2026-09-09 — Completed the owner-requested Alice browser/Bob emulator invite pass and captured 15 screenshots. Restored the local backend, re-ran no-expiry/pair-race integration and 15 database checks, and retained full launch/share/store gates. No app code changed.
- 2026-09-10 — Verified Messages draft/return and native Copy/dismissal; Gmail requires login and WhatsApp/Telegram require a signed-in phone. Recorded current missing release-signing files, production placeholders and permanent-domain association 404 as private Play test blockers. Evidence saved; no app changes or owner gates completed.

- 2026-09-10 — Owner approved the narrowed social-sharing/clipboard check after reviewing its exact contents. Marked both matching tracker entries done, replaced exhaustive share-target acceptance with the explicitly accepted scope, and retained the untested-app limitations and remaining invite/store gates.

- 2026-09-10 — Repeated the installed invite journey with Alice browser/Bob emulator. Normal real-link opening fails because the domain association is absent. Temporary user approval isolated successful downstream flows, then was removed and failure reproduced. Saved 14 screenshots and membership/duplicate checks; installed-link and store gates remain open.

- 2026-09-10 — Prepared and pushed the permanent-domain association fix to landing main `db051ec`; four regression/site checks pass and homepage is unchanged. Vercel rejected contributor publication. Original release signing files remain missing, so live/matching-app verification is blocked and no installed-link completion is claimed.

- 2026-09-10 — Owner README edit triggered successful association publication (`fefed30`). Verified live HTTP 200 JSON, correct controlled release identity, and unchanged homepage. Publication blocker resolved; matching signed-app and Play verification remain open.

- 2026-09-10 — Recorded owner deferral of automatic installed-app invite-opening verification until after launch; retained unverified status and separate Play install-continuation gate.

- 2026-09-10 — First Ukrainian owner-requested test recorded wrong-person selection, inactive Change and untranslated outgoing self-reference; kept grammar completion open pending repair approval and retest.

- 2026-09-10 — US-042 refined with the owner-approved message-bound immediate-correction window; implementing under Step 2.8 without broad historical rewriting.

- 2026-09-11 — Implemented the bounded US-042 correction window and repaired accessibility-triggered Change resets; Alice/browser and Bob/emulator journey passes locally. Owner checks remain open; wrong-person/false-success translation defects remain separate.

- 2026-09-11 — Replaced Step 2.12 chooser/expiry scope with owner-approved automatic name suggestion, feminine fallback, persistent once-per-person note and existing Settings navigation; owner and complete language-matrix checks remain open.

- 2026-09-11 — Recorded local automatic-form note verification and new Chats-preview canonical-form mismatch. No owner launch checkbox or full grammar milestone completed.

- 2026-09-11 — Hardened automatic grammatical forms after independent review: shared caches are private-preference-free and role-stable, both rendered forms retain their own lookup metadata, saved/cleared preferences reconcile correctly, and stale edit/delete callbacks cannot reclaim a note. Focused server/client checks and scoped analysis pass; the existing server failure, 10 existing Flutter UI-contract failures, Chats-preview mismatch, owner/device review, and full language matrix remain explicitly open. No deployment, commit, or push performed.

- 2026-09-11 — Replaced unsafe multilingual subject heuristics after final review: German nouns no longer look like people, common English/German direct clauses resolve, Dutch possessive `je` and ambiguous Italian `sono` stay audit-owned, and generic Spanish/Portuguese noun endings no longer claim participant identity. All 28 ownership tests and 31 focused Flutter checks pass; the existing server/UI baseline failures and owner/device gates remain open.

- 2026-09-12 — Completed the approved translation-reliability follow-up: provider calls now have bounded deadlines, reconnect retries exclude permanent failures, privacy and ephemeral chat state are account-isolated, tone changes request fresh translations, and all 11 primary known languages are accepted by server completion. Verified 473 Flutter tests, 80 Deno translation tests, 135 database tests, formatting, diff checks, and clean static analysis. Owner/device acceptance gates remain unchanged.

- 2026-09-13 — Repaired and locally accepted the remaining translation edge cases with Alice in the browser and Bob in the Android emulator: `No` resolved to `Nein`; abbreviation-plus-name text translated naturally in German, Hindi, and Ukrainian; completed history stayed fixed across a tone switch; incoming/outgoing unsupported-language guidance used the correct author-aware copy; and Bob-to-Alice translation passed. The local provider's grammatical-form audit blocked a fresh respectful-output screenshot, so owner/device launch gates remain unchanged. Evidence: `docs/qa/2026-09-12-translation-edge-cases/README.md`.

- 2026-09-13 — Recovered valid translations from optional grammatical-form audit failures, restored local delivery-worker configuration after resets, replaced stale red failures when unsupported cache results arrive, and standardized unsupported copy to `Blab doesn’t speak this one yet.` Alice browser/Bob Android acceptance proved both reported English questions in German and Chinese-plus-name without Retry. Evidence: `docs/qa/2026-09-13-translation-failure-recovery/README.md`.

- 2026-09-13 — Audited the Chat, Chats, Profile, Known Languages, and Translation preferences refresh with Alice in the browser and Bob in the Android emulator. The requested surfaces, avatar hierarchy, composer, Normal/Practice navigation, reaction/action row, Profile organization, global grammatical-form selector, and per-chat form/tone controls are already built and visually coherent on Android. Two-way Alice/Bob messages persisted and rendered on both clients; 75 focused checks passed, then the full Flutter suite passed 476 tests with 15 integration skips and clean static analysis. No blocking Android visual fix was found. Wide Flutter web remains desktop-stretched but is outside the Android launch target. Emulator Wi-Fi dropped during the pass; re-enabling it restored local Supabase reachability, so this was recorded as test-environment noise rather than an app defect. Owner acceptance checkboxes remain open pending owner confirmation.

- 2026-09-13 — Corrected the offline-photo QA fixture after owner review: photo-only messages now use empty captions and create no translation work. Repeated the Android offline/recovery matrix, replaced the misleading screenshots, and kept Step 2.4a open for owner acceptance.

- 2026-09-14 — Expanded offline-photo QA to captioned photos in both directions. Supported English, German, and Spanish captions followed the normal translation lane; unsupported Chinese retained authored text with the concise neutral hint; emoji-only captions created no warning. Android offline restart preserved the photo and caption but lost the already completed translated view, so account-scoped offline translation recovery remains open as L-26. A local Spanish-to-German Retry also remained provider-limited at the grammatical-form audit. Added focused photo-caption regressions and kept owner launch checks open.

- 2026-09-14 — Added US-050 / FR-44 and Step 2.14 for the approved single account-wide Reading script choice: native by default, Hindi/Tamil only, current settings visuals, cached retroactive rendering, exact authored text, whole-sentence native fallback, and Alice-browser/Bob-Android owner evidence before completion.

- 2026-09-14 — Completed Step 2.14. The shared native/English-letter Reading script preference now appears contextually in Profile and chat, updates complete cached Hindi/Tamil learning text without new AI work, preserves authored text and native audio, and refreshes Profile chat eligibility before rendering. Alice browser, Bob Android, Profile, word-popup, fallback, history, and synchronization evidence passed and the owner approved the screenshots. Final verification passed 520 Flutter checks, 146 database checks, Realtime readiness, and 11 local integration checks; 15 environment-gated Flutter checks and 3 live-provider integration checks remained intentionally skipped.

- 2026-09-14 — Aligned the invite helper with the invite-card edge and set a 16 px gap below the card. Step 2.3b remains in progress pending owner visual acceptance.

- 2026-09-14 — Matched the required first-time picker to the handled Settings picker's `567 / 932` viewport-height proportion, rechecked browser + Android, and received owner visual acceptance. Began a read-only inventory of current action, offline, recovery, and message-level feedback states before any redesign.

- 2026-09-14 — Completed local implementation and Android acceptance for the owner-approved transient-feedback slice: the close icon is gone, language-change Undo remains for 4 seconds, passive confirmations use 2.5 seconds, unrelated taps keep feedback available, navigation dismisses it, and the saved target locale supplies the message and action copy. English, German, Spanish, and Ukrainian each fit the compact one-line Snackbar on the default emulator viewport. The owner approved the screenshots on 2026-09-15 and authorized integration to main; the broader feedback/offline redesign is unchanged.

- 2026-09-15 — Owner approved removing redundant success feedback from Edit Profile and Known Languages: both explicit Save/Apply flows return with their updated values visible, while failures stay where the action happened. Local implementation removes the hidden success Snackbars and makes route-triggered Snackbar dismissal safe during Navigator rebuilds without dismissing newer destination feedback. Focused checks, device screenshots, and owner acceptance pass.

- 2026-09-15 — Owner approved the Password updated feedback direction and the final Android screenshot: a compact light acknowledgement pill, new leading 20 px check-circle asset, localized copy without the trailing textual checkmark, no close icon, and a 2.5-second timeout. Both change-password and recovery-password success routes use the shared destination-safe presenter; all four locale strings, 538 Flutter checks, static analysis, Android rendering, and test-account password restoration pass.

- 2026-09-15 — Owner approved reusing the passive-success pill for Email changed, then corrected its destination from Chats to Profile. Confirmed same-account address changes now open Profile before showing the localized icon-first 2.5-second pill; direct callback-route visits remain silent, and browser-resume and auth-event paths deduplicate through the updated baseline. Focused checks, static analysis, 545 Flutter tests, and the clean Android confirmation flow pass; the test account email was restored. Final owner screenshot approval remains pending.

- 2026-09-15 — Owner approved removing the obsolete Invite sent feedback. The unreachable legacy share sheet, its dedicated share-target helpers and tests, and the inaccurate `inviteSent` copy were deleted across all four locale catalogs. The surviving Android native-share flow still returns quietly after opening Messages. Formatting, static analysis, 536 Flutter checks with 15 environment-gated skips, repository search, diff checks, debug APK compilation, and Android evidence pass; owner screenshot review remains pending.
- 2026-09-15 — Replaced the hidden blocked-chat design with the owner-approved V1 recovery flow: message and person reporting stay accessible, Block requires concise Telegram-style confirmation, the conversation remains visible with `You blocked Name · Unblock`, immediate-send pickers still exclude blocked partners, invite reuse preserves the block, and the database helper now freezes sending in either direction. Android verified the dialog in English, German, Spanish, and Ukrainian; the blocked chat remains in Chats; message reporting stays reachable by long press; and Unblock restores the composer. Final verification passed 541 Flutter tests with 15 environment-gated skips, 155 database tests, static analysis, log inspection, and diff checks. QA reports, blocks, and Bob's interface language were restored; owner screenshot approval remains pending.
- 2026-09-15 — Rechecked the retained person-report flow after scope clarification. English, German, Spanish, and Ukrainian all show the localized title and six complete reasons on Android; a real person report persisted the expected user/chat evidence in Supabase, showed the acknowledgement, and was deleted afterward. Fixed the reason sheet to scroll on shorter screens and added four-locale regression coverage. Final verification passed 590 Flutter tests with 15 environment-gated skips, 155 database tests, and static analysis; Bob was restored to Ukrainian.
- 2026-09-16 — Started the owner-approved partner safety refinement: the partner profile becomes a full page, person reporting becomes a Signal-style spam confirmation with Report / Report and block / Cancel, and the six-reason bottom sheet remains only for message reports. Step 3.6a stays in progress pending implementation, four-locale Android evidence, and owner acceptance.
- 2026-09-16 — Implemented the partner safety refinement on `codex/feedback-followups`: the profile is now a full page; person reporting uses one centered spam confirmation with Report spam / Report and block / Cancel; message reporting retains the six-reason bottom sheet. Android verified the profile and dialog in English, German, Spanish, and Ukrainian. A real Report and block saved a person-level `spam` report without message content, created the block, changed the profile action to Unblock, and showed the factual acknowledgement; the QA report and block were removed afterward. Final verification passed 606 Flutter tests with 15 environment-gated skips, 155 database tests, 11 local integration tests with 3 provider-only skips, static analysis, and UI detector review. Owner screenshot acceptance remains pending.

- 2026-09-18 — Owner approved Packet B07A after the final Ukrainian marker correction. The complete chat localization layer covers unread and learning-history markers, menu/sheet language names, required and optional language selection, hidden chat errors and recovery actions, photo/permission/empty states, mode tips, grammatical-form and reaction accessibility copy, and Ukrainian informal singular voice. The Ukrainian learning marker uses natural accusative sentences for all eleven supported languages, including `Тепер вивчаєш українську.`. The compact Practice control and Ukrainian composer hint fit at 1080×2400. Final verification passed 596 Flutter tests with 15 environment-only skips, clean static analysis, and a clean UI detector. The installed Android APK matched the reviewed build SHA-256 `4132a9c1d05946ca019dc08e54001d0a1104646698685b7c39af592a752b116b`.
- 2026-09-19 — Owner approved Packet B07B. Outgoing and incoming message actions, quick reactions, reaction details, reply/edit presentation, Read, translation failure/retry, Spanish gallery/photo preview, and Ukrainian delete confirmation all localize and fit. Authored German messages remain unchanged. The Android media-permission dialog correctly follows the device OS language; all app-owned photo UI follows Blab's Interface Language. The installed APK matched the rebuilt SHA-256 `312f78b847f0a06ddb9307cd56a824c467e117a8fda32c2d117de02ad0b0315c` before review capture. No product repair was required; the disposable local fixture was removed after approval.
- 2026-09-19 — Captured Packet B08 shared-system/accessibility evidence. The four Interface Languages retain correct copy, but the empty Chats action and bottom navigation break at 200% text size; transparent recovery AppBars make Android status content white on cream; and the offline live region duplicates its TalkBack label. The initially reported 44 dp New Chat issue was corrected after rendered-target verification proved the Material target is already at least 48 dp.
- 2026-09-19 — Implemented the approved Packet B08 accessibility repairs: the empty-state action grows with 200% text, bottom-navigation icon/label spacing remains readable, recovery AppBars request dark Android status content, and the offline banner exposes one localized live-region label. Added regressions for all repaired behavior plus the existing 48 dp New Chat target. Normal mode was also reviewed on the verified Android build: translated messages remain primary, Original reveals authored text inline, and outgoing/incoming long-press actions are role-correct and unclipped. Full verification passed 601 tests with 15 environment-only skips and clean static analysis; repaired owner evidence is pending review.
- 2026-09-19 — Owner approved Packet B08 and the Normal-mode review. The 200% empty-state layouts, recovery status icons, single offline announcement, proven 48 dp New Chat target, translated Normal baseline, Original reveal, and role-correct outgoing/incoming long-press actions are accepted. The exact reviewed packet will be published after fixture cleanup and a fresh verification gate.
- 2026-09-19 — Extended the approved Normal-mode review to Spanish and Ukrainian. Both translation targets persist after cold reopen and their five-action rows fit. Owner rejected the first Ukrainian `Звичайний` width repair as over-expanded, then approved the revision that preserves the original 129 dp minimum and sizes only the active Ukrainian segment to its icon, full label, and compact 8 dp side padding. The approved APK passed 602 Flutter checks with 15 environment-only skips, clean static analysis, a clean UI detector, and an exact installed/build fingerprint match.
- 2026-09-19 — Owner approved the L01 Dutch repairs and asked Practice to match Normal's compact content-hugging mode control. Focused regressions now cover natural Dutch closed compounds, complete one-word corrections, suppression of duplicate Latin romanization, and a 129 dp Practice minimum that grows only around its active label. Full verification and real-client evidence remain pending.
- 2026-09-19 — Completed the repaired L01 Dutch verification. A cold Android reopen shows the compact content-hugging Practice control, first-attempt `Wij is` → `Wij zijn` correction, and persisted `morgenochtend` translations in both directions; the `bloemenmarkt` popup no longer repeats identical romanization. Final verification passed 603 Flutter checks with 15 environment-only skips, 94 Deno translation checks, clean static analysis, and a clean diff check. The installed APK exactly matched SHA-256 `a973a6018186dfb725a662ccb8575e974899113f504ac865ef3918f3a82718d7`. Repaired owner evidence is pending approval.
- 2026-09-20 — Owner approved Packet L01 and the language-independent per-word romanization rule: identical normalized reading text is hidden, while any distinct reading aid remains visible. Primary Known Language routing for non-English word descriptions and explanations remains assigned to the later K-series device matrix. Publishing the exact approved Dutch packet after disposable-fixture cleanup and a fresh gate.
- 2026-09-20 — Completed Packet L02 English review with English Interface Language, German Primary Known Language, and English Learning Language. German-to-English translation and English corrections passed in both directions; German word help and correction explanations routed independently of the English interface; duplicate Latin romanization stayed hidden; English word/sentence audio remained reachable. All 10 preparation jobs completed ready on their first attempt, and the installed Android APK matched the published L01 build exactly. Owner review is pending.
- 2026-09-20 — Owner approved Packet L02 English. Publishing the exact reviewed evidence after removing its disposable local chat and rerunning the full verification gate; the reusable Alice and Bob accounts remain for L03.
- 2026-09-20 — Completed Packet L03 French review with English Interface Language, German Primary Known Language, and French Learning Language. Translation, correct-French preservation, one-word corrections, German explanations, both message directions, and `fr-FR` word/sentence audio passed; all 10 preparation jobs completed ready on their first attempt. Word help exposed one routing defect: every stored French token gloss was English even though the prepared package correctly carried German as its Primary Known Language. Root cause is the preparation service accepting token descriptions without verifying their requested language; owner repair approval is pending.
- 2026-09-20 — Compact continuation handoff: interface localization and accessibility review for English, German, Spanish, and Ukrainian are complete and merged to `main`. Language-engine packets L01 Dutch and L02 English are approved and published on the preserved `feat/localization` branch. L03 French is otherwise clean, but must not be approved until French word help follows the Primary Known Language (`librairie` must show German `Buchhandlung`, not English `bookstore`). After repairing and rechecking L03, continue L04-L11 in order: German, Hindi, Italian, Portuguese, Spanish, Tamil, Turkish, Ukrainian; then complete the K-series Primary Known Language routing/switching matrix. Keep the feature branch for this continued work.
- 2026-09-20 — Repaired L03 French word-help routing at the provider contract. The shared prompt had requested the Primary Known Language but demonstrated token glosses only in English; the example is now language-neutral and focused retries explicitly require a gloss in the requested known language. Two regressions pass, the full language-engine suite passes 96/96, and the exact real French/German message now stores German glosses for both viewers (`librairie` → `Buchhandlung`) without a hardcoded dictionary or extra AI call. Android evidence is clean; final full-app verification and owner approval remain pending.
- 2026-09-20 — Owner approved Packet L03 French after confirming the repaired `librairie` → `Buchhandlung` word help and sentence translation. Publishing the exact reviewed provider-contract repair and evidence after disposable-fixture cleanup and a fresh full gate; the reusable Alice and Bob accounts remain for L04 German.
- 2026-09-21 — Completed Step 2.4 on Android. Persisted pending bubbles now remain visible after force-stop and offline reopen even when a new chat has no cached server history; the empty local state still shows the existing load error and Retry. The same message auto-delivered once after reconnect, translation recovered, the forced server-failure retry path passed, and temporary QA data was removed.
- 2026-10-02 — Ported the missing L-26 offline completed-translation recovery onto current `main` without the dirty branch's unrelated SSO, QA-plan, or stale tracker changes. Ready text and photo-caption packages are cached per account/chat with source and language-era validation, a 50-message bound, and account-data cleanup. Focused checks passed 70 tests; the full Flutter suite passed 792 tests with 15 environment-only skips, and analysis/formatting are clean. Warm invite routing required no port because current `main` already contains and tests the exclusive `app_links` ownership fix. Physical same-device offline review remains pending.
- 2026-10-02 — Ported only the approved runtime assets from the dirty branch: the hedgehog launcher source and adaptive foreground, generated Android density icons, and the missing Google/email onboarding SVGs. Added a packaging regression and refreshed only the signup-method visual baseline to include the restored icons. Android emulator review passed for both the app drawer icon and auth-method screen; the full Flutter suite passed 793 tests with 15 environment-only skips, and analysis/formatting are clean. Draft icon concepts and unrelated QA artifacts remain excluded.
- 2026-09-11 — Added the owner-approved Telegram-inspired reaction-row motion: anchored 250 ms soft overshoot, 30 ms emoji cascade, 150 ms fade dismissal, and reduced-motion handling. Focused chat tests, static analysis, Android release packaging, and the owner-approved emulator motion capture pass; Step 2.13 remains open for the later full device matrix.

- 2026-10-10 — Preparing the owner-requested private Android installation from current remote main. Reconciled the existing settings, translation-quality, offline recovery and opening-animation work already integrated there. Ported the missing reaction-row motion from `0bef138`, preserving the newer warm surface and localization, plus empty language-era collapse (`0db10cd`) and historical reply regression (`decb716`). The separate own-message/mixed-language branch remains excluded pending its recorded offline failure and unfinished QA. No AI conversation work is included. Tester delivery, signing restoration, hosted-backend checks, and physical-phone acceptance remain pending; no launch checkbox is completed.
- 2026-10-10 — Private-test integration verification: 803 Flutter checks passed with 15 environment-gated skips; analysis, formatting and whitespace checks pass. Firebase App Distribution was enabled on the existing Blab Android application; no release or invitation was sent. Distribution is blocked on restoring the original signing material from its owner backup (1Password authorization timed out) and validating the hosted backend: the saved production and staging hostnames did not resolve, and the available management credential did not expose either project. No replacement key, backend or Firebase project was created. CI and installed-phone acceptance remain separate gates.
- 2026-10-10 — Release recovery update: the original signing identity is restored and the existing production Supabase project is healthy. With explicit owner approval to clear generated data without a backup, applied all 32 pending migrations (70 total), deployed the four candidate functions, and restored the translation-worker configuration. Backend parity verification passes. All 26 accounts and 229 original messages remain; generated translation cache changed from 5 rows to 0. No backup was created. The existing Play listing was verified. Production environment validation now stops on the remaining SENTRY_DSN placeholder; no signed private release, tester invitation, or installed-device acceptance is claimed.
- 2026-10-10 — Owner approved connecting Sentry through the existing GitHub identity. Reused the existing Blab Flutter project and restored its public DSN only in ignored production configuration. Production environment validation now passes without bypassing checks. Private APK preparation continues; no crash-event receipt, Firebase upload, invitation, or owner-device acceptance claimed yet.

- 2026-10-10 — Signed production APK 1.0.0 (5) built from remote main `5b1cae7`; original upload certificate and package verified. Exact APK installed and cold-launched on disposable Android 36 emulator `blab_release_20261010`; German interface preference survived a same-version replacement installation and no Flutter/AndroidRuntime errors were recorded. This is not a Play-signed predecessor update or account/chat retention test. Firebase received release `2v3021l2089o8`; downloading it back produced the identical SHA-256 `e7e686a0f92b18a1f002ceb7b7ff11189dbd3b2851a617c1cf82c51a849f1bf7`. Registered the existing upload-certificate fingerprints and a dedicated Android OAuth client, retaining the existing Play client; the approved tester is now on the OAuth testing allowlist. Firebase distribution is staged for one tester but not sent, pending exact release-note/invitation approval. Physical sign-in/chat, signed-update acceptance and crash-event receipt remain open. Evidence and manifest: `/Users/aswin/clawd/projects/blab/release/private-20261010/`.

- 2026-10-10 — Owner reported the legacy auth entry in private version 5. Traced the current Welcome/Learn/auth/name/language flow to merged commit `d35816e`; no newer missing onboarding branch was found. Live `onboarding_auth_refresh` returns false. Adding an explicit private-artifact preview define while retaining public server control. Version 5 invitation was sent with approved wording and Firebase confirmed the intended recipient as Invited. Corrected signed APK, exact update retention, and owner acceptance remain pending.

- 2026-10-10 — Private onboarding preview verification: 804 Flutter checks passed (15 environment-only skips), analysis/format/whitespace passed. Signed version 6 built from remote main `3e55e58`; exact v5→v6 Android replacement retained German, then Welcome → Learn dialogue/popup → signup choices → email form and cold-reopen EN retention passed. Firebase received `0ro5ngjau3pq8`; download-back SHA-256 equals tested `6b31a5998dbb6eac32c39ee9d47d42ba72037d2354dfd1fcbee5c8c5a2ba6100`. Public rollout remains false. Owner then requested restoring an older animation; distribution is paused pending identification of opening logo versus Learn conversation. No v6 notification sent, owner-phone/account/chat acceptance still open. Evidence: `/Users/aswin/clawd/projects/blab/release/onboarding-20261010/`.

- 2026-10-10 — Owner clarified the requested replacement is the app-launch Blab logo, not the Learn dialogue. Recovered and delivered the earlier faster and slower clips for exact A/B identification; existing launch source is unchanged while that choice is pending. Captured the exact current version-6 cold launch as a comparison baseline. Corrected onboarding remains included, and Firebase version 6 remains undistributed.

- 2026-10-10 — Nastia selected the attached `blab-opening-animation-1.8s-motion-only.mp4` reference in topic 8856. Its SHA-256 exactly matches the saved outbound preview. Ported the retained corrected animation source from `opening-animation-integration`, including the first-frame visible a and post-frame startup hold, without changing onboarding or the preserved source checkout. Signed version 7 verification and tester delivery are in progress; no physical-device acceptance claimed.

- 2026-10-10 — Selected launch-animation restoration integrated into remote main as `a393ebe`; 804 Flutter checks passed with 15 environment-only skips, analysis/format/shell/whitespace clean. Signed 1.0.0 (7) retains original certificate and replaces v6 without clearing data. Exact Android candidate preserves EN, plays a → la → bla → blab before Welcome, does not replay on same-process resume, and skips decorative motion with Android animation scales disabled (settings restored). Firebase release `50pug58i76k1g` download-back SHA-256 matches `a2eff933cfa844d57c0d4bf4836afc476d68a7ee9ababfff3374975e27f22d29`. Actual launch video and Welcome screenshot delivered in topic 8856. Distribution to the selected tester remains staged pending exact new wording approval. No signed-in account/chat retention or physical-phone acceptance claimed. Evidence: `/Users/aswin/clawd/projects/blab/release/logo-20261010/`.

- 2026-10-10 — Learn-in-context motion repair: the outgoing correction now masks only its glyphs during clear and land, preserving one stable bubble frame instead of repeatedly resizing as the line is wiped and redrawn. The incoming risotto reply remains visible for 1,200 ms before the vocabulary popup (previously 500 ms); the cycle is 7.75 seconds. Focused timeline, geometry, reduced-motion, visual-baseline tests, static analysis, formatting, and diff checks pass. Android visual verification and signed private distribution remain pending; the available release emulator is unresponsive and the other active emulator is reserved for separate work.

- 2026-10-13 — Investigating the reported repeat opening logo after profile setup. Bootstrap now claims opening motion once per app container; later onboarding resolution retains loading/error recovery without replaying the wordmark. Focused routing checks passed 26 tests; full Flutter gate passed 806 with 15 environment-only skips, and analysis/whitespace checks passed. Android end-to-end verification and release delivery remain pending; no installed-app change claimed.

- 2026-10-13 — Repeat opening-logo repair integrated to main as `75cd19d`. Local Android Alice setup → Chats and logout → Welcome/Learn → email login → Chats passed without wordmark replay; cold-launch motion still plays. Signed production 1.0.0 (9) replaces the archived v8 on a dedicated Android 36 emulator and retains the German interface preference. The signing certificate matches v8. This does not prove production signed-in account/chat retention or physical-phone acceptance. Exact artifact and recorded evidence: `/Users/aswin/clawd/projects/blab/release/logo-once-20261013/`. Firebase release `35vmmdg1qnnj0` is distributed to the existing approved tester; console shows Invited 1 / Accepted 1 / Downloaded 0. Download-back SHA-256 matches the installed candidate `6b11cac0ad6d0e67e6940bf6c980914e24eebf381e57ec20b3d16abc8102454b`. Actual Android screenshot delivered in topic 8856. Physical-phone acceptance remains pending.

- 2026-10-13 — Investigating the reported stuck incoming history and failed English Practice. Reproduced a ready-message rendering barrier behind older uncached incoming history; restricting the barrier to active requests passes 59 focused and 807 full Flutter tests (15 environment-only skips), with clean analysis. Live tester usage reached the 200-request daily cap before diagnosis; worker HTTP history contains 361 authentication failures. The functions’ default anonymous/service-key digests differ from the verified project API keys, and the dedicated existing-message worker probe is rejected as a non-worker. Preparing explicit Blab-scoped verified backend key configuration without disabling JWT verification or changing API keys. Android acceptance and delivery remain pending.

- 2026-10-13 — History repair verification: ready translations no longer wait behind any unrelated message request; missing and actively translating older-message regressions pass. Full Flutter suite: 808 passed, 15 environment-only skips; analysis and 17 release contracts pass. Local Android cached-fixture Practice/Normal states were inspected, with provider-backed generation explicitly not claimed by that fixture. Live worker authorization now accepts the verified Blab-scoped credentials without weakening JWT checks. A live repair probe identified semantic-audit word-metadata failure; metadata repair now restores immutable paragraph/emoji separators and permits independently meaning-verified Latin text to remain readable when optional popup metadata fails, while non-Latin reading aids remain required. Backend suite: 125 passed. Live repaired-message completion and beta delivery are still pending.

- 2026-10-13 — Repaired live translation probe passed HTTP 200 for the tester’s existing outgoing message (English text length 219; job ready). Refunded failed-attempt usage conservatively against 61 successful same-day cache rows: request usage 200 → 61, characters unchanged at 28,604; the 200-request/100,000-character guard remains unchanged. Main contains repair commit `e090a20`. Signed version 10 retains the original certificate and replaces v9 without uninstall; German persisted against the retained same-emulator v9 baseline. The immediate new pre-update capture only showed the opening wordmark, and is not a new language baseline. Firebase release `5cv4ktu1c9uh8` is distributed to the existing approved tester (Invited 1 / Accepted 1 / Downloaded 0). Download-back SHA-256 equals the installed candidate `5c79ae0eaca2848d4a12869fb19749c85e6c12edfe7a5dff8ccd20ebb4aeab92`. Local Android proof was delivered in topic 8856. Physical-phone acceptance and the non-Latin word-help matrix remain outside this English/cached-history verification.


- 2026-10-13 — Rechecked the existing PRD exceptions with Nastia: US-015 / FR-13 keep understood languages authored in Normal and translate unknown incoming languages into the primary known language; no mode redesign or PRD change. Found that the existing open-chat subscription watches message_translations, but production published only message_prepared_packages. Added the missing publication under unchanged membership RLS, applied the migration transactionally via linked Management SQL and recorded migration history. Database recovery/security/primary-language checks pass 36 assertions; focused translation-state/presentation checks pass 46 and chat-language checks pass 22. A real authenticated local Realtime connection received a committed cache row; installed Android local fixture replaced the final Retry on history message 40 without navigation (other fixture misses intentionally remain). Production publication membership is verified. Request allowance had reached 200 again; conservatively restored it to 85 successful eligible cache rows, leaving 35,174 character usage and all caps unchanged. Existing version 10 contains the client subscription; no replacement APK is needed. Production phone acceptance and any independent provider failure remain unverified. Evidence: /Users/aswin/clawd/projects/blab/release/spec-recovery-20261013/.


- 2026-10-13 — Both translation latency and false failure repair in progress, requested by Nastia after production message delays of 28–72 seconds. Independent first two semantic reviewers now run concurrently with the same two-vote / three-call ceiling. Read-only active preparation evidence prevents duplicate foreground AI requests and preserves the existing translating state while authoritative work is current (two-minute bound); genuine failures keep the ten-second quiet-retry fallback. Updated US-043 / FR-36 and lifecycle spec for the explicitly requested active-work distinction, leaving language/correction exceptions untouched. Focused Flutter checks pass 69, backend checks 120, and database readiness/privacy assertions 7. Device verification, live timing and version 11 delivery are pending.


- 2026-10-13 — Translation-speed/active-work verification: full Flutter gate passes 810 checks (15 environment-only skips); analysis is clean; backend suites pass 127 and database readiness/realtime/privacy/mode assertions pass 43. Android local synthetic incoming/outgoing jobs remain translating beyond ten seconds while current work is confirmed, show Retry after the activity bound expires, and recover automatically when committed cache rows arrive. These screenshots prove rendering/status recovery, not live model quality. Local model timing could not be measured with the separate local utility credential; no production key or routing policy was changed. Source-blind anchoring and two agreeing semantic reviews remain mandatory; independent review pairs and unchanged-candidate language-lane reviews now run concurrently. The new RPC and function are deployed to the existing production project. Exact signed v10→v11 replacement passed on the dedicated release emulator, retaining the previously recorded German preference; signing certificate unchanged. Failed-attempt allowance conservatively restored for both reported participants: Nastia 200→135 (39,309 characters unchanged), Aswin 200→36 (34,994 unchanged); all caps unchanged. Version 11 Firebase distribution and download-back verification are being finalized; physical phone latency/acceptance remains pending. Evidence: /Users/aswin/clawd/projects/blab/release/translation-speed-20261013/.


- 2026-10-13 — Version 11 delivery complete from source `790ce35`: Firebase release `2tmvfgd1uva58` sent to the existing approved tester (Invited 1 / Accepted 1 / Downloaded 0 at verification). Download-back exactly matches the signed installed APK; evidence/manifest holds its SHA-256. Android synthetic status/recovery screenshot delivered in topic 8856. No claim of instantaneous translations or measured production speedup; physical-phone timing and acceptance remain pending.


- 2026-10-13 — Nastia completed seven-item version-11 feedback batch and authorized root-cause repair. Addressed shared Practice/Normal mask, reverse-list anchor geometry and virtualized targets, missing quote-tap navigation, swipe reply focus/presented-text mismatch, route-stack Back fallthrough, and push receipt/tap cache gaps plus fixed 400ms chat paint delay. Existing completed translation/correction/language-era exceptions retained. Added actual viewport/pending fixtures and regressions for both mode directions, older paginated quote navigation, keyboard/reply/Back precedence, notification cache/account isolation and non-destructive latest-history refresh. Android full-flow verification and version 12 delivery remain in progress; physical FCM receipt/cold-background acceptance is not yet claimed.

- 2026-10-13 — Version 12 delivered from source `33b7e02`: 818 Flutter checks pass (15 environment-only skips), analysis and whitespace clean. Android synthetic fixture verifies immediate authored Normal content while Practice waits, both mode anchors, quote jump to an older paginated original, real swipe keyboard, first Back cancelling reply and next returning to Chats. Exact signed v11→v12 replacement preserves German interface and original certificate; Firebase release `5535jm1dlagc0` sent to the previously approved tester, and download-back SHA-256 matches `7017468d91f18d1518cb5cd7e328560c943e9f5347754df29656501bcf8cc633`. Notification prefetch/account isolation and warm-cache tap sequencing are covered by tests; physical FCM/background timing and production phone acceptance remain pending. Synthetic cached translations are not model-quality evidence. Evidence: `/Users/aswin/clawd/projects/blab/release/chat-feedback-20261013/`.

- 2026-10-13 — Authorized translation/correction/motion repair and approved Paper reply highlight integration. Found same-language corrections bypassed candidate-blind semantic consensus, an isolated O entered linguistic processing, late recovery checked only once, and accessibleNavigation was conflated with disableAnimations. Added protected-literal server/client paths and character preservation guard, independent correction consensus, bounded read-only late-cache recovery, corrected motion detection, and full-width unchanged-bubble reply highlight. 821 Flutter checks pass (15 environment-only skips), backend 130 and analysis clean. Production translator deployed; only the two reported derived results were invalidated/requeued for regeneration, originals unchanged. Android verification and signed version 13 delivery ongoing; no physical-phone acceptance claimed.

- 2026-10-13 — Live repair verification: O preparation succeeds as unchanged for both participant language lanes. The strengthened meaning gate rejected the historical O→Ohren correction; the same-language rejection path now preserves authored text and independently verifies its known-language rendering rather than failing or accepting speculation. Both reported sentence packages now resolve ready with O intact and English interface text preserving O. Refunded only proven failed worker attempts for these two messages (four old O attempts plus the recorded failed correction regeneration attempts); daily caps/character accounting unchanged. Android synthetic Practice O is readable without loading, outgoing slow text waves without standalone status, and quote jump/background highlight/hold/fade checked in both modes. Corrected the fade endpoint to a transparent version of the same band colour to avoid dark interpolation. Signed replacement and private delivery are being finalized.

- 2026-10-13 — Final version 13 delivered from source `65c6974` to both authorized App Tester accounts. Firebase release `1fkdahuub2c90` download-back matches the final installed signed APK (`9e89eebebe56c65cbd6f4fec43258c0cb46dc0f45543d39a4a6192a294b87b93`); original signing certificate and German preference retained. The earlier pre-fade candidate remains undistributed, not an accepted artifact. Full Flutter gate: 821 passed, 15 environment-only skipped; final highlight/motion focused checks: 27; backend: 130; analysis/whitespace clean. Backend exact reported O and O-in-sentence cases are ready for both viewers, with no invented ears. Android screenshot of unchanged-bubble full-width highlight delivered in topic 8856. Physical phone animation/recovery/notification acceptance remains pending. Evidence: `/Users/aswin/clawd/projects/blab/release/translation-literals-highlight-20261013/`.


- 2026-10-13 — Material 3 migration authorized and in progress on dedicated `feat/material3-migration` worktree, baseline `acecd59`. Shared controls, native navigation/Back route foundations, account/auth/selection surfaces and chat presentation extraction implemented. Baseline Flutter: 821 passed / 15 environment-only skips; latest intermediate full regression: 817 passed / 15 skips after removal of four tests solely for an unreachable obsolete subtitle renderer. Additional native semantics, compact/large-text header and route-Back checks pass; final regression/device review still pending. Isolated local backend integration passes 12 checks, with three live-provider cases intentionally skipped; backend unit checks pass 136. Main and tester v13 unchanged. No owner acceptance, merge or distribution claimed.

- 2026-10-13 — Material 3 candidate review: 832 Flutter tests passed / 15 environment-dependent skips, analysis/format/whitespace clean, current synthetic Android release compile passed. Separate old/new Android captures inspected; original Normal/Practice capsule restored as one custom variant with matching standard-viewport pixel crops, shared native bottom navigation border/shadow applied to both tabs, inherited account typography corrected. Local Android incoming photo share, quote send/jump and used-invite recovery verified; predictive Back completion/cancellation recording retained. Main/tester unchanged. Owner screenshot/journey acceptance and pinned-CI result remain pending; no acceptance checkbox closed.

- 2026-10-13 — Final shared language-chip alignment corrected against old/new Android screenshots; original centered 32-high label now has a native-component geometry regression. Latest full suite: 833 passed / 15 environment-dependent skips; analysis/format clean. Candidate still awaits owner visual/journey acceptance, exact-head CI and integrated-main tester release. Main remains untouched.

- 2026-10-13 — Owner approved the reviewed Material 3 visuals/journeys and merge. Source e626fda integrated into main; local/remote main synced and clean. Integrated-main CI passed all jobs. Signed tester v14 distributed to the existing two testers as Firebase release 77gcillcfljpo; downloaded artifact hash equals the tested APK. Original signing identity retained and reconstructed signed-emulator v13 German preference survives replacement/cold launch. This does not establish physical-phone or authenticated history retention acceptance. Detailed delivery evidence is in docs/qa/2026-10-13-material3-migration/STATUS.md; no unrelated phone-only product acceptance checkbox was closed.

- 2026-10-13 — Post-v14 owner feedback is being addressed on `fix/chat-mode-loading-navigation`, based on `8ae9049`. Scope: native Android transitions, last-tap-wins locally cached modes, capsule-bounded touch feedback, readable incoming originals with shared shimmer (no rectangular message loader), actual unread-message entry visibility, and standard Material add-button size/elevation. First rapid-toggle and FAB regressions pass; remaining regressions, Android comparisons and owner approval are pending. Main and tester v14 unchanged.

- 2026-10-14 — Post-v14 candidate verification finished: 838 Flutter tests passed / 15 environment-only skips; analysis/format/shell/whitespace clean; synthetic Android release compile passed. All 12 unique local readiness/integration checks passed after isolating review-worker quota interference and retrying two gateway 502s; 3 live-provider cases remain intentionally skipped. Actual Android recordings cover readable incoming shimmer, seven rapid mode taps without reversal, cached views and native Back completion/cancellation. Original capsule crop matches v14 exactly (0/52,055 pixels changed); the add action intentionally uses native Material geometry/elevation. Owned test infrastructure/config restored. Owner screenshot/journey approval, merge, integrated-head CI and tester release are still pending; main/tester v14 unchanged. Evidence: docs/qa/2026-10-13-chat-interaction-review/STATUS.md.

- 2026-10-14 — Owner requested circular add action. CircleBorder applied to the genuine Material FAB; 56-dp size and 6-dp resting elevation retained. Both focused Chats regressions pass. Android production-widget fixture capture inspected; circle, standard size and shadow verified. Main/tester unchanged. Translation/notification latency audit delivered; architecture implementation subsequently authorized below.

### Stream and local-first delivery migration — 14 October 2026 ← in progress

- [x] Create owner-authorized Stream account and isolated review app; no paid subscription.
- [ ] Authenticated Stream token endpoint, server-managed channel membership and feature-isolated message transport preserving Blab UI.
- [ ] Idempotent signed webhook ingestion, source-versioned translation jobs and batched private results; edits/deletes reconcile across providers.
- [ ] Two-message context plus explicit reply context; stable prompt prefix and measured cache/latency; preserve meaning/literal/form protections.
- [ ] Verified text readiness separate from optional word-help preparation; existing cached variants remain readable.
- [ ] Local-first notification opening and best-effort background preparation without duplicate notifications or AI-blocked delivery.
- [ ] History/reaction/read/privacy/media migration proof and rollback; no live cutover before evidence.
- [ ] Full regressions and Android offline/notification/account-switch/edit/delete/reply journeys, owner review screenshots/recordings.
- [ ] Owner approval, integrated-main verification and signed tester release.

Owner authorization: Telegram topic 7420, 14 October 2026, message 12487. Existing candidate changes preserved; main/tester v14 unchanged. Stream account and Blab Review development app (EU West) created; authenticated API access and 8 isolated vendor checks verified. Authenticated token/channel endpoints, custom-UI read transport, signed durable event inbox, canonical learning-source reconciliation and two-message/reply context are implemented in the candidate, not activated for existing chats. Database checks: 243 assertions pass across 22 files. Backend contracts: 134 checks pass. Flutter read/paging/notification checks: 17 pass; analysis clean. The first full Flutter run passed 849 checks with one deployment-manifest mismatch; that manifest has been corrected and its focused regression passes. Hosted endpoint deployment, complete mutation/media/privacy/history migration, optional metadata separation, live timing/quality benchmarks, Android acceptance and owner review remain pending. No migration acceptance is claimed.

- 2026-10-14 — Stream continuation: actual authenticated local-to-vendor bridge passes 12 checks; vendor edit/delete/undo passes 4; private command reservation brings database proof to 251 assertions. Candidate text transport is wired behind an explicit review-only flag, with one real browser conversation state inspected. SDK account/disposal/token-retry checks pass 3. Fresh synthetic AI samples remain slow (15.1s serial-anchor, 12.2s different parallel-anchor case); these are not population latency claims. Separate metadata readiness, full media/privacy/history/push migration and Android journeys remain in progress. Main/tester unchanged.

- 2026-10-14 — Continued preserved Stream candidate: actual native gallery→preview→send reaches Alice browser with translated caption; original CDN download is byte-exact (9/9 live media checks). New authenticated read/reaction/typing and durable-command recovery probes pass 12/12 after adapting vendor ASCII reaction identifiers. Clean isolated database assertions pass 288/26 files; backend checks 144; focused privacy/startup/routing checks 22; analysis clean. Bob native heart reaction is visible in Alice browser. Rebuilt Android preserves login/history. Native typing/privacy-OFF/offline proof, full migration/push/hosted rollout and owner acceptance remain pending. Main/tester unchanged.

- 2026-10-14 — Owner requested production setup, superseding staging-only deployment. Healthy production inventoried (18 chats /297 messages /72 baseline migrations); existing hosted sources/schema definitions retained privately. All 12 candidate migrations applied atomically; existing chats remain unmigrated. Hosted endpoint/vendor/push wiring continues. Clean disposable rebuild passes 298 database assertions. Real browser typing verified on Android; both privacy switches OFF and unread original visibility observed. Cold offline startup failure reproduced, profile/rollout cache fixed and actual cached Practice photos/text inspected; reaction cache added with 20 focused checks passing. Main/tester v14 unchanged; complete offline signals, migration/rollback, push and owner review remain pending.

- 2026-10-14 — Separate production-mode Stream app created in EU West; all 7 new hosted endpoints and server secrets installed, worker authenticated, client mutation grants sealed (8 configuration checks). Existing production 18 chats/297 messages unchanged; zero chat activations. Full Flutter suite now 875 pass/15 skips, analysis clean. Actual Android airplane-mode cold reopen retains both modes, photos, heart and word help; inspected screenshots23–25, modes delivered in message12496. Webhook dispatch, full history/rollback/privacy/push and owner acceptance remain open.

- 2026-10-14 — Real production vendor webhook caught gzip415 incompatibility; corrected bounded uncompressed-signature handling and verified actual automatic message.updated delivery success. Six event subscriptions saved, hosted authentication gates7/7, backend suite164/164. Existing production chats unmigrated. Local cached requested-target checks5/5 and vendor automatic-receipt-disable2/2 pass. Offline word-help popup inspected; push/history rollout remain in progress.

- 2026-10-14 — Authorized supplied Google identity verified in Firebase production console (no shared-password paste required). Dedicated FCM-only service identity/key created once and stored privately; two named Stream Firebase providers configured and listed, 3/3 checks pass. This is credential setup only: templates, authenticated per-device/account lifecycle and real Android notification receipt remain in progress. Existing production chat transport and App Tester remain unchanged.

- 2026-10-14 — Private per-device lease migration13 and authenticated device endpoint installed on production after clean310-assertion proof; 8 new hosted endpoints total. Per-device message/preview templates configured8/8; unrelated notification events disabled. Focused app/device/config21 checks and backend166 pass. Owned Android FCM receiver proof starting with synthetic review identities and explicit default-off local push-review flag; no real recipients or production chats activated. Main/tester unchanged.

- 2026-10-14 — Actual Stream→FCM→background Android notification delivered for synthetic browser message 🔔; native shade screenshot26 inspected. Full app880 tests pass/15 skips, backend166, database310, analysis/whitespace clean. Cached tap, preview privacy, terminated-process and identity-cleanup notification journeys remain in progress, along with full history/rollback and remaining migration coverage. Main/tester unchanged.

- 2026-10-14 — Actual Android data-only push exposed Stream reserved `message.new` overriding the template type. Added strict consistent canonical channel/message/receiver normalization; real subsequent background callback accepted and local sunflower notification observed. Background cache persisted the message but an already-open foreground timeline stayed stale offline; corrected cache reload plus account-bound arrival merge without network refresh or timeline reset. Focused routing/recovery checks18 pass; Android green proof remains in progress. No migration/cutover/merge/tester completion claimed.

- 2026-10-14 — Android cold-process push now shows local notification; after disabling Wi-Fi/data, tapping opens actual new 🍀 above composer (screenshots28–29 inspected,29 delivered message12502;12s motion retained). Process was terminated without force-stop before send, preventing foreground socket from supplying the arrival. Current2s preparation reports fallback; cache completes before the tested tap, not a guarantee at notification appearance. Per-phone preview OFF switched in real native settings and subsequent 🔒 receipt displays only Blab /localized generic text, hiding sender/content (30 inspected). Logout OS-notification cancellation added; account-switch cleanup verification pending.

- 2026-10-14 — Faster background projection path verified on actual closed-process Android: 🌊 received16:44:28.555, authenticated handler16:44:29.809, cache-complete OS notification16:44:30.889 (not fallback). The exact notified ID must exist in authorized projection; lag falls back to connection-less canonical Stream query. Offline tap shows exact 🌊 above composer (31 inspected). Preview ON restored through native settings and actual 🌈 receipt shows sender/content; private30 proof retained. Latest full887 pass/15 skips predates fast projection addition; new projection/session/routing checks17 pass. Source history snapshot builder6 checks pass, but vendor import/readback/rollback still pending; no production history imported or chat activated.

- 2026-10-14 — Real isolated Stream history import completed in insert-only mode:2 owned users,1 channel,2 members,2 historical messages and1 reaction. Canonical readback9/9 verifies identities/authors/timestamps, reply linkage to scrubbed deleted tombstone, historical edit marker and Unicode reaction; no private learning/profile fields exported. Stream replaces deleted text with its own25-character placeholder, not original; client uses deleted-state quote copy. Pure exporter6 checks pass including media gating, privacy-hidden receipts and timezone ordering. Actual media/history UI, activation/drift guard/rollback remain pending. Production18/297 untouched.

- 2026-10-14 — Actual Bob native logout confirmed: prior 🌵 notification present, native Profile→Log out confirmation returns to signup/auth (32 inspected), clears OS Blab notifications (33 inspected), vendor devices0 and Supabase push-device rows0 for Bob. Logout cancellation and lease-based unregister path exercised rather than inferred. Account-switch/login and deletion/media cleanup remain pending.

- 2026-10-14 — Bob→Alice login switch observed on native Android: partner changes to Bob Local, own German/English composer and authored bubbles appear (34–35 inspected for behavior; green diagnostic border means not final visual acceptance). Bob cached history remains account-scoped by existing logout contract, not claimed wiped; deletion alone owns all-local-data wipe. Production read-only consistent snapshot captured privately:18 chats/297 messages/1 photo/10 reactions.17 complete pairs are export-ready;1 unclaimed invite has1 member and0 messages, intentionally held Supabase-owned until acceptance. Pure history exporter7 checks pass. Durable vendor account-erasure capture/retry and immediate session deactivation now implemented locally,6 contracts pass; migration14/database and actual purge verification in progress, not deployed.

- 2026-10-14 — Isolated authenticated account deletion passes9 live checks: auth/profile removal, pre-purge stale Stream token denied404/code16 with deactivated actor, asynchronous vendor task completed, actor hard-deleted, paired channel/messages removed, exact uploaded original404, partner account preserved and durable job done. The initial test incorrectly required403 instead of vendor hidden-resource404; corrected the assertion, not authorization. Backend suite172 pass after enabling source-fixture read permission (initial149/10 permission-only failures retained). All14 migrations rebuilt from scratch in owned clean backend;322 assertions/29files pass. Production still13 migrations and legacy delete-account version8; source14/worker/deletion changes are not deployed yet. Failed-upload orphans, full UI deletion/partner repaint, real-history media/activation/rollback and hosted translation rollout remain open.

- 2026-10-14 — Resumed migration: source drift/readback/pre-traffic rollback and imported edit-time protections verified; owner changed photo architecture to Supabase private Storage. Native photo rendering and native account deletion observed;13 private access/byte checks and8 old/new physical purge checks pass, preserving the partner. Latest891 Flutter pass/15 skips,179 backend,369 pristine database assertions/33files; analysis/format/shell/whitespace and synthetic release compile pass. Hosted migrations14–19/functions installed without activating any production chat. Source evidence and actual review images: docs/qa/2026-10-14-stream-delivery/STATUS.md. Consolidated owner review, approved integration, integrated Android verification/tester release and actual production history cutover remain pending.


### Seamless translation and chat entry — 14 October 2026 ← in progress

Owner reported v15 slow/missing translation, muted Normal text, type/reveal animation and delayed chat opening. Current-main dedicated worktree `fix/seamless-translation-20261014`. Read-only hosted inspection found no Stream-active chats, no readable variants, missing server BLAB_TEXT_FIRST_DELIVERY setting, and five failed preparation jobs among the latest120. Four globally leased jobs were run serially by each worker. Scope: both transport paths, all11 supported languages, two-way/burst/reopen/mode-switch timing, immediate full-contrast Normal text, Practice-only shimmer and direct final swap, instantaneous chat entry. Native screenshots/recordings and owner review remain required; no new release approved by this bug report alone.


- 2026-10-14 — Seamless candidate: immediate Normal text, atomic Practice replacement, no delayed chat fade, bounded pending wait, server-only preparation (removed chat-list request fan-out), concurrent leased workers, readable-first defaults, French elision guard and adaptive completion budgets implemented. Actual Alice-browser/Bob-Android conversation observed; final all-language/speed acceptance blocked by test OpenRouter in-flight-budget errors with ~$0.06 remaining. No production change, model promotion, merge or release. See docs/qa/2026-10-14-seamless-translation/README.md; tracker remains unchecked.

- Final candidate check:894 Flutter pass/15 skips,183 backend pass, analysis clean; in-place debug Android verification and actual screenshots/motion retained. Final language matrix/speed proof remains blocked by test-provider funding. No new production deployment or Firebase release.

- 2026-10-14 20:49 — Owner topped up and deferred cost audit. Funded 22-send/44-viewer sweeps now complete; refined Tamil whole-word metadata and fragment/context semantics after real failures. Candidate defaults use Gemini3.1 Flash Lite generation with separate Gemini2.5 Flash candidate-blind anchor/semantic/form review, retaining consensus and privacy gates. Final form/context and Android evidence validation underway; no hosted changes, merge or release. Funding no longer blocks work.

- 2026-10-14 21:05 — Exact-source funded acceptance complete:22 sends/44 readable viewer results/44 word-help packages, median2.874s/max6.256s; actual two-client context follow-ups2.918–6.756s.185 backend pass; unchanged Dart894 pass/15 skip. Tamil, fragment/form-review and malformed-optional-form regressions fixed. Actual Android/browser media retained in docs/qa/2026-10-14-seamless-translation. Funding block superseded; owner visual review, hosted rollout and integrated Firebase release still pending.

- Owner approval: Telegram topic7420 message12599, 2026-10-14 21:41 Berlin: “Yes release to firebase”, replying to the actual reviewed packet. Authorized integration and Firebase distribution; physical-phone manual acceptance remains unverified.

- Release completed 2026-10-14: approved source3361abb synchronized to main; production translate-message/prepare-message-jobs deployed and seven runtime source files read back identical. Backend environment verification and unauthenticated401 gates passed. Signed v16 APK SHA256 e795d7fdd1db3fbf82e148754eff8e7f6e6d7d465baced45e4a0dd301d17e0b5 replaces signed v15 on emulator5560, retains German, cold-launches successfully. Main CI38625954861 all three jobs passed. Firebase release3lm50l43b9k0o received exact download-back checksum and distributed to the existing two testers (both Accepted). Physical phone/authenticated-history retention remains unverified. Owner-facing checkbox remains unchecked pending actual phone acceptance. No chat-history cutover enabled.


### v16 translation reliability and word taps — 14 October 2026

- [x] Diagnose production symptoms and reproduce short-message classification failure locally; explain causes before edits.
- [x] Research production retry/deadline/fallback approaches and document evidence versus proposals in `docs/operations/translation-reliability-assessment-2026-10-14.md`.
- [x] Fix source classification, same-language Practice word taps, pending-versus-terminal presentation and precise failure reasons.
- [x] Implement and measure bounded fallback/recovery; isolate readable-message capacity from metadata; preserve quality/privacy constraints.
- [x] Pass scoped fault injection, six-message burst and actual Android journeys; deliver screenshots and motion for owner review. Production SLO and hosted/live FCM remain unverified.
- [x] Owner approval, integrated verification and signed Firebase release.

Implementation checkpoint: candidate8s budget, qualified hedge,8+2 phase slots,2s due-work recovery, lease fencing, pending UI and live word-help updates. 44/44 language results; six-send burst12/12 within6.906s after capacity correction. Android outage recovery and precise notification cancellation verified with local fault fixtures.898 Flutter/195 backend/381 DB pass. Evidence: docs/qa/2026-10-14-translation-recovery/README.md. Owner visual acceptance, hosted/live FCM and signed integrated release remain pending; current production is unchanged.

- 2026-10-14 22:49 — Owner approved actual recovery/notification packet (12669). Integration and Firebase v17 underway. After this release, investigate consecutive incorrect/mixed German and Practice showing primary-known instead of learning language in a fresh worktree; no unseen follow-up changes included in v17.

- 2026-10-14 23:04 — Approved recovery slice released as Firebase1.0.0(17) from4f8a521 after all main CI gates. Hosted migration/function readback and exact signed Android update/download-back passed; two existing testers assigned. Physical phone and live FCM remain unverified. Evidence: docs/qa/2026-10-14-translation-recovery/release-v17/receipt.json.

### Mixed learner German and Practice language integrity — 14 October 2026 ← in progress

- [x] Release approved recovery slice first as Firebase v17.
- [x] Locate exact reported production messages; reproduce fragment failure and wrong known-language lane on local backend.
- [x] Require language as well as meaning validation for both sentence lanes; handle learner grammar without lexical-overlap rejection.
- [x] Verify actual two-client Practice primary/long-press, context sequence and regression coverage; prepare screenshots.
- [x] Owner review, targeted stale-cache repair and subsequent release (v18; Telegram12720).

- 2026-10-14 — Investigation: old readable row stored English under target de. v17 fixes fresh Los geht’s but existing cached output remains. Local exact sequence still rejects Wenn ich du Message senden; correction-word-overlap heuristic and overly literal meaning anchor are separate failure points. Known-language audit previously only ran for translation mode, allowing German into English long-press for corrections. No production follow-up repair applied.

- Final follow-up candidate:900 Flutter/197 backend pass; analysis clean;44/44 readable and word-help results, median1.8725s/max5.679s. Android unchanged/corrected long-press and word popup verified; Web primary inspected. Review evidence: docs/qa/2026-10-14-practice-language-integrity/README.md. Unmerged/unreleased; targeted old-cache repair pending owner review.


### 15 October — unified Android navigation and translation follow-up ← in progress

- [x] Preference-aware meaning checker: remove lexical rejection, test correct/incorrect candidates and different viewer settings; replay the newly reported learner sentence.
- [x] One Practice shimmer while work is pending; no second Translating status; stop on real terminal failure and accept late results. Preserve reduced-motion accessibility.
- [x] Audit every page route and replace the rejected native-default proposal with owner-supplied shared 150ms / 48dp slide-fade; verify Chats/+ and all ten Profile destinations on Android. Visual acceptance remains separate below.
- [x] Reproduce and fix keyboard-open Back; verify stable list/+ and full Profile viewport on Android.
- [ ] Diagnose latest production failure from exact job/cache data; investigate ready-but-faded separately without assuming the screenshot proves a missed update.
- [x] Actual Android motion/keyboard recordings, preference regressions and owner review before integration/release (v18).

Navigation research: installed Flutter3.44.8 uses PredictiveBackPageTransitionsBuilder with FadeForwards fallback450ms. Theme already selects it; two chat routes use NoTransitionPage, while new-chat/settings use Material routes. Root/tabs remain non-push navigation. Source: https://docs.flutter.dev/release/breaking-changes/default-android-page-transition and installed SDK page_transitions_theme.dart.

- 2026-10-15 checkpoint: route audit complete; two chat overrides restored to platform-native Material transitions. Chats/Profile keyboard-resize regression fixed and native keyboard-open Back captured; all902 Flutter tests pass, analysis clean. Exact reported four-message sequence completes8/8 jobs on first attempt in candidate. Shimmer-only pending regression passes. Actual evidence: docs/qa/2026-10-15-navigation-keyboard. Asymmetric preference checker acceptance and owner motion review remain; no new release.

- 2026-10-15 shared-motion revision: owner rejected 450ms default and specified PageRouteBuilder 150ms/48dp cubic slide-fade. Central route factory and imperative helper cover all page pushes; tabs/dialogs/sheets remain distinct. Project AGENTS.md records mandatory reuse. 904 full Flutter tests + four focused route checks pass, analysis clean; all ten Profile destinations and three chat rows/+ captured on Android. Asymmetric live checker replay: 6/6 viewer jobs ready on attempt 1 with independent learning/primary-known/interface languages; focused backend 94 checks pass. Evidence: docs/qa/2026-10-15-shared-page-motion. Await revised motion approval; stale-production repair/deployment not performed. Ready-but-faded phone incident remains un-reproduced, not claimed fixed.

- 2026-10-15 07:59 — Ash explicitly approved merge and release (Telegram12720), covering shared motion and included checker/shimmer/keyboard fixes. Integrate approved packet, verify signed production update, deploy matching translation backend and distribute to existing Firebase testers.

- 2026-10-15 release: v18 distributed to existing two Firebase testers; console confirms invited2/accepted2. Source2e409b59c7bf1290c512f15f6e2cd078351a3630, local/remote main synchronized. Signed v17→v18 emulator update retained German; integrated local Android chat/+ and keyboard Back/Profile verified. Full Flutter906 pass/15 skipped, focused backend157 pass; all three CI gates passed. Translate-message v28 deployed with JWT verification enabled; seven downloaded runtime files match. Three scoped messages repaired: six viewer jobs ready on first attempt, original messages untouched. Receipt: docs/qa/2026-10-15-shared-page-motion/release-v18.json.
- New absent-incoming-bubble report is a separate follow-up, not claimed fixed in v18. Reproduced missed-event/list-preview divergence and event-enrichment failure; automatic canonical catch-up candidate under review in fix/open-chat-recovery-20261015. Exact phone-side event-loss trigger remains unconfirmed.

### 15 October — standalone OK/okay checker exception (candidate for next release)

- [x] Record requested narrow list: `ok`, `okay`, case-insensitive with ordinary punctuation. No broader loanword list (Telegram12768–12770).
- [x] Implement target-language-aware acceptance after independent audits; valid local-script results, wrong-language copies, source conflicts and full sentences covered.
- [ ] Verify real-client behavior and present review evidence before integration/deployment.

Candidate implemented, not merged/deployed. 162 backend tests pass; Android screenshot inspected. Live asymmetric German/Ukrainian replay: 8/8 viewer jobs ready on first attempt. Shared canonical rulebook feeds prompts and validators, generates docs/translation-rulebook.md, and CI catches stale docs. Next-release evidence in docs/qa/2026-10-15-standalone-okay. Missing-incoming-bubble candidate remains a separate review item.

- 2026-10-15: Requested standalone acknowledgement fix implemented for next release; centralized translation policy, generated reference and CI drift guard. No production changes.

- 2026-10-15 12:15: Owner clarified rulebook scope is core translation semantics, not only exceptions/configuration. Moved the existing complete generation rule block into the canonical rulebook and generated its readable reference; no translation-policy change intended. AGENTS explicitly requires capturing whole-message/noun/name/correction/secondary/transliteration rules.

- 2026-10-15: Ash explicitly requested merging the rulebook into main (after Telegram12849). Rulebook/acknowledgement branch passes 162 backend tests before integration; merge does not deploy backend or distribute a mobile release. LangSmith setup is separate follow-up.
### 15 October — missing incoming bubble investigation ← in progress

- Report: incoming bubble completely absent in Practice while Chats preview showed it. Production chat uses legacy Supabase transport (no Stream activation row); realtime messages/publication present; recent preparation jobs ready for both viewers. No phone event trace, so the specific triggering loss is unconfirmed.
- Preference mapping: message arrival is mode-independent. Preserve each viewer's Practice learning-language era, primary-known reveal, Normal policy and learning-aids-off; recover canonical messages only, never use list preview text as message or change preferences. Both reported memberships Practice/de revision1.
- Reproduced with focused red tests: lost timeline event while independent list announces latest ID; event enrichment throws after accepted message. Existing notifier never repairs either without another event/navigation.
- Candidate: bounded read-only reconciliation on missing preview ID or failed event, retaining older history and pending-send deduplication. No route or visual changes. Full908 Flutter pass/15 skipped; extended7 recovery checks pass; analysis clean. Android red: missed live message absent while prepared-preview visible; green: same fault recovers incoming automatically, earlier bubbles retained, no duplicate. Evidence inspected and sent Telegram12742/12743. Candidate awaits owner review; not integrated/released.
- Approved v18 source2e409b5 integrated and all CI passed; backend deployed/readback verified, six scoped viewer jobs repaired, exact signed APK uploaded/download-back verified. Released to both existing testers after investigation; this additional recovery candidate is not in v18.

### 15 October — visible stuck shimmer and request amplification

- [x] Inspect exact LangSmith calls and durable viewer jobs: 22 root calls, both readable rows saved ~6.34s, jobs ready first attempt.
- [x] Reproduce hung first-cache and missed scroll-release loading holds; both red before fix, focused 57 checks green, full Flutter 908 pass / 15 skipped and static analysis clean after candidate guards.
- [ ] Verify injected recovery on Android and present screenshots/recording before integration.
- [ ] Separately reduce redundant generation/audit amplification without weakening meaning/language acceptance; no production change yet.

Phone-specific triggering event remains unconfirmed. See docs/qa/2026-10-15-stuck-shimmer/README.md.

## 2026-10-15 — One-call translation + open-chat reliability (awaiting owner review)

Owner12895 authorized implementation of all3 defects. Candidate on fix/single-call-reliable-chat-20261015: one normal request for both viewers, compact rules/context, fenced atomic batch commit; reconnect/safety reconciliation, bounded cache reads and shimmer/scroll recovery.165 backend tests,913 Flutter tests/15 skips, clean analysis;9 live cases/18 viewer outputs. Two Android accounts exchange and resolve messages without navigation even with message/translation publications deliberately disabled locally. Screenshots/recordings inspected; evidence docs/qa/2026-10-15-single-call-reliable-chat. Request count2 for2 final messages. No hosted deployment, merge or release; owner manual gate remains unchecked. Original phones' exact event trigger still unproven.

## 2026-10-15 — Approved v19 merged and released

Telegram12904 approved the reviewed one-call + missing-message + shimmer candidate. Source d6cc536 merged/pushed; all integrated CI checks passed. Production migration20261015000001 and worker/functions deployed/readback verified. Exact signed1.0.0(19) downloaded back with matching hash and successfully distributed to both existing Firebase testers (2 invited/2 accepted). Integrated two-account fault-injection recovery passed; signed v18-to-v19 update retained German preference without uninstall.165 backend +913 Flutter passed/15 skipped. Evidence: docs/qa/2026-10-15-single-call-reliable-chat/release-v19.json. Earlier pending integration/release notes are superseded; owners' physical-device acceptance remains pending.
### German participant-form relevance — 15 October 2026 ← in progress

- [x] Confirm exact cached source of the reported note without altering production.
- [x] Reject German noun-declension-only alternatives; remove only invalid local note ownership, preserving legitimate German and other-language forms (actual local Android/browser proof).
- [x] Verify saved settings, neutral/correction results, restart, independent viewer preferences and valid persistent notes; Copy/Listen/reply consistency covered by regression suite, not fresh device audio.
- [x] Deliver inspected actual Android review images (Telegram12785–12786); browser partner proof retained with the QA record.
- [ ] Owner approval, integration, integrated Android verification and Firebase release.

Confirmed read-only hosted `Schreib deiner Mutter` metadata incorrectly treats
deiner/deinem as the recipient's feminine/masculine form. Two full-chat regressions
failed before the change and pass after it. Explicit preference mapping and proof
boundaries recorded in docs/qa/2026-10-15-german-form-note/README.md. No shared
backend lifecycle/schema changes or production mutation; no merge/release.

- 2026-10-15 — Final candidate:929 Flutter checks pass/15 environment skips,
  210 backend checks pass, analysis/type/format/shell/whitespace clean. Four live
  candidate form audits validate both negative German noun-case and positive
  German/Spanish participant forms. Real Android Change/restart and independent
  browser Ukrainian/German-interface state inspected; real two-way UI sends
  completed4/4 viewer jobs. Fixed the same Change flow's pending-save/Back race
  with an account-bound save owner and deterministic red-green proof. Evidence:
  docs/qa/2026-10-15-german-form-note. Owner approval/integration/release pending;
  no hosted rollout or physical-phone acceptance claimed.

- 2026-10-15 — Delivered the final feminine/masculine packet to the originating
  topic (12785–12786), with successful attachment receipts. Awaiting Ash's review;
  all owner-facing acceptance checkboxes remain unchecked. No commit/push/merge.
### Composer emoji/keyboard icons — 15 October 2026 ← in progress

- [x] Inspect existing icon assets and create matching emoji/keyboard SVGs in 16/20 px sizes; inspect the standalone rendered specimen.
- [x] Owner icon review: Nastia approved icons and requested implementation (Telegram12800, 15 October).
- [x] Implement and verify composer emoji/keyboard toggle, cursor-aware insertion and Back/draft behavior on Web and Android. Final full suite909 pass/15 skipped; analysis clean; exact installed debug artifact verified.
- [x] Actual Android walkthrough screenshots delivered in topic8856 (12802–12804); Web partner panel verified. Motion recording prepared. Evidence: docs/qa/2026-10-15-composer-emoji/.
- [ ] Owner review of implemented journey; merge/release remain pending.

Dedicated design/composer-emoji-keyboard-icons-20261015 worktree, current main
0a2e751. Composer feature implemented locally; awaiting journey review. No merge or release. Review source and SVG bundle: docs/design/2026-10-15-composer-icons/.

- 15 October height revision (Telegram12807/12809): owner requests equal IME/emoji height. Remove40% cap and duplicate safe-area/gap; reserve the measured input obstruction through keyboard handoff. Focused41 and full910 checks pass (15 existing skips); analysis clean. Android keyboard/panel/return toggle bounds exactly [34,1367,160,1493], verified on installed rebuilt APK. Revised screenshots and recording prepared; previous height review is superseded. No merge/release.

- Equal-height revision delivered in topic8856: screenshots12811/12812, recording12813. Await revised journey review; no merge/release.

- Handoff correction12818: owner spotted blank frames in12813. Keep the actual emoji artwork (not only its empty height) until Android IME covers it; ignore touches during handoff. Previous motion acceptance claim withdrawn; frame-by-frame recheck in progress. No merge/release.

-12818 handoff candidate: actual picker artwork retained until IME coverage, with touch isolation and no-IME fallback.37 focused checks pass, analysis clean, Android/Web compile. Both captured transitions inspected at source-frame granularity with no blank frame; video delivered12820. Full regression910 pass/15 existing opt-in skips; owner review/merge/release remain pending. Evidence: docs/qa/2026-10-15-composer-emoji/handoff-revision/.

- Owner approved emoji visuals/workflow12822; hold for the next release, no immediate distribution.

### Jump to latest messages —15 October2026 ← in progress

Request12824: floating down-arrow while browsing older messages, returns to latest on tap. Keep inside timeline above composer/reply/keyboard/picker; no automatic jump when receiving messages while reading history. Reuse existing up-arrow artwork rotated down (no down-named SVG in this icon set). Separate feature review pending; emoji approval remains intact.

- Return-to-latest candidate verified on Android5556 and Web partner.36 focused/911 full checks pass,15 existing skips; analysis and format clean. Actual screenshots12826/12827 and motion12828 delivered. Size/placement/workflow review pending; no merge or release. Emoji approval12822 remains held for next release. Evidence: docs/qa/2026-10-15-jump-to-latest/.

- Owner positioning revision: center the return-to-latest arrow horizontally above composer; preserve44px size and16px bottom gap. Updated preview in progress; previous right-aligned screenshots superseded for placement acceptance.

- Center revision verified on Android (centerX540/1080) and delivered screenshot12833. Focused test passes; release remains held. Placement approval pending.

- Release inventory correction12835: include standalone OK/okay translation/checker rule from fix/standalone-okay-20261015 (implemented/tested, not merged/deployed). Four main proposed updates: standalone acknowledgements, grammatical-form false-note fix, emoji composer including equal-height/no-flash polish, centered jump-to-latest. This inventory does not authorize merge or distribution.

## 2026-10-15 — Four reviewed updates approved for release

Nastia12910 explicitly authorized merge and Firebase release of all four reviewed changes. Current main3acb005 already includes the approved standalone acknowledgement/rulebook work in v19. Integrate German participant-form relevance and emoji/centered-jump controls on current main; preserve the newer single-call translation and recovery pipeline. Form relevance is shared by its active prompt and deterministic parser, without restoring obsolete multi-call auditing. Combined verification and signed Android update pending.

## 2026-10-15 — v19 shared-language persistence regression (in progress)

Production four messages exhausted four attempts with batch_commit_failed; LangSmith returned outputs. Rollback-only reproduction: one normalized viewer commits, matching pair raises stale_batch. Existing translation-cache trigger prematurely marks the other leased job ready; batch rolls back all writes. Candidate scopes trigger suppression to processing leases inside atomic completion, preserving normal legacy cache notifications, per-viewer language/source/revision checks and transaction fencing. Preferences unchanged: each viewer Learning Language for Practice and Primary Known Language for secondary/word help; matching language pairs must also succeed. No hosted fix deployed yet.

Correction verification: same-language SQL regression red before/green after; exact production payload+jobs succeeds with candidate functions in rollback-only transaction.165 backend checks pass. No product policy or UI change; targeted server-side restoration of the approved v19 flow. SQL regression now included in CI rather than relying on manual execution.

Hotfix deployed:3e80314 merged/pushed; production migration20261015000002 applied. Exactly8 failed viewer jobs across4 affected messages granted one controlled recovery attempt (attempt counter4→3, prior four failures retained in this incident record); no quota changes or authored-message rewrites. All8 jobs now ready with null errors;8 readable results persisted. LangSmith shows4 successful completions for these4 recovery messages at12:58:17–19 UTC, with no provider errors. Physical screen confirmation remains with owners.

## 2026-10-15 — Approved v20 delivered

Request12910 complete: approved emoji composer/equal-height/no-flash handoff, centered jump-to-latest and German form-note repair merged into synchronized main39a2eb2. Shared OK/okay rulebook already released in19 and retained; newer one-call/recovery/shared-language persistence unchanged.941 Flutter/15 existing skips,179 backend,8 live provider outputs and all3 integrated CI gates pass. Exact signed19→20 Android update retains German without uninstall; integrated chat controls checked on synthetic Android account, original-frame handoff reviewed. Production translate-message30/prepare-message-jobs9 deployed;11 sources readback-identical, verifier/auth checks pass. Firebase20 release7vps6hlf77too distributed to both existing testers, release-specific membership verified, download-back checksum matches. Physical-phone acceptance remains pending; owner-facing manual checkboxes stay unchecked. Receipt docs/qa/2026-10-15-reviewed-chat-release-v20/receipt.json. Earlier candidate pending-merge/release notes above are superseded.


## 2026-10-15 — Compact dynamic prompts and shared outputs — released v21

Ash12931 authorized implementation, build and delivery to the existing testers. Current-main dedicated worktree; no UI redesign. Resolve per-viewer Learning/Primary Known Language and tone in code, normalize and deduplicate context, generate each distinct sentence once and word help once per explanation-language pair. Fixed concise rulebook and response schema precede changing data; preserve actual-source detection, required forms, word metadata, cache history and failure-only retry. Focused185 backend checks pass; live asymmetric/shared-pair, Android and release gates in progress. Evidence: docs/qa/2026-10-15-compact-prompt.

- Compact-prompt candidate:188 backend and941 Flutter checks pass; actual two-account Dutch/Spanish Practice and English/Ukrainian Normal screenshots delivered12940–12943. Atomic identical-language persistence and cached-mode switching pass. Live evaluation caught and fixed authored-gender, word-language, same-language spacing and already-returned base-token metadata handling; failures retained in QA evidence. Owner12931 explicitly authorized build/launch; integration and signed21 delivery underway. No physical-phone acceptance claimed.

- Release complete: source bedd4f8 merged/pushed; all3 integrated CI checks passed. Signed20→21 in-place update retains German; installed and Firebase download-back hashes match. Production translator31/worker10,12 readback sources identical, verifier/auth checks passed. Firebase21 release4354ve9mkupn8 distributed and exact-release membership verified for both existing testers (2 invited/2 accepted/0 downloaded at check). Receipt docs/qa/2026-10-15-compact-prompt/receipt.json. No physical-phone acceptance claimed; no provider cache hits observed.

## 2026-10-15 — Explicit test-build and invite boundary ← in progress

Owner topic7420 message12963 requests visibly labelled test builds and invites, with test-only acceptance distinct from the public app. Dedicated feat/test-invite-boundary-20261015 worktree from remote main852987a. Read current create_invite/claim_invite, client link/continuation/share handling, Android package/link registration and environment validation: existing Firebase-delivered production build has no tester membership boundary; all builds share loveblab.com/i and blab scheme. No production changes made.

Product choice pending: separate Blab Test app/accounts/chats (recommended independent server boundary) versus shared accounts with server-owned test membership and isolated chat/invite channel. Asked owner via current conversation; no automatic migration/deletion of existing accounts or histories authorized. Independent inspection is complete; implementation depends on this identity/history choice. Test labels, localized share/landing copy, wrong-app rejection before claim, cold/warm/auth continuation and non-consumption of rejected tokens must be verified on actual Android. Kill-switch work must not pretend Firebase removal revokes installed apps. No payments implementation or automatic tester-to-paid conversion in scope.

- Owner confirmed separate app/accounts and mandatory `-test` links. Implemented candidate Blab Test namespace, labels/share copy, wrong-app route protection, operator-only testing membership/expiry/kill policy.46 focused Flutter checks and analysis pass; rollback-only SQL verifies public default, test prefix, blocked cross-channel claim, unapproved rejection, authorized pair join, kill read/send/invite and member expiry. Dedicated local backend Blab_Test_Boundary_20261015 at54721; no shared runtime reset or hosted changes. Native/screenshots and review pending.

- Visual review revision: owner rejected additional test UI. Removed persistent test banner and all normal-flow test wording; same app name/icon and invite screen/share copy as public, only `/i-test/test-…` link differs. Separate app identity and server access boundary retained. Prior949 Flutter/188 backend tests, clean DB boundary SQL and analysis passed; post-revision native invite evidence and focused verification underway. Screenshots12971–12974 superseded; no merge/release.

- Revised production-identical invite screen verified on Android5556 and screenshot06 captured;31 post-revision checks pass and analysis clean. Normal invite UI diff is URL construction only; active access gate adds no chrome/padding. Final clean backend reset/boundary SQL passed;188 backend and949 pre-visual-revision Flutter checks passed. Awaiting revised screenshot approval before hosted provisioning/integration/release; no public changes.

- Owner approved revised screenshot12976 in message12978 (15 October17:05 Berlin). Integration/release authorized by standing delivery workflow. Preparing separate hosted testing target; existing Blab Staging project discovered paused. No production access/data changes authorized or made.

- Approved source f600e512456d4bcbdd1d4380e98b0f0d958f6a16 fast-forwarded to main and pushed;949 integrated Flutter checks pass (15 existing skips). CI38757623962 running. Reused existing Firebase blab-staging, registered separate Android app1:1084218779858:android:82904f8d21106e4911250b (package blab.nastia.ez.test); downloaded/filtered ignored configuration and added approved signing SHA256. Existing Supabase Blab Staging tpfksdljkfnenjfdbane is INACTIVE. Restoration is blocked on macOS Keychain access prompt for saved Supabase CLI credential; owner notified12982. Browser Supabase session signed out; legacy file token403, CLI keychain credential works for listing. Pending credential-read process session8184. No migration, restore, signed hosted build, domain deployment or tester distribution performed. Public backend/app unaffected.

- Owner12986 requests exact test app name `Blab-test`. Updated Android launcher label and app task title conditionally; public stays Blab, icon and in-app UI unchanged. Native label verification pending; existing hosted release blocker unchanged.
- Rename verified in compiled APK application-label and Android5556 App info: exactly Blab-test, original icon retained. Screenshot07 inspected. Local replacement install succeeded without uninstall. Candidate rename not yet released; no hosted changes or new keychain request.

- Hosted staging recovery: owner12996 authorized browser restoration and requested stale settings fixed. Browser restored tpfksdljkfnenjfdbane to ACTIVE_HEALTHY; cancelled obsolete Keychain extraction. Restored ledger had30 July migrations; applied remaining68 transactionally through authenticated Management SQL after preserving existing staging data snapshot.98/98 now applied, all4 existing messages preserved. All12 functions deployed with configured JWT policies. Test policy is closed (channel=test/testing_enabled=false) pending verified tester enrollment. Configured staging-only worker Vault endpoints/key and explicit current legacy auth overrides; auth reset/email-change redirects added, confirmation disabled per PRD. Google client/Firebase alignment, provider checks, domain deployment, signed release and distribution remain pending. Public untouched.

- Signed staging22 built from integratedbf52c17 (CI green) and installed on fresh task-owned read-only5560. Live synthetic test invite/two-viewer translation passed (2 ready,1 attempt each), but signed native acceptance exposed staging REST503/DB544 timeouts. Staging-only restart initiated; release held. Landing2f11154 pushed to correct site repo; Vercel blocked and owner browser requires2FA/passkey, requested completion. No distribution; neither approved tester has a matching staging account yet.

- Post-restart staging RPC200 (0.73s), SQL healthy,98 migrations retained. Exact signed22 email login/chat, master kill/read rejection and automatic open-chat recovery pass on5560; second synthetic message2 ready jobs at1 attempt each. FCM sent/ok plus visible Android notification verified. Remaining blocker: owner Vercel2FA/passkey, then live website/OS invite proof and Firebase delivery; no upload/distribution.

- Release complete 2026-10-15: Nastia13039 authorized owner-account commit/deploy. Owner browser commit50c0203 and mergef8f4556 preserve original landing implementation authorship; Vercel deployed test routes and Android association. Signed22 Android loveblab.com domain verified, external test link opens correct package, cold valid invite returns existing QA chat; fresh access RPC active in0.44s. Firebase staging release0hecq0ineogf0 distributed to both existing testers; reopened exact release confirms2 Invited/0 Accepted/0 Downloaded. Downloaded Firebase APK SHA256 matches signed candidate31a05536da8afa75f38d84817bbf610d54a163ce004db37fb37cde5d1e38e4cd. No Vercel transfer, extra member seat or billing change. Public backend/app untouched. Real testers must install alongside Blab, sign up separately with email, and request organiser approval; native Google login and physical-phone installation remain unverified.

- 2026-10-15 — Ash13083 requests iOS build, testing and TestFlight, superseding the earlier iOS deferral. Started isolated target preparation; current machine has command-line tools only, no Xcode or iOS simulator. Apple account ownership requested. Android release unchanged.

- 2026-10-15 — iOS setup continuation: installed and initialized Xcode 26.3; verified active Apple membership and App Store Connect access. First SwiftPM resolution stalled in KeychainAuthorizationProvider while fetching public binary artifacts (sample retained at /tmp/blab-xcode-dependency-sample.txt). Stopped only the stalled resolver and successfully resolved existing packages using xcodebuild -packageAuthorizationProvider netrc; no global credentials/settings changed. Raised generated iOS target from 13 to 15 and aligned tech spec because current Firebase plugins require iOS 15. Simulator runtime download and first production-configured simulator build remain in progress; no app test, acceptance, merge or TestFlight submission claimed.

- iOS first-launch proof: runtime iOS 26.3 installed; production-configured debug simulator build succeeded and launched on dedicated Blab iOS QA device. Captured and inspected docs/qa/2026-10-15-ios-first-build/01-first-launch.png and 02-startup.png; screenshot 02 delivered as startup proof only. This build shows legacy signup because the approved onboarding-refresh build flag was not supplied; it is not final visual or authentication acceptance. Apple App ID blab.nastia.ez registered with Associated Domains, Push Notifications and Sign in with Apple; generated Xcode bundle ID still needs alignment, signing and provider configuration. No TestFlight upload.

- Owner-authorized Mac recovery: removed unused Docker images (602.7 MB), gracefully stopped Docker workloads/Desktop without deleting containers or volumes, closed Android QA emulators, removed the redundant installed-Xcode archive, and restarted only the dedicated iPhone simulator. Simulator boot completed in 14 seconds and Blab launched. Final check: normal macOS memory pressure, 18 GiB free disk; swap remains allocated (~14 GiB), not claimed cleared. Docker remains stopped to preserve iOS build headroom. Earlier scheduled continuation is disabled to prevent overlapping work. iOS auth, notifications, invite handling, signing, approved-flow screenshots and TestFlight submission remain unfinished.

- Owner13132 confirmed the recovered illustrated onboarding for Android/iOS and test/production, and authorized completing iOS/TestFlight. Retired the client rollout fetch/cache dependency; all77 onboarding checks pass. Refreshed Welcome captured on iPhone simulator and delivered13136. Production Apple App ID and Firebase iOS app registered; native Apple authentication implementation and channel-safe iOS preparation underway. No merge/release or TestFlight submission yet.

- iOS continuation: owner selected App Store title `Blab: Chat & Learn Languages`; production record6823314008 and test record6823316052 created. Both App Store distribution profiles active and installed; dedicated App Manager API signing credential kept only in protected secrets directory. Native production/staging onboarding journeys pass; iOS-only vocabulary fit correction verified in staging screenshot, existing Android golden unchanged, all77 onboarding checks and analysis clean. iOS icons/splash generated; native/Dart environment guard accepts staging and rejects mismatched production identity. Full suite underway. Native provider configuration, push, Android verification, merge and TestFlight remain unfinished.

- 2026-10-15 continuation: four native onboarding variants pass (iOS production/staging and Android production/staging), with real screenshots retained under docs/qa/2026-10-15-ios-first-build. Production iOS archive and manual App Store IPA export succeeded after owner-supplied credential authorized only the dedicated Blab private signing key. No password retained. Apple validation running; staging archive preparation underway. Full Flutter suite 947 passed/15 skipped; isolated Android release contract tests 12 passed after repairing a fixture that wrote into real environment configuration. Staging environment restored and validated. Google iOS audiences and native Apple provider enabled on both Supabase projects; APNs Sandbox+Production key installed in both Firebase production slots. These settings are not end-to-end authentication/push proof. Native account login, iOS push database migration/device proof, universal links, integrated releases and TestFlight upload remain incomplete. iPhone auth screenshot and walkthrough delivered as Telegram13154/13155.

- Signed iOS production and staging build23 archives and IPA exports succeeded; both Apple validations passed and both uploads returned success (production delivery9565e260-628d-47ed-8dcf-edde7a326dd6, staging deliveryf4416a5a-5afc-423e-89a1-72c2aca730a4). Processing not yet visible in build API; no tester distribution. IPA SHA256 production78b5413dbcc580d44b25f8c011109daa89ebefb9686f702b476a1f1af2876dc8; staging368d8c100be1d47db06868528b5d9eefd31107c2f4d4d3fb852dda4e69eba082. iOS push-token migration applied transactionally to both backends after inspecting existing functions; staging authenticated iOS/Android registration204, invalid platform rejected, QA token unregistered. Migration history recorded in production; staging recording underway. Existing-user native email-login test underway; social login and physical-device notification delivery remain unverified.

- Apple processing completed: both build23 records are VALID (IDs match the delivery UUIDs above); neither assigned to tester groups. Native staging email credential exchange passed, but screenshot was still in tester-access loading state, so extended the test to require the Chats destination rather than claiming full sign-in completion. New migration timestamp20261015215400 avoids a staging-only test_app_boundary history collision at20261015000003; original staging entry preserved and only our temporary production history entry corrected. Actual SQL migration remains identical. Owner review of the added iOS Apple sign-in control requested; no merge or Android release while review remains pending.

- Final native email-login check passes through the real staging tester gate to Chats; prior failure was test setup racing sign-out/router stabilization, fixed by settling sign-out before navigating to login. Latest05-email-authenticated screenshot supersedes loading-only capture. Both backend migration histories verified at20261015215400; staging test_app_boundary entry preserved. Google/Apple account login, physical push delivery and universal links remain unverified. Both build23 candidates VALID in App Store Connect, no tester assignment; source still unmerged pending added Apple-control review.

- Owner approved the native iOS sign-up layout including Apple in Telegram13161 (2026-10-15 22:00 Berlin). Visual review gate cleared; integrate current reviewed source and deliver signed Android production/test updates. Social account/device push verification remains separate, not waived by layout approval.

- 2026-10-15 — Cross-platform invitation instructions deployed in landing main825c046; Android direct APK retained and iPhone TestFlight instructions added, with channel-specific AASA routes. External TestFlight group registered for owner-provided addresses; Apple review pending. Added server-side verified-email test preapproval in dedicated worktree; 13 isolated PostgreSQL/PGlite access checks pass including self-enrollment denial, member revocation precedence, expiry, kill switch, and unchanged public access. Native invite join and external install remain unverified; no launch tracker acceptance claimed.


## 2026-10-16 — Recoverable auth-refresh outage — released Android25

Owner message13259 authorizes investigation/fix of Sentry FLUTTER-6. Fresh
current-main worktree at5941bd4. Sentry confirms one production19 background
event/user; underlying transport message remains privacy-redacted. Red-green
checks reproduce incorrect fatal reporting and session-provider errors. Candidate
retains session on typed retryable failures, preserves unexpected errors and
actual sign-out, and excludes retryable failures from text-based revocation.
Final951 Flutter checks pass (15 existing skips); focused auth14/backend188
checks and final analysis pass. Native deterministic failed HTTP refresh and
successful reconnect pass on dedicated Android5562; actual screenshots01–03
inspected and delivered13272. Automatic-refresh timing/live backend and physical
device acceptance are not claimed. No
UI/copy/language-policy change; hosted services and existing worktrees untouched.
Owner screenshot/journey acceptance, integration and release remain pending;
launch tracker journey-auth-refresh-recovery stays unchecked. Evidence:
docs/qa/2026-10-16-auth-refresh-recovery.

- Owner approved screenshots/recovery in13274 and authorized main integration and release. Preparing signed production/test Android25 from integrated main; no physical-device manual acceptance claimed.

- Released Android25: approved source a48919d on synchronized main; all3 integrated CI gates38857777568 pass. Integrated native outage/retained-login/renewal passes. Signed production/test24→25 updates preserve German; Firebase exact releases61j2ochfmi6no /77jond3c0ri70 distributed and reopened with2/8 intended testers. Both download-back hashes match verified signed artifacts. No hosted/backend/website/iOS change; physical-phone/manual launch acceptance remains pending. Receipt docs/qa/2026-10-16-auth-refresh-recovery/release/receipt.json.

## 2026-10-16 — Google sign-in handoff — in progress

Owner13339 requests test and production investigation; corrected address13341.
Test backend confirms authenticated account and approved distribution access, but
onboarding remains intro/version0. Deterministic regression reproduces access
gate disposing its child on native account-picker resume; Google continuation
then loses its mounted route. Candidate retains hidden route state while keeping
access controls and focus blocked. Seven gate checks pass including original
revocation/offline/public-backend-denial cases. Production omits this gate; the
same root cause is not yet established there. Native proof/review/release pending.
Approved retry-client release13332 remains outstanding in its separate worktree.

- Candidate Google handoff:953 Flutter checks pass,15 existing skips; analyzer clean. Test-channel8 focused checks and public-channel handoff1 pass. Native iPhone simulator injected-return journey passes; screenshot packet being captured. Real Google-account/physical-device acceptance and release remain pending.

- Final iPhone staging/test and production/public injected Google-return journeys pass; both actual screenshots inspected, test screenshot delivered13353. Awaiting owner review of the corrected handoff before integration/release; no test or production app update published yet.

- Owner13356 holds the Google handoff/retry release pending Balaji translation
  investigation. Both failures reached batch save. Strict SQL checks remained
  after the two-rule edge rollout; fresh English typo reproduction rejects an
  optional explanation. Candidate storage migration and safe failure diagnostics
  prepared, not deployed. German original rejected field unknown (payload not
  retained). Rollback-only SQL evidence and12 focused worker checks do not replace
  full isolated DB/UI verification. See docs/qa/2026-10-16-balaji-translation/.

- Owner13365 authorized the durable backend fix. Combined candidate preserves
  shared generation but accepts/saves viewer results independently, retains safe
  error codes and removes strict SQL content checks.198 backend tests pass.
  No mobile binary needed for these server changes. Local Docker remains
  unresponsive; integrated DB verification/deployment are outstanding. Google
  handoff and explicit Retry app releases remain pending separately.
- 2026-10-16: Nonempty-only translation acceptance in progress in isolated worktree. Owner13294 supersedes content-rejection gates; preserve per-viewer language preferences and history. Two-rule acceptance implemented: readable loose structure plus nonempty sentence. All four recorded failure responses replay successfully with title word help retained; 192 backend tests pass. Owner13309 authorized testing deployment: staging translate-message7 and prepare-message-jobs4 ACTIVE; all12 downloaded source files match candidate, four recorded replies replay successfully, authenticated endpoint probe passes. Shared test backend covers Android/iOS without new binaries. Production, main integration, fresh live-provider/physical-client acceptance and history repair remain untouched.

- Owner13370 explicitly authorized recovery and Google sign-in launch. Docker
  recovered without deleting volumes; local storage SQL and18 retry-ownership
  checks pass together. Combined backend198 pass; analyzer clean. Google/Retry
  topic integration prepared; release still pending native/integrated checks.

- Combined runtime integrated at7b36dab;71dba94 only updates two integration
  fixtures to isolate direct requests from queued worker ownership. No runtime
  differences between those revisions.955 Flutter/198 backend checks and18 SQL
  ownership assertions pass; both native Android Google-return configurations
  and Retry reopen/reconnect/manual journey pass. Staging storage migration
  20261016000002 and functions translate-message9/prepare-message-jobs5 deployed;
  all14 downloaded TypeScript files match. Authenticated boundary smoke passes.
  Both incident messages now ready for both viewers after one controlled extra
  attempt (cumulative attempts5); no allowance reset. Four signed26 artifacts
  prepared; iOS uploads VALID, Android download-back hashes match. Distribution
  held until final clean CI38874190053 settles. Production backend unchanged.

- Final fixture-only revision cafe860 uses the disposable local database test
  connection for queue cleanup; application table permissions remain unchanged.
  Focused translation-security and message-replies integration checks pass on
  the recovered local service. Local test-boundary Carol fixture needed test
  membership; first cold realtime attempt timed out, warm rerun passed. Final
  clean CI: https://github.com/nastiaez/Blab/actions/runs/38875756223 (pending).

## Release completed — 16 October 2026

Owner13370 authorizes launch; screenshots13353 and retry13327/13328 reviewed.
Clean CI cafe860 passes all three jobs (quality, Android release compilation,
local backend integration): https://github.com/nastiaez/Blab/actions/runs/38875756223.
Version26 distributed through existing Firebase channels: test8 / public2 testers,
release-specific invited counts verified; both download-back hashes match.
iOS26 assigned to existing groups. Test internal and external IN_BETA_TESTING;
Apple beta review APPROVED. Public existing internal Owner testing IN_BETA_TESTING.
No App Store publication or replacement/expiration of prior TestFlight builds.
Test translation backend deployed and both incident messages recovered for both
viewers with one controlled extra attempt each. Production backend unchanged.
Physical-device Google sign-in and owner manual acceptance remain unverified;
manual tracker checkboxes remain unchecked. Receipt and hashes:
projects/blab/releases/20261016-recovery-26/receipt.json and artifacts.json.

## Production parity — 16 October 2026

Owner13373 authorizes production parity and requires future verified releases to
include production unless explicitly scoped otherwise. Source2fa157e; same runtime
as7b36dab and successful CI38875756223. Applied four missing migrations atomically:
20261015000003,20261015223500,20261016000001,20261016000002. Production now has
all102 repository migrations with no missing or remote-only versions. Shared
distribution schema defaults to public/active; no test allowlists or secrets copied.
Production translate-message32 and prepare-message-jobs11 ACTIVE; all14 downloaded
TypeScript files equal verified source. Live read-only checks accept optional typo
explanation, reject empty/unreadable output, retain private helpers/attempt writes,
and return public/active access. Both unauthenticated endpoints return401.
No live chat records, quotas or failure attempts reset; no synthetic production
fixtures. This proves deployment/schema/policy parity, not a new physical-phone
end-to-end translation run. Existing owner/manual acceptance remains pending.

## 2026-10-16 — Stationary translation / Connecting — in progress

Owner13402 requests shimmer-to-result without horizontal motion; follow-up
replaces the test access loading label with Connecting. Source1297044, isolated
worktree. Three red regressions reproduce moving result geometry and old loading
copy. Candidate removes150ms width interpolation, retains initial message arrival
and all translation ownership, and hides Logout only during pending access check.
Denied/error recovery and backend access policies unchanged. Native recording,
visual approval, merge and test release pending. Production requires separate approval.

Verification update:958 passed/15 skipped, analyze clean; Android5564 synthetic chat incoming/outgoing geometry and Connecting state passed. Screenshots and recording inspected; owner review pending. No merge/release/production changes. Evidence:docs/qa/2026-10-16-stationary-translation/.

Owner13414 rejected the full-screen pending page. Revised pending state to retain the visible/interactable child and pass Connecting state to the shared offline banner, using orange fill/dark readable text. Denied/error gate unchanged.46 focused tests passed and analyze clean; revised native evidence pending.

Revised Android5564 journey passed, including one Connecting banner replacing offline text, chat visible and incoming/outgoing result geometry stationary. Actual screenshots and recording inspected; banner-review.mp4 and blab-banner-02-received-ready.png delivered for review. Owner approval pending; not merged or released.

Owner13420 approves revised screenshot13417/recording13418 and explicitly authorizes Android+iOS test+production release of channel work. Audit: prior auth-refresh, Google sign-in, validator/retry and iOS branches have no unique commits beyond main; their untracked evidence preserved. Integrating this approved presentation slice, then version27 across existing Firebase/TestFlight destinations. No new public-store listing submission implied.

## 2026-10-16 — Reusable personal invitations `[ ]` ← in progress

Owner requests unlimited recipients per personal link and explicit token-style regeneration. Dedicated worktree fromfe2cbca. Scope: persisted reusable ID, share without rotation, inline Regenerate, atomic revocation/claim concurrency, pair reuse, existing-chat/block preservation, all four locales. Done when: database regressions and native recipient/owner journey pass; actual UI reviewed and approved, then integrate and release. Production migration is new scope beyond approved27; prepare exact scope before requesting confirmation. Approved version27 delivery continues independently.

Approved presentation release27 completed on integratedfe2cbca: all clean CI jobs passed; Firebase test8/public2 existing testers, download-back hashes equal signed artifacts; TestFlight test Owner testing+Invited friends IN_BETA_TESTING, public Owner testing IN_BETA_TESTING. Receipt:../releases/20261016-ui-27/release-receipt.json. No public-store publication; physical-phone sign-in remains unverified. New invite change is excluded from27.

Reusable-invite checks:13 focused and959 full Flutter tests passed (15 skipped); analysis clean. Rollback-only PostgreSQL checks prove multiple recipients, pair reuse, explicit revocation, idempotent regeneration retry, nonowner rejection, and preservation of existing membership language/block. No hosted schema changed. Native owner preview passed; capturing full-length token screenshots for review. Clean-environment backend integration and real recipient-client messaging remain pending.

Native review complete: actual Android5564 screen with full-length synthetic link captured before/after Regenerate; both images inspected. UI/provider behavior passes; no hosted migration or release of invite changes. Review packet ready.

Owner13441 approves screenshots13438/13439 and exact reusable-invite rollout to Android+iOS test+production. Proceed with integration, clean backend verification, migration and signed28 distribution; no additional production approval needed for this scope.


Release28 completed after approval13441: app9189e8c plus backend correctionca9f8a3 (client source identical). Clean CI38887856140 all gates success; notification regression fixed with per-recipient idempotent outbox events. Migration103 deployed/verified both environments with exact installed-function source comparisons. Signed Android27→28 upgrades preserve settings; Firebase download-back hashes match; distributed test9/public2. Both iOS28 variants VALID and IN_BETA_TESTING in existing approved groups (test includes external friends). Receipt:../releases/20261016-invites-28/release-receipt.json. Native recipient/physical-device messaging and actual push delivery remain unverified, so the broader journey checkbox stays open despite completed release.


## 2026-10-16 — BLA-5 contextual word meanings `[x]` — released

Owner13635 approves exact per-token contextual-meaning wording after takeover13621.
Staging read-only evidence confirms stored Ukrainian noun meanings on English
function words. Shared canonical compact/metadata-repair prompt updated in an
isolated current-main worktree; sentence acceptance and preference ownership
unchanged. Metadata version is separate from the sentence contract; preserve
completed history and prepare only targeted token repair. Default-model fresh
reported sentence now returns article/preposition/noun meanings; preliminary
local override did not pass. Native Android+iOS real chat-popup replay passes;
all8 screenshots inspected; Android packet13642 and iPhone sample13643 delivered.
Staging translate-message10 / prepare-message-jobs6 ACTIVE; all14 downloaded
sources match. Targeted shared/prepared token repair passed rollback rehearsal
and compare-and-swap, preserving all non-token fields.199 backend checks pass;
final client checks recorded in checkpoint. No new app binary or schema change.
Owner13647 approved production. Candidate11606ea integrated unchanged; all3
clean CI gates38915719622 passed. Production translate-message33 / worker12 ACTIVE;
all14 downloaded source files match. All103 migrations unchanged; unauthenticated
endpoints401. Fresh generation from downloaded production source returns correct
article/preposition/noun meanings with independent Ukrainian/German explanations.
No production data repair (reported variant absent), secrets/schema change or
client release.961 Flutter/199 backend checks pass,15 existing skips. Physical
and authenticated production-client E2E acceptance not claimed.
Evidence:docs/qa/2026-10-16-bla-5.


## 2026-10-16 — Leave/delete chat lifecycle `[ ]` ← in progress

Owner13655 requests Android+iOS leave, terminal “Left chat” state, swipe-to-delete confirmation and fresh reinvite. Dedicated worktree from8f94aa8. Leave retains history for both and denies new sends server-side, including older clients. Deletion is viewer-only; a new incoming message restores the chat without restoring earlier cleared history. Implement lifecycle authority, preserve block policy and history isolation, verify both viewers and native screenshots/gesture recording, then obtain implementation review before integration/release. Launch request is recorded; unseen UI is not approved.

Owner13674 approves the delivered native visuals/workflow (screens13665–13671, motion13672). Continue clean backend checks, integration and the previously requested Android/iOS launch. Owner manual-device tracker remains unchecked; screenshot approval is not a physical-device test.

Approved slice integrated atc02857f, local/remote main synchronized. All3 clean candidate gates pass; integrated Android and live Alice/browser–Bob/Android lifecycle checks pass, including personal restoration and distinct fresh reinvite. Signed Android/iPhone29 prepared; test29 delivered to existing Firebase9 and TestFlight groups (Apple review approved); Android download-back hash matches. Reconstructed signed-out28→29 Android updates retain per-package German/Spanish interface settings. Production rollout approved in13688 and completed; physical owner/manual tracker remains unchecked. Evidence:docs/qa/2026-10-16-chat-lifecycle and private releases/20261016-chat-lifecycle-29.

Owner13688 explicitly approves the exact production scope. Migration04 and stream-channel are deployed and verified (ledger104, tested SQL/source parity, JWT protection, anonymous calls401). Public Android29 distributed to the existing2 testers with matching download-back hash; public iPhone29 assigned to existing Owner testing and verified IN_BETA_TESTING. Owner physical/manual acceptance remains separate and pending. · 2026-10-16

## Connection-notice removal · 2026-10-19 · integrated, release queued

- Scope: US-031 owner revision; remove both global banners across all shared consumers, preserve offline/access behavior and separate update-notice candidate.
- [x] Android fixture screenshots inspected for access refresh and offline state; no status strip or reserved height.
- [x] Source integration explicitly authorized after screenshot delivery (13986).
- [ ] Distribution held for the next batch (13977); no release authorized.
- Verification: focused access/connectivity/send checks 35 passed; invite/reconnect checks 34 passed; Android native fixture passed with identical online/offline geometry. Static analysis clean; full Flutter suite 968 passed / 16 environment-gated skips. Screenshot delivered to topic 8856 (message 13962); main integration authorized in 13986; distribution held.

- 2026-10-19 · 13977: hold distribution and batch with further work. Shared pending-release index: `/Users/aswin/clawd/projects/blab/release/pending-updates.md`. Visual approval/main integration remain separate; local commit checkpoint only.

## BLA-15 compact update notice · 2026-10-19 · [ ] ← in progress

- Nastia approved Paper option D in 14157 and requested implementation in 14160: 48px peach banner, compact 32px orange button, 8px corners, warm 14px/20px text. Preserve a 48px invisible action target. Earlier tall/text-only variants are superseded.
- Reconciled onto current origin/main 790926b in feat/bla15-compact-update-20261019, leaving the dirty October 17 candidate intact. Connection/access notices remain silent per revised US-031; corrected stale FR-26 wording accordingly.
- Focused update/refresh tests pass (4); static analysis clean; full suite972 passed/16 skipped. Native Android six-state journey and 32px-face/48px-target checks pass. Actual English screenshot delivered14162 and approved14169. Committed/fast-forward merged and pushed as10e51ef; post-integration Android six-state replay passes, source hashes match, actual screenshot inspected. No hosted configuration, migration or distribution. Evidence: docs/qa/2026-10-19-compact-update/README.md.
- Nastia14169 explicitly approves the actual Android implementation and requests commit/merge to main. Integration authorized; distribution remains held. Remaining migration/security/iOS/handoff gates concern rollout readiness, not this approved source integration.
- Done when the approved shape is verified on Android, reviewed as actual app screenshots, remaining migration/security/iOS/handoff checks pass, and the exact scope is authorized for integration/release. Distribution remains held for a later approved batch.


## BLA-18 opening CTA · 2026-10-20 · [ ] ← in progress

- Implemented localized Get started only on Welcome, preserving later Continue and existing navigation.
- [x] Android four-locale CTA/callback check passed; all final captures inspected.
- [x] Actual opening screenshot14406 approved by Nastia14424.
- [x] Full regression packet971 pass/16 skips plus intentional CTA golden update and passing comparison; no unresolved automated failure. First attempt stalled; final evidence is full packet + targeted resolved golden check.
- [ ] Source integration, integrated Android and held batch distribution remain separate gates.
- Evidence: docs/qa/2026-10-19-bla18/README.md. No main edits, commits or release.
## BLA-21 · 2026-10-20 · [ ] ← in progress

- Double-tap toggles own heart through existing serialized optimistic reaction state. Repeating removes only own heart; another own emoji is replaced. No quick reaction for failed/pending messages or left/blocked chats. Long-press details and word/swipe gestures remain separate.
- [x] Android controlled-response journey passed; final captures individually inspected and delivered.
- [x] Automated regression packet resolved; see QA record for exact counts and environment boundaries.
- [ ] Actual screenshot/manual review and live two-account service verification remain before promotion; no commit, main integration or release inferred.
- Dedicated worktree based on origin/main22157a3. Distribution remains held for the next approved batch.


### BLA-21 reaction-pill revision · owner14372 · 20 October 2026

- Replace circular emoji chips/floating counters with one32px-high white pill: adjacent distinct emojis and total reacting people on the right, including1. Existing one-reaction-per-user aggregation means sum(count) is the people total.
- Keep colors, border, Practice shadow and44px touch height. Details tap and double-tap toggle unchanged.
- Rejected initial wider-pill captures: clipped with real Android fonts on narrow messages. Grow inward from lower outer bubble corner, matching supplied reference, without resizing bubble. Added native bounds assertions and updated obsolete circle/inner-corner assertions.
- [x] Android final replay passes; single/mixed outgoing and incoming bounds checked. Updated screenshots14381/14382 delivered after inspection.
- [x] Shared-pill/bubble packet31 pass; analysis clean. Final full suite975 passed/16 environment skips after obsolete assertions repaired.
- [x] Actual mixed-pill screenshot14382 approved by Nastia14386; Android candidate built. Live two-account verification remains outstanding. Committed for approved batch; distribution held.


## BLA-16 · 2026-10-20 · [ ] ← in progress

- Transport errors/timeouts retain the last test-access decision and mounted chat/draft. Superseded for ended status by owner correction: retain chat/draft with no session-ended screen; not-approved/configuration mismatch remain blocking. Restore retained subtree before refreshing chat subscriptions, avoiding a Riverpod paused-subscription assertion. Focused access/chat packet45 passed; static analysis clean. Android recovery replay passed; full suite973 pass/16 environment skips. Captures14355–14357 await review.
- [x] Android controlled-response journey passed; final captures individually inspected and delivered.
- [x] Automated regression packet resolved; see QA record for exact counts and environment boundaries.
- [ ] Actual screenshot/manual review and live two-account service verification remain before promotion; no commit, main integration or release inferred.
- Dedicated worktree based on origin/main22157a3. Distribution remains held for the next approved batch.

- 2026-10-20 owner correction: remove session-ended takeover, retain mounted chat and exact draft on expiry/offline resume/restoration. Focused 45 checks pass; revised Android replay passes, expiry capture inspected; full suite973 pass/16 environment skips, analysis clean. No integration/distribution. Previous ended-screen screenshot14356 rejected.

## Approved BLA-18 / BLA-21 / BLA-16 integration · 20 October 2026

- Actual screenshots approved14386/14424/14427. Explicit commit/merge and continued delivery hold14438. Scope excludes all other unmerged work.
- Feature commits d68ae7c (opening), 7b2de58 plus3acf00a (reactions/evidence), af6318a (offline/ended-session). Shared test/docs append conflicts resolved preserving both journeys; no production services changed.
- Combined analysis clean; full suite976 passed/16 environment-gated skips. Integrated Android replay passes at main934a0e0; opening, reaction-toggle/pill and offline/ended-session retained-draft journeys verified with controlled responses. Representative captures inspected. Delivery remains held. Live two-account synchronization/expiry and physical-device acceptance remain separate outstanding release checks; fixtures do not prove them. No launch-tracker checkbox promoted.

- 20 October integration completion: approved batch merged/pushed at934a0e0, local/remote main synchronized; post-integration Android3-journey replay passes. Documentation-only evidence commit follows; live two-account and release rollout gates remain.

## Reviewed animation batch ·20 October2026 ·in progress

- Request14478 approves logo clip14476 and asks both animations be built, confirming Reels-style hold-to-pause requirement first. Dedicated branchfeat/reviewed-animations-20261020 from current main161cf77.
- Applied only approved logo1.40s with brief solo a and onboarding13.75s reading cycle/regular-weight exquisite/press-hold resume. Native hold behavior recheck and combined profile artifact in progress; no commit/merge/distribution inferred.

- Combined candidate built from main application entry, installed with replacement against staging/test with explicit onboarding preview flag. Actual five-second hold yields pixel-identical content captures; release advances.19 focused and981 full checks pass/16 environment skips; analysis clean. Main/profile artifact recorded privately; no commit/merge/release.

## BLA-15 private update routing · 21 October 2026

- Actual route/screenshots accepted14580; release requested14829 for Blab-test only. Exact per-app Firebase/TestFlight validation, unchanged approved compact banner. Focused4 and full982 checks pass/16 environment skips; analysis clean.
- Integrated signed Android31 verification and existing-audience Firebase distribution in progress. No production app/backend changes or notice activation authorized. Physical returning-tester download/install remains unverified; owner tracker stays unchecked.
- Completed Android-only Blab-test delivery: integrated source eea850a, signed31 replaces reconstructed signed30 without clearing data and preserves DE preference. Exact package/signature verified; cold launch and rendered Welcome inspected. Integrated focused4 checks pass. Firebase release0q6ps79gkat30 distributed to exactly the same9 testers as30; downloaded artifact SHA256 matches d8f459dc112254402c82323e4799df8d29842c23917a3c4fa8cef77f35a4c8fe. Canonical private receipt: ../releases/20261021-bla15-test31/receipt.json. No production/iOS release, notice activation or physical-phone acceptance claimed. Prior in-progress distribution note superseded.
## BLA-14 groups · slice 1 (create → invite → join) `[ ]` ← in progress

- Scope: approved BLA-14 group specification, sections 2–3. Create a group,
  share/revoke its reusable link, and join it idempotently with a server-enforced
  100-member cap and post-join history boundary.
- Out of scope: group messaging, roster/owner management, and private member
  requests. Each remains a separately reviewed journey slice.
- 2026-10-19: BLA-14 explicitly supersedes the former group-chat non-goal in
  the PRD/tech-spec for this bounded scope. Dedicated worktree is
  `feat/bla-14-groups-20261019`; implementation evidence and visual approval
  are still required before integration or release.
- Environment blocker resolved (2026-10-19, request 14101): restored the
  existing ignored Firebase configuration, resolved Android SDK from local
  properties, booted emulator-5554, and recovered unresponsive Docker Desktop.
  Dedicated local backend `Blab_Groups_20261019` on 57321/57322 applies all
  105 migrations cleanly; existing local stacks/data remain preserved.
- Native create/invite/join harness passes using real locally authenticated
  Alice/Bob clients. Database readback confirms both memberships. Three
  screenshots inspected; focused client regressions 47 passed. Rollback SQL
  verifies create, repeated join, invite reuse/rotation and owner permission.
- This resolves the environment, not feature acceptance. New-link UI,
  failure/recovery states, capacity/history security, actual app entry/deep-link
  integration, full prototype parity and full-suite gates remain unfinished.
  No visual approval, merge, production migration or release claimed.
- 2026-10-19, 14111: remove the explanatory text beneath Group name on the
  create screen; leave field, header and action unchanged. This correction
  supersedes that helper in the Paper creation reference.
- 2026-10-19: group invite now reuses the personal invite card/layout; tapping
  the card/link copies the full HTTPS invitation with confirmation. Separate
  Copy link action removed; group-specific title/help retained.
- 2026-10-19, 14119: remove the zero-spacing header overrides from create
  and join so both inherit the same back/title geometry as Invite a friend
  and Invite friends. No global header changes.
- 2026-10-19, 14124: replace standalone group acceptance with the existing
  request pattern. Opening a shared group link records an account-private,
  unread invitation in Chats, not membership. Its row opens a chat-style
  invitation preview with Join / Reject. Back preserves the row; viewing
  clears only its unread badge; Reject removes only the recipient's pending
  invitation. Join alone adds membership and retires the row. No group history
  is visible before joining. Reopening a rejected shared link may invite again.
- Pending-invitation migration applied only to isolated local backend (106
  migrations). Rollback SQL covers idempotency, view-vs-join, account isolation,
  rejection and join cleanup. Resolver and focused client suite: 46 pass;
  full static analysis clean. Paper request references extended with group
  variants, leaving the existing private-request designs unchanged.
- 2026-10-19, 14155: latest reviewed recipient pages accepted; defer the
  additional group-identification proposals from 14147. Continue the approved
  group conversation slice (in progress), reusing the existing chat controls.
  No main integration or release authorized by this implementation request.
- Group conversation candidate adds sender identity and member totals from
  existing Paper references; names survive cache/reply rendering and distinct
  senders cannot visually merge. Server restricts post-join message history,
  keeps private blocks from suppressing shared-group sends, disables group
  shared-correction eligibility and isolates legacy correction-bearing cache
  access. Aggregate ticks use send-time recipients, with no empty-set read.
  The old pair-wide Leave action is guarded pending the proper group flow.
  Local rollback SQL and direct lifecycle/9 block regressions pass. Native
  text journey passes with three actual local accounts; fixed learning callback
  is not live AI acceptance. Two inspected captures delivered as 14164/14165.
  Focused Flutter regressions: 67 pass; static analysis clean. Two full-suite
  runs stalled and were canceled, so full regression remains an integration
  blocker. Current slice is a review candidate, not a completed BLA-14 feature.

## BLA-14 recovery and group-information journey · 20 October 2026 `[ ]` ← in progress

- Request 14315 in topic 7420: inventory retained work and continue to completion.
- Saved candidate recovered intact; existing uncommitted changes preserved in
  `feat/bla-14-groups-20261019`, based on `790926b`. Current remote main is
  `22157a3`; reconcile its later changes only after the reviewed slice is ready.
- Baseline full Flutter suite now passes: 971 tests, 16 environment-gated skips
  (`build/group-recovery-tests.log`). Earlier canceled runs remain historical,
  not failures in this fresh run. Subsequent changes require fresh gates.
- Reclaimed only regenerable Gradle 8.14 transform cache after disk exhaustion.
  Restarted unresponsive Docker; recreated the isolated groups services from
  retained local volumes, then clean-reset only the disposable groups QA
  database. All 108 migrations through `20261019000006` apply from scratch;
  group setup, group conversation and group-information/request rollback SQL
  pass. No hosted service or real user data was changed.
- Group info has saved roster/media/rename/owner-transfer work; Android proof
  is being rerun. Corrected stale-name reopening, menu row anchoring and supplied
  icons, avatar shadows, and edit-name field/button geometry against Paper.
- Pending private language setup now uses View message and preview help from
  Paper rather than implying acceptance. Read suppression remains server-side;
  acceptance remains an explicit action. No translation policy change.
- Remaining: group settings and exit/removal, real photos and full-media journey,
  private request/accept/block/unblock Android journey, live per-viewer learning,
  capacity concurrency, actual app-entry/share continuation and full visual parity.
- 41 focused information/existing chat regressions pass; actual Android roster,
  rename and owner-transfer journey passes. Three native images retained and
  inspected. Settings/exit/media parity remains incomplete.
- Photo metadata and storage access now share the post-join history fence;
  local rollback regression passes, preserving author/post-join access.
- Initial “yes” accepted manual transfer/sole-owner close and removed-member
  old-link restriction. Subsequent question requests WhatsApp comparison;
  its random replacement is verified. Proposed Blab oldest-member automatic
  handover is awaiting a product selection; no exit rule implemented yet.
- No visual approval, commit, push, main integration, hosted migration or release.

### BLA-14 owner exit · Paper review requested 20 October `[ ]`

- Latest steering explicitly requests a Signal-style manual owner-handover
  proposal in Paper using existing Blab UI. This resolves the design direction
  away from the unaccepted automatic-successor suggestion; implementation waits
  for review of the new states, not another abstract rule question.
- Six states designed, exported, inspected and delivered as 14374–14379:
  owner explanation, picker empty/selected, named transfer-and-leave confirmation,
  sole-member close, and failed-transfer retry. Paper p-5-0 in the group file.
- Local approval boundaries: this is static design only. No owner-exit application
  code, commit, main integration, deployment or release authorized by this design.
- Removed rejected invitation pseudo-message and its date in Paper and local
  Flutter source. New regression plus information tests: 8 pass. Corrected
  implementation still needs browser/native recapture; earlier image14360 is
  superseded. Browser create, app-entry pending invitation, Back, Reject, reopen,
  Join and language selection were exercised with actual local Alice/Bob accounts.
- Broader unfinished group functionality remains in the preceding recovery list.

### BLA-14 single owner-leave notice · 14432 `[ ]` · implementation review

- Nastia approved p-6-0 single-dismiss alert for implementation; supersedes the
  six-screen proposal above. No new successor picker or combined transfer/leave.
- Implemented the owner-with-other-members Leave group entry and exact warm
  notice through shared dialog controls; Got it/Back/scrim preserve membership.
- English/German/Spanish/Ukrainian copy is owned by Interface Language only.
- Focused group tests:15 pass, including all four locales at1×/2× text size
  and the macOS-browser48px action regression. Final Android local three-account
  RPC/readback journey passes; browser Alice login/chat/header/info/notice and
  dismissal pass. Browser measured390×900,48px dismiss action, no page overflow.
- Actual screenshots inspected and delivered14454(Android)/14455(browser).
  Final full suite987 pass/16 environment skips; full analysis clean.
  Awaiting actual implementation visual/journey approval; do not check off the
  broader group story. No commit/main integration/distribution. Actual non-owner
  and last-member departure and other unfinished settings remain separate work.

## BLA-14 remaining journeys ·14489 ·20 October `[ ]` ← in progress

- Authorized to complete all remaining agreed group journeys, not release.
- Lifecycle: normal leave, manual transfer then leave, sole-member closure,
  removal and old-link exclusion; Delete group leaves/clears only the viewer,
  preserving other members (Paper2LS-0). No destructive global-delete control.
- Media/settings: persisted group notifications and accessible photo previews,
  full media and viewer; real upload/history checks.
- Private requests: real participant Accept/Block/Unblock, draft/retry and
  pending receipts; live per-viewer learning and author-only corrections.
- Acceptance: live browser/Android synchronization, notifications, deep-link
  continuation, concurrent100-member cap, four interface locales, regressions.
- Product question pending: departed/removed user's old-history access. Ask
  delivered through async input; do not assume an answer from elapsed time.
  Independent settings/media work continues while waiting.
- Reuse dependent isolated group worktree to preserve uncommitted contracts;
  reconcile current main before integration. Visual reviews gate promotion.
- Settings/media implementation: persisted per-member notification preference,
  mute at push queue/claim, live photo previews, full gallery/viewer. Real native
  three-account upload/download/history checks pass; screenshots14497–14499
  inspected/delivered, visual approval pending. Actual browser picker cancel/
  reselect/send and second-account object download pass; screenshot14515.
  Native OS picker and long-gallery/offline checks remain.
- Two concurrent joins at99 finish at100 with one explicit full response; own
  fixtures cleaned. Notification/history SQL pass. Final-current-source full
  serial regression989 pass/16 environment skips after browser/roster changes;
  latest19 targeted checks and analysis pass.
- Android private request preview/accept/block/unblock passes; four inspected
  screenshots14507–14510 delivered. Its learning response is simulated for
  privacy/UI proof only, not evidence for live translations.
- Signed-out browser invite survives existing-account login, requires explicit
  Join and hides prejoin text (UI plus authenticated readback). Native OS
  app-link/share and new-account continuation remain unverified.
- Open roster refreshes on real joins and recovers after isolated Realtime
  transport interruption. Browser gallery recovers101 real stored photos after
  outage, scrolls past100-row page and opens final viewer/Back. Native replay
  of latest roster/picker changes blocked by disk exhaustion then local Docker/
  API outage; failed attempts are not passes. Native in-app gallery uses real
  MediaStore, not a new system-picker UI. Full device-offline not proven.
- Real independent-client text arrives live in browser Normal mode with sender
  name; sender reads Alice's actual visible receipt. No AI success inferred.
- Lifecycle history choice still pending. Live AI attempted: configured provider
  returns payment-required HTTP402; no billing/provider fallback. Actual device
  pushes unverified: local server credential absent. No hosted secrets changed.
- QA: `docs/qa/2026-10-20-group-recovery/completion-14489.md`. No release.

### Continued browser testing ·20 October `[ ]`

- Actual photo-cache quota failure fixed with browser-only origin-wide2Mi-
  character budget for full/preview media; auth, unsent text and chat metadata
  are never evicted. Native20MB cache unchanged. Actual rebuilt browser trims
  old media from5.197M to2.056M characters; queued text survives full reload.
- Group roster/photos/notification reads timeout8s with existing explicit Retry,
  no silent endless auto-retry. Actual browser Retry/retry/Back passes, unsent
  text intact and zero new page errors.14527/14528 inspected/delivered.
-23 cache tests +25 send/history tests +18 information tests and analysis pass.
  Latest full rerun interrupted exit255 during renewed disk pressure, not a
  full pass. Earlier989-pass baseline predates these final corrections.
- Local Docker/API still unavailable; actual post-outage delivery and latest
  native checks remain pending. Live AI402 and lifecycle history choice remain
  unresolved. No merge/release. QA:`docs/qa/2026-10-20-group-recovery/browser-followup.md`.

### Group info outage correction ·14530 `[ ]` · implementation review

- Previous blank Retry-only image14528 rejected/superseded. Local Docker stuck
  stopping; normal startup/restart failed. Recovered only hung Docker processes
  and restarted, preserving volumes/fixture DB. API healthy again. No emulator
  termination, database reset or hosted service changes. Outage-queued browser
  text delivered exactly once, authenticated second-client readback confirmed.
- Group identity no longer waits on roster. Saved account/chat roster, photos
  manifest and own notification setting remain visible on transient failure;
  automatic10s recovery and source/reconnect updates,8s read bounds. Explicit
  server denial clears saved info; personal history clearing removes snapshots.
- Raw RLS-filtered membership CDC avoids REST-initialization stream termination.
  Monotonic channel IDs avoid browser same-clock-tick observer collisions. Real
  independent member change appears in open browser; original fixture settings
  restored. Controlled REST outage keeps101-photo/five-member/mute content
  visible; automatic502→200 recovery without Retry.14538/14540 inspected/sent.
- Final-current-source full996 pass/16 environment skips in
  `build/group-info-unique-channels-full.log`. Analysis clean, web build passes.
  Final controlled-outage screenshot14547 inspected/sent; local REST restored
  and API healthy. Actual last member-name/mute fixture values restored.
- Native final replay, actual visual acceptance and main integration/release
  still pending. Broader group lifecycle history choice and live AI402 remain.
  QA:`docs/qa/2026-10-20-group-recovery/group-info-resilience-14530.md`.


### Group completion /14578 `[ ]` ← in progress

- Owner confirmed the simplified defaults and authorized all remaining implementation. Current slice adds actual non-owner leave, owner-transfer enforcement, sole-member closure, removal/fresh-invite gate and rejoin original-history/AI separation. No merge/release.
- Added isolated local migration20261020000004_group_membership_lifecycle.sql. Six rollback SQL suites pass (setup, conversation, original media, notifications, information/requests, lifecycle). Client regression injects an old cached translation after rejoin and verifies original-only display with zero provider calls. Earlier prejoin-original-denial assertions intentionally updated to the approved new behavior, not dropped.
- Group info exposes removal, personal delete and leave using existing member menu/confirmation patterns. Native/browser journey proof and implementation visual review are pending. Current group cost scheduler still needs the >4-viewer and two-participant prompt redesign; join activity and final verification are pending. Live provider payment-required blocker remains; no paid sweeps or credentials changes.


####14578 completion checkpoint — blocked final live validation

- Implemented scalable group AI artifacts and private bindings, bounded/token-aware output batches and non-failure continuation, message-level lease ownership, bulk prepare/commit RPCs, neutral localized join activity, owner link regeneration and departure delivery hints. Existing1:1 compact generation is retained.
- Actual browser leave/rejoin/original-only history and owner removal/old-link rejection pass; screenshots14585/14586/14591 inspected and delivered for review. Final browser join-notice/regeneration/revocation replay remains pending.
- Latest application-source full run:1000 pass/16 environment skips (`build/group-completion-final-with-memory.log`); analysis clean. Two subsequent owner/member regeneration cases pass in the5-test focused invite file. Backend211 deterministic tests pass, including100-viewer sharing, zero-generation cache restart, partial failure reuse and bounded continuation. No live AI pass.
- Ten SQL suites passed at checkpoints; expanded500-history case, deferred-job continuation and new queued-push/account-erasure safeguards still require final database execution.009/010 are authored but not applied. Local004–008 were manually applied; ledger reconciliation is pending.
- Native compilation succeeded, initial APK packaging hit disk pressure; packaging from retained outputs succeeded. Its APK predates the later in-memory membership fix and is marked superseded. Final-source native journey has not run. Existing test-channel app was not modified; no main integration/distribution.
> **Historical blocker, resolved14598:** Docker/API became unresponsive after disk exhaustion. Owner authorized recovery and technical fixes; forced restart and recreation of only the group's stateless containers preserved the database. Local FCM delivery/tap now passes. Live provider funding remains blocked. ·20 October2026
- Resume and evidence: `docs/qa/2026-10-20-group-recovery/completion-14578.md`. Do not mark group complete, migrations reproducible, native verified or released from these partial proofs.

####14598 recovery and final journey verification `[ ]` ← in progress

- Authorized infrastructure recovery and autonomous technical fixes; no visual approval, main integration or distribution inferred.
- Docker recovered without volume deletion; current groups database backed up. Reconciled already-applied004–008 ledger, applied009/010, verified all120 candidate migrations. All13 SQL suites pass on both recovered fixtures and a separate clean rebuild, including500-message history,100-member batches/deferral, stale push epochs and account erasure. Disposable replay stack retired; original fixture database retained.
- Final-source Android lifecycle, real photo send/picker/cancel/reselect, live roster, media/viewer/per-member mute, native OS invitation explicit Join, actual system share-and-dismiss,101-photo final-page/viewer and real device-offline retained-information/recovery journeys pass. No mocked connectivity or Storage in those cases.
- Configured local FCM from the existing matching service credential. Real message→FCM→Android notification shade→tap→correct group/message passes; device token removed afterward. Root app/gateway is real; only local push enablement bypasses the hosted-environment gate in the test harness. No hosted credentials/configuration changed.
- Native screenshot packet14605–14608 delivered; appearance/workflow approval remains pending. First captures during modal fades were rejected and replaced with settled-frame captures.
- Large-group deterministic AI contracts pass12 focused cases again. Provider balance is negative; no paid generation sweep or billing/provider fallback attempted. Live multilingual AI/correction acceptance remains unpassed.
- Final candidate is reconciled onto current main6a9454f without changing main. All121 migrations replay cleanly;13 original suites plus personal-delete coverage pass on clean/recovered databases. Final1015 client checks pass/16 environment skips; analysis/Web build clean. All seven native journeys pass, including personal Delete and real notification routing. New-account browser invitation continuation and zero-history-AI readback pass. Current evidence: `docs/qa/2026-10-20-group-recovery/completion-14598.md`.
- Group-only personal-delete copy clarified in all four locales; actual Android/browser confirmation inspected. Updated pair14617/14618 delivered; appearance/workflow approval remains pending. Task-only compiler cleanup restored1.7GiB free; database/evidence/source retained, emulator connectivity restored, local FCM token removed. No group source commit, main integration, hosted change or distribution.
> **Superseded blocker,21 October:** The negative balance belonged to the workspace key used by group QA, not the existing Blab app-testing account. The intended account had$1.86847639 available. Request14826 resumes local verification with that existing app key; no top-up, billing or provider change. Broader group and owner-facing manual-acceptance checkboxes remain unchecked.

####14826 live group acceptance ·21 October `[ ]` · awaiting visual review

- Reused the preserved group worktree at6a9454f. All461 retained app/backend source fingerprints match the previously verified candidate. Remote main has independently advanced toeea850a; reconcile that approved update-routing change only after this slice's visual acceptance and before integration.
- Recovered unresponsive Docker under the existing technical-recovery authorization; no volumes deleted. Existing groups DB/API restored. No hosted configuration/data changes.
- Three fresh local messages executed through real database claims, the actual group worker and OpenRouter: one provider request per message, nine private viewer results, measured provider-reported total$0.0084835. Matching German outputs shared one artifact; asymmetric English/German/Spanish learning and English/Ukrainian meanings work. Author correction generated live and hidden from other members. Cached reads and independent Interface Language changes do not regenerate results.
- Actual leave/rejoin denies both earlier completed translations while retaining originals. A fresh message afterward creates the returning member's German result. Existing local profile preferences restored. No historical queue drain or broad paid language sweep; older jobs retain their scheduling timestamps.
- Twelve deterministic group scheduling/RPC regressions pass; analysis clean. Android evidence capture underway; initial stale generated plugin output repaired locally. Harness account-switch teardown failure retained and replaced with independent per-viewer launches, not counted as app acceptance.
- No source commit/push, main integration, release or owner-manual completion implied. Live evidence: `docs/qa/2026-10-21-group-live-ai/receipt.json`.
- Final continuation: fixed historical group variant recovery after both learning/known-language changes with new migration20261021000001. Red-before/green-after regression also fences old failed variants.15 SQL suites and27 worker tests pass, analysis clean. Fourth live call prepares the intentionally changed meanings language; final four-call total$0.01009475 for three messages plus one settings refresh. All three independent final Android views pass; actual final images inspected/delivered14845–14847. Funded task-only function environment removed, local profiles restored. Prior full1015 client checks remain applicable to unchanged Flutter application source. Clean122 replay and current-main reconciliation remain integration-stage gates after visual approval; no broader completion checkbox changed.

## BLA14 approved group conversation UI ·14898 ·21 October `[ ]` · awaiting visual review

- Dedicated feat/group-conversation-ui-20261021 based on fetched origin/main0f38911. Preserved BLA14 candidate at6a9454f untouched; dependency transferred as Git patch, clean source merge with appended progress notes retaining both histories. No main or tester31 changes.
- Exact Paper5A5-0 revision14894 and grouping5DN-0 locked;12px muted sender labels, avatars, two-row header, metadata and composer being implemented group-only. Main1:1 variants preserved. QA/actual implementation review pending; no commit/merge/release.

- Implementation finished group-only.1,025 full client checks pass/16 environment skips; final49 focused checks and analysis pass. Actual retained-group Android on isolated5560 and390×867 browser inspected against Paper; draft/keyboard/rejoin boundaries pass. Two-row header adapts at2×, popup boundary uses actual measured header. Screenshot14923 delivered. Native platform font rendering retained; no AI generation calls. Local profile/runtime restored. Uncommitted; no owner manual completion, merge or release. Evidence:`docs/qa/2026-10-21-group-conversation-ui/README.md`.

## Group finalization14947 ·21 October `[ ]` ← in progress

- User14947 authorizes final verification/integration/Blab-test delivery after actual conversation evidence14923. Full walkthrough14962–14967/14969 sent; independent122-migration fresh setup,15 SQL suites,211 worker tests and combined Android create/join/info/ownership/lifecycle checks pass. Existing1025 client/49 focused gates remain applicable to unchanged app source. Owner-manual completion remains unchecked.
- Staging requires17 group migrations plus updated functions before signed test delivery. Production excluded; target existing nine-testers cohort. No unrelated pending features to be included. Integration/distribution in progress. QA:`docs/qa/2026-10-21-group-final-14947/README.md`.

- Owner steering after walkthrough: hide the entire Shared media section when confirmed empty; reveal it after the first photo. Group-info refinement is being verified before the same test update, not a separate release.


## Final group refinements ·21 October2026

Latest owner screenshot feedback supersedes the earlier two-row Paper header: remove the practicing-language caption and keep identity, mode toggle and menu in one toolbar row. Long titles ellipsize; enlarged text/narrow screens retain a compact icon control with full mode semantics and44px activation height. Group-only;1:1 remains unchanged. Hide the complete Shared media section after a confirmed empty result; retain loading/retry and show it once a photo exists.

Verified on Android5560 and390×867 Web: native conversation and information journeys pass; inspected replacements delivered15001 and15003. Full client1,026 passed/16 environment skips; analysis clean. Fresh122 migrations/15 SQL suites and211 worker checks passed previously on the same backend source. Main group integration68e22be pushed; final refinement integration/test32 delivery pending. Staging17 migrations and2 modified functions promoted without production changes. No new AI generation for these refinements.


### Group final delivery ·14947 ·21 October

Engineering, source integration and test distribution complete: compact one-row header/no language caption, confirmed-empty media hidden; actual screenshots15001/15003. Combined Blab-test33 from3ef97cf distributed to existing9 through Firebase; downloaded binary matches tested SHA570e4931…99a4a. Signed update keepsDE preference/install data; staging122 migrations and2 functions verified with no production changes. Receipt: docs/qa/2026-10-21-group-final-14947/README.md and external releases/20261021-groups-combined33/delivery-receipt.json. Manual phone acceptance remains pending; do not infer roadmap acceptance from automation.


### Approved shorter solo-a opening ·15048 ·21 October ·in progress

Nastia accepted actual motion recording15028 in15044 and requested application
build15048. Original deployed letter choreography retained exactly; only the
solo-a idle shortened,790ms decorative duration. Source0b6305a reconciled with
currentmain9bf8494 in441f544. Full reconciled gates and signed Blab-test34 build/
actual screen-transition verification pending. No main integration, distribution
or cold-start acceptance claimed yet. No production/backend change.


### Opening application build15048 ·result ·21 October

Supersedes in-progress entry: approved change0b6305a merged/pushed in459afbf.
Full1031 checks pass16 skips; analysis clean. Signed Blab-test Android34 built
from integrated main; exact33→34 update retainsDE and firstInstallTime on fresh
5580. Actual signed-out Welcome handoff and no-replay warm resume inspected;
recording15060 delivered. No authenticated/physical-phone/iOS acceptance claim.
Build complete, not distributed; backend/production/notices untouched. Receipt:
parent releases/20261021-launch34/receipt.json. No roadmap checkbox promoted.


### Early opening startup15089 ·candidate in progress ·21 October

Dedicated fix/early-opening-20261021 from7e7a5a7; no main/release change. Paint
opening before services, first-raster gate prevents unseen motion, exact approved
paths drawn synchronously (nine reference-frame parity checks). Service loading
runs alongside790ms motion; heavy destination UI mounts only after motion to
avoid rendering contention. Failed initialization stays closed/Retry, bootstrap
errors uncovered; no route/auth/link/notification ownership changed. Native
signed candidate35; final source full/native cold/warm verification and actual
owner recording approval pending. No hosted, tester or production action.


### Early opening15089 ·review candidate result

Final startup candidate remains uncommitted/unmerged from7e7a5a7. Signed35 native
cold/full animation→Welcome and HOT no-replay captures inspected;15128 delivered.
Synchronous approved geometry and native splash visibility gate prevent unseen
first letters; service loading overlaps motion, heavy UI mounts afterward.
14 focused/1039 full checks pass16 environment skips; analysis clean;9 frame
reference parity comparisons pass. Signed34→35 retainsDE/firstInstallTime on5580.
Main/build34 and hosted services untouched. Await actual owner review before
commit/integration/release; physical-phone/iOS/authenticated acceptance not claimed.
Canonical QA: docs/qa/2026-10-21-early-opening/README.md and receipt.json.

### Early opening approval15215 ·22 October

Nastia approved corrected full-frame recording15172 and requested this startup
for both Blab/public and Blab-test. Approved source fingerprint reverified;
integrating unchanged candidate, then signed Android builds and per-package
update/cold/warm verification. No hosted schema or update notice change.

### Approved startup15215 ·integrated Android36 verification

Source91459ce on local/remote main. Full1039 pass16 environment skips; analysis
clean. Signed public/test Android36 built from the same integrated source, no
trace flag. Original signer retained. Owned5580 verifies public30→36 (reconstructed
ES baseline) and test35→36 (existing DE), same firstInstallTime/preferences after
replacement; full cold→Welcome and HOT no branding replay inspected for each.
Actual installed recordings delivered15232/public and15233/test. No physical
phone, iOS, signed-in Chats/deep-link acceptance claim. Artifacts/receipt outside
Git at parent releases/20261022-earlier-opening36/. Firebase uploads preparing;
no tester notifications, hosted schema/functions or update notice changed.

### Android36 distribution15258 ·22 October

Approved notes15234 accepted15247; explicit delivery15258. Both exact signed
Android36 artifacts distributed through existing Firebase channels. Reopened
Blab36 confirms original2 testers (2 accepted/0 downloaded); Blab-test36 confirms
original9 (3 accepted/0 downloaded), no additional/automated recipients.
Uploaded-download bytes previously verified identical to tested APKs. Runtime
91459ce unchanged; no new build or backend/notice changes. Tester download or
physical installation not inferred. Canonical external receipt updated.


### BLA-25 photo notifications ·22 October ·in progress

Candidate in dedicated current-main worktree; Supabase message-type lookup and localized photo preview copy implemented. Nine focused/253 backend checks pass; entrypoint type-check passes. Actual Android/iOS FCM and Stream path unverified. Scoped approved cleanup recovered2.11GiB (3.19GiB free). Linear now requires reauthentication; actual notification verification still pending. No main/hosted/release change. See docs/qa/2026-10-22-bla25-photo-notifications/README.md.


22 October continuation15335: Linear restored. Actual candidate photo payload sent via real FCM to owned Android5580; notification shade shows Alice / Фото and real tap preserves chat/receiver identity. Native test passed; screenshot inspected and delivered15350. Direct payload proof only: database source lookup, hosted deployment, Stream and iOS remain unverified. No main integration or release.

BLA25 continuation15374: actual send-push entrypoint tests pass1/8 steps; backend254 pass0 failures. Locale/photo/type/identity/privacy/invite paths exercised with intercepted database/provider responses and generated dummy signing key. No real cloud access in handler tests, no runtime change/deployment. Live hosted source-to-device check remains unverified.

### BLA-26 correction eligibility ·22 October ·candidate in progress

Existing source-language invariant now checked before rendering marks, preserving historical sharing rules and exact originals.39 focused checks pass with red/green reproduction; final native/full checks pending. No prompt/cache/hosted/main/release changes. QA: docs/qa/2026-10-22-bla26-correction-eligibility/README.md.

BLA26 final candidate: full1,040 pass/16 environment skips, analysis clean, Android cached-metadata fixture both viewers passes. Actual inspected receiver screenshot15361; appearance review pending. Uncommitted/unmerged/unreleased.

### BLA-27 long-message reading ·22 October ·review candidate

Long bilingual selections reserve an emoji strip outside the scrollable text; reading stays expanded during finger scrolling. Short-message placement/actions unchanged. Full1,040 checks pass/16 skips, analysis clean; Android incoming/outgoing411×914 and320×640 cached-fixture reading/scroll/More pass. Eight screenshots inspected;15366 and recording15368 delivered. No liveAI/hosted/main/release action. QA: docs/qa/2026-10-22-bla27-readable-reactions/README.md. Await actual visual/workflow approval.


### Combined BLA25/26/27 test37 ·15396 ·build complete

Presented fixes combined in integrated main431495a;1,041 client pass16 skips,254 backend8 steps pass, clean analysis; combined actual Android cached correction/long-reading fixtures pass and six captures inspected. Signed Blab-test37 built; exact36→37 replacement keeps original install identity and German signed-out Welcome on owned5580. Artifact/receipt parent releases/20261022-bla25-27-test37/. No upload/distribution/hosted/public/iOS/notice action. Photo logic integrated in source, still needs separate server deployment/live verification. No manual roadmap checkbox promoted.
## Group in-app invitations ·15062 ·21 October2026

In-app group invite follow-up15062 ← in progress: friend picker, private receiver invitation, secondary external link page and owner-only confirmed regeneration. Actual sender/recipient Android review and owner visual approval pending. Existing group phone acceptance remains open.


### Group in-app invitation15062 ·candidate verified, awaiting review

Sender/recipient native5560 journey passes with real local auth: select Bob, Carol remains uninvited, private Chats entry, explicit Join/Reject, membership only after Join; owner link replacement preserves Bob's named invite. Private live inbox send/reject/resend updates pass without manual invalidation.123 fresh isolated migrations;14 group SQL suites pass;20 focused UI/provider checks pass across4 locales/320px/200%; full1,046 pass17 environment skips, analysis clean. Screenshots15095–15099 and14s native clip15101 delivered/inspected. QA docs/qa/2026-10-21-group-inapp-invites/README.md. Uncommitted/unmerged/unreleased pending actual visual approval; tracker remains unchecked. No staging/production or AI generation changes.

### Reviewed native invite flow15272 ·22 October2026 ·awaiting visual review

Implemented latest Paper V15 (15235/15241 reductions) with shared native Copy/Share,
owner-menu reset confirmation, existing Blab selection/check and count including1.
Create opens group chat, invitations optional later. Isolated candidate refreshed
from current main d983a6a; old candidate/autostash retained. Analysis clean, full1052
pass17 environment skips; final focused30, real local inbox1, installed Android
sender journey all pass. Four locale/320px/200% picker checks pass. Web profile
build/browser Copy/group rendering verified; desktop native font/density adaptations
are not identical-pixel Android proof. Actual Android15304–15307 +recording15308
sent/inspected. QA docs/qa/2026-10-22-invite-v15. Uncommitted/unmerged/unreleased;
actual visual approval pending; tracker stays unchecked. No hosted backend/AI changes.

### Group invite correction15313 +reset surface ·22 October2026 ·review pending

Both group entry points now open Copy/Share directly; sender picker15305 retired
from the active flow. Personal/group reset reuses existing cream confirmation
container, not pink default. Analysis clean;42 focused and final full1053 pass
(17 environment skips), Web build/rendering pass. Installed Android direct-entry/
Back/cream-dialog replay1 pass; actual screenshot15338 and25s walkthrough15339
inspected/delivered, superseding old recording15308. Task emulator restarted
without wipe after adb stall; exact final standard native run passes. QA
 docs/qa/2026-10-22-invite-direct. No commit/main integration/backend/release;
old candidate private-invitation source preserved but not an active sender path.


### Reset Cancel styling15345 ·22 October2026 ·review pending

Compared existing Block/Delete message/Log out popups. Personal/group reset Cancel
now explicitly uses warmInk rather than inherited orange.44 focused checks pass;
analysis clean; installed Android replay/captures pass and inspected. QA retained
in docs/qa/2026-10-22-invite-cancel. No commit/integration/release. Subsequent
UX feedback is recommendation-only: restore people picker after Invite
friends, with external Invite via link as a separate row; not implemented yet.


## Approved Paper V16 invitation picker ·15498 ·22 October2026

Supersedes direct-link correction15313 and all later exploratory sender references.
Paper p-C-0 states6FT-0/6GW-0/6IL-0/6JM-0 are canonical. Group details Invite
friends and /group/:id/invite restore the existing Blab-friend picker. No global
user discovery. Top-right Search replaces the title with a366x56px neutral
#EEE8DF radius28 field,12px inset, native Back and Clear inside48px targets;
gray Search friends placeholder, no username/phone lookup. Preserve selections
through filtering/Clear/Back and external-link navigation. Invite outside Blab /
Share a link stays above people. No section/footer dividers or Friends on Blab
heading; list64px rows,8px gaps; pinned52px Send invite / Send invites(count).
0 disables Send; private invitations never auto-join. Search/keyboard Back
consumes search before leaving the picker; leaving hides keyboard. Localization
uses Interface Language only; no learning-language/translation pipeline changes.
Implementation authorized, actual native visual/journey acceptance still pending.
No merge/main integration, hosted migration or release authorization.


## Integration authorization · 22 October 2026 ·15553
Nastia reviewed the actual Android packet15539–15543 and explicitly requested
“check for conflicts, commit and merge to main”. This supersedes the pending
visual/integration authorization above for this invitation slice only. No hosted
migration, service deployment, update notice or tester distribution is authorized.
Fetched origin/main617639c equals the reviewed candidate base: no textual merge
conflict or intervening main changes. All reviewed source hashes match the final
V16 manifest. Historical exploratory tests/captures remain in the retained checkout;
only final V16 native acceptance and its QA entry are promoted. Manual physical
phone/iOS/hosted acceptance remains open; the launch tracker stays unchecked.


## Integrated revision verification ·15553 ·22 October2026
Source commit b7a7fe3 fast-forward integrated into local main without conflicts.
Fresh full client suite1056 passed/17 environment skips;211 backend checks passed;
analysis,394-file formatting and shell syntax checks clean. Retained clean-reset
proof covers the identical123-migration source; current local ledger exactly
matches123 committed migrations. SQL invitation/privacy suite passes in rollback.
First replay encountered an existing local Alice/Bob fixture; retry clears only
QA chats inside the same transaction and rolls everything back, no retained data
reset. Initial CLI status used the default project name; read-only status via
the isolated task project recovered existing local credentials, no service change.
Installed Android5560 replays integrated b7a7fe3: search/selection/Clear/system
Back, Copy/native Share and return pass; only Bob receives the invitation, Carol
does not, membership stays1. Native log ends All tests passed. Original delivered
real-touch visual packet remains the visual evidence; automated replay captures
are diagnostic, not a new parity claim. No signed release or distribution created.
Hosted migration/deployment, Firebase, update notices, physical-device/iOS and
manual launch acceptance remain separate; tracker stays unchecked.


## Group rollout15570 ·22 October ·in progress
All CI gates for main44874f4 pass. Signed test38 distributed to the same9 existing
Android testers after exact notification approval; staging123rd migration/source
hash/RLS/realtime/anonymous denial verified and test notice38 active.4 Android
group journeys pass. iPhone invitation/ownership pass; lifecycle reveals a disposed
caller lookup in confirmation Cancel. One-line same-visual fix has red/green
regression,7 focused passes and1057 full-suite passes/17 skips; corrected Android
and iOS lifecycle plus all5 iOS native journeys pass. Independent iOS visual
capture is pending. Nastia will test on two Android phones. Test38 predates
that correction; final candidate39 pending. Physical phone acceptance, exact
production scope and iOS delivery remain open. No production mutation or manual
roadmap completion. QA docs/qa/2026-10-22-group-rollout/README.md.


## Group rollout15570 · Android39 delivered / acceptance pending
Integrated application source80d45b2 is synchronized with remote main. The exact
source passes1057 client checks/17 environment skips, analysis/formatting and all
GitHub gates in39814371399. A failed disposable Supabase reset (unhealthy services)
was diagnosed from logs; failed-job-only retry passed. No app/backend source
changed for that retry. Signed Blab-test39, unchanged signer, was uploaded and
distributed to the same9 existing testers after its exact final notification was
approved. Reopened Firebase release14dci7hjf01h0 proves the exact audience.
Staging test/android notice39 is active; anonymous readback proves other3 rows
unchanged. Signed38→39 retention preserves German/install identity for test and
Spanish/install identity for regular on signed-out emulator baselines only.
Nastia has two Android phones and received the installation/acceptance checklist;
physical results are pending, so manual launch checkboxes remain open.
Regular Android39 and both signed iOS39 packages are prepared, not distributed.
iOS functional journeys pass but native visual frames inconsistently omit content
even with ordinary WidgetsBinding and a fresh iPhone16 simulator. Temporary renderer
experiments did not resolve it and were reverted; no renderer workaround promoted.
No physical iPhone is connected to independently settle the rendering discrepancy,
so iOS delivery remains held. Production is unchanged; exact18-migration/one-worker
rollout still requires separate approval after phone acceptance. No public stores.
Release receipts preserve source/hash/package/signing/CI/audience/notice states.


## BLA29 ·orange-arrow notification implementation ·24 October2026 ·in progress

Design approved15856/15857, initials scope chosen15866. Worktree based0944b43;
Android native conversation/initials candidate compiles and passes39 focused
checks/analysis. Long-lived shortcuts verified valid by OS. Collapsed/expanded
native local-fixture screenshots inspected and delivered15875/15876; they are not
live push proof. Native badge is system-tinted, not the Paper orange fill; await
actual visual review. Android arrow artwork reused from separate launcher
candidate without claiming its approval. iOS assets untouched.
Photo selection recorded separately; no new chooser silently added.

Full client suite passes1072 checks/17 environment-gated skips. Backend payload/legacy OS-rendering, Stream background
and cold receipt, privacy lifecycle, real taps, cache-miss groups, iOS capability/
extension/device verification remain before completion. No main integration or
release. QA docs/qa/2026-10-24-notification-arrow-photos.


BLA29 colour correction: native API36 full-colour-vs-accent probe passes; exact
orange/ink artwork is not preserved in this native small-icon badge. Orange
contrast-adjusted arrow is available; supplied bitmap becomes solid dot. Actual
probe screenshot inspected/delivered15883. Await product choice before adopting
the different native appearance. No visual approval, integration or release.

BLA29 correction15909: exact orange/ink SVG required; orange-accent substitute
rejected/unapproved. Native custom-content proof now preserves artwork in direct/
group initial-avatar notifications and private generic notification. Actual light
and expanded/dark captures inspected;06/08 delivered15915/15916. Native fixture
passes and analysis clean. Header/status icon and system auto-group summary still
OS-owned/tinted; custom proof differs from MessagingStyle and does not retain its
conversation-specific controls. Normal incoming push not switched to diagnostic
method. Await actual visual review before choosing production presentation.
Native/iOS/background/tap/device and final integration gates remain open.

BLA29 circle revision15948: prior custom layout acceptable; requested circular
notification artwork. Only outer mask changed, supplied original retained;
all ink pixels preserved at same coordinates and orange unchanged. Launcher
artwork untouched by circle change. Android native circle review in progress;
not a main integration or delivery approval.
Circle native fixture now passes; final actual screenshot09 inspected and delivered
for review. Shape correction done in candidate, not integrated or released.

Build15954: circle screenshot15950 approved for both Android app variants.
Normal production notification rendering integrated with privacy/account guards,
read-cancellation tags and local tap events. Native direct/group/private rendering
and warm taps pass for both package IDs. 1078 client tests pass/17 gated skips;
256 backend checks/9 steps pass; analyzer clean. Signed40 candidates building.
Backend opt-in prepared only, not deployed; no distribution/main integration.

Both signed Android40 candidates now built, package/version/signature verified,
installed and real-main onboarding opened on owned offline API36 emulator.
Native notification layouts and warm taps verified for both package IDs.
Artifacts and receipt in parent releases/20261024-circular-notifications40/.
Not integrated into main, distributed, or remotely activated; backend opt-in
requires remaining full rebuild/live-receipt/integrated-main release gates.


## Circular notifications ·26 October2026 ·approved integration

Owner approved actual Android screenshots10/11 and requested commit/main/deploy.
Fresh integration worktree based on fetched0944b43 preserves the original branch
and untracked early-opening parity evidence. Unrelated launcher artwork AND
launcher-generation configuration excluded. Final full client1078 pass/17 skipped,
backend256 pass/9 steps, analysis clean. Full disposable Supabase schema124
migrations and seed replayed; ledger exactly matches source; all19 SQL suites pass.
Full-stack startup had unhealthy ancillary services; database-only recovery starts.
Native rebuild is blocked by disk exhaustion and subsequent Gradle cache error;
only this task's disposable build output removed to recover2GiB. Existing signed
public/test40 installs preserved; emulator stopped. No integrated signed artifact,
hosted rollout, Firebase distribution, or notice activation claimed. Production
requires exact scope approval before any hosted mutation or distribution.

### iOS notification approval16186 ·partial integration only ·26 October2026
- Owner approved local compact/expanded40–45. Full reviewed source preserved on
  feat/ios-notifications-20261026 at f3fcb7c, NOT merged as live notifications.
- Main accepts only approved iOS orange/ink AppIcon assets and scope documentation;
  production Dart, Runner signing/extension/communication runtime remain unchanged.
- Candidate1081 Flutter checks/17 skips and full analysis pass. Actual extension
  iphoneos build fails missing blab.nastia.ez.test.NotificationContent profile;
  no connected iPhone. DEBUG fixture is not production capability/NSE/account flow.
- Communication feature, APNs/account/tap verification and private distribution held.
  No TestFlight/App Store upload, backend/production/Android or notice change.

### Four-target icons/notifications16208 ·26 October2026 ← in progress
Approved production execution begins from current-main dedicated checkout. Android
launcher artwork now scoped without unrelated source; iOS real communication/NSE
and minimal original105-schema backend compatibility are separate bounded work.
No rollout or authenticated remote delivery completion claimed; four-target plan
and evidence index: ../releases/20261026-all-notifications-16208/README.md.
### iOS production communication16208 ·26 October2026 ·in progress
- Release-enabled account/epoch/privacy bridge, service extension, approved expanded renderer,
  foreground local delivery and versioned Dart capability integration implemented in dedicated
  feat/ios-production-16208 from origin/main b06925e. No main/backend/upload mutation.
- Apple API enabled parent App Groups and registered four extension IDs. Communication
  capability unsupported by API; existing parent profiles INVALID after capability change.
  Authorized Xcode provisioning attempt fails authentication/missing extension profile.
- Blocked: authenticated Developer portal/Xcode setup, six regenerated signing profiles,
  parent-owned backend capability rollout and physical-iPhone APNs/tap acceptance. Native
  source/type checks and client tests are not end-to-end completion. Existing40–45 approved
  renderer retained without intentional UI change. Receipt: docs/qa/2026-10-26-ios-production.

### Notification16208 source gates ·26 October2026
Real release iOS bridge/service/account fencing plus versioned privacy-safe backend
implemented; full1087 client/17 skips,258 backend/12steps,56 native assertions and
clean analysis pass. Exact original105+only2notification migrations and full125 replay;
five original and20 full SQL suites plus both-schema iOS privacy checks pass.
Source completion is not release completion. Apple authenticated provisioning and
physical-iPhone APNs/tap checks, signed Android live-auth/remote acceptance and exact
outgoing-copy approval still hold all4 deliveries and notice activation.

### Notification16208 ·source/backend execution checkpoint26October14:32
Main runtimeb4e9a78 synchronized. Notification-only production107/send-push10 and
staging125/send-push9 deployed/verified; old notices remain unchanged. Both signed
Android41 exact40→41 upgrades retain ES/DE and first-install identity; native arrow
launcher drawer14 inspected. Existing credentials reused; no user-chat DML.
Four-target distribution NOT complete: Apple authenticated capability/profile setup
and physical-iPhone APNs acceptance, Android live-auth/push/cold taps and outgoing
copy approval remain. First human action: sign into prepared Apple Developer tab.

### Learning-language heading16513 ·29 October2026 ← in progress
- Copy-only change to shared required/Settings learning-language sheet: I want to learn... (EN/DE/ES/UK). Covers direct/group chat entry and changing language; interface/known-language selectors unchanged. Selection, persistence and translation behavior unchanged.
- Dedicated current-main worktree fix/learn-heading-16513 at98f1927. Native screenshot review pending; no merge/release.

- 16513 verification: 60 focused checks and analysis pass; real Android emulator5588 renders both production sheet variants in an isolated preview. Screenshots01/02 inspected; title fits, selection/helper/CTA unchanged. Native capture passes; post-run CLI tried removing absent public package and warned, test-channel preview remained. Owner review pending; no integrated build/iOS/release claim.

Approval16523 (29Oct2026): screenshots accepted; explicit commit, main integration and coordinated Android/iOS Blab+Blab-test release authorized. Delivery in progress, no availability claim.

### BLA-36 mentions16544 ·29 October2026 ← in progress
- Ash approved design v1 implementation, superseding two-person approval wait. Dedicated feat/bla36-mentions from abc556d. No main integration or release.
- Identity-linked selections; current participants only. Latest user revision removes picker heading and all tag backgrounds: own tag brand-orange text, others grey. First word of saved display name used after stated assumption; picker retains full display name. Two actual Android synthetic-data previews delivered16549–16550. Visual feedback and owner manual acceptance pending; translation/persistence integration and live end-to-end verification unfinished. No merge/deploy/release.
- Preference mapping: existing independently resolved viewer Learning Language/history drives Practice, Primary Known Language drives Normal unknown-source and word help; understood Normal text and aids-off remain authored; Interface Language only UI. Stable mention labels are protected handles; ordinary-name transliteration and all mode/form/tone/correction rules remain unchanged.

- Nastia16553: picker names and mentions now regular weight (w400), including composer/authored/generated views; colour rules unchanged. Four focused mention tests pass. Fresh Android picker review pending; no integration/release.
- Android screenshot16553 blocked: test-channel debug packaging failed with No space left on device (175 MiB available). No fresh screenshot or native visual acceptance claimed; earlier screenshots show superseded bold weight.

- Nastia16560: all selected mentions now use brand-orange #F88C5A, regular weight, no background, independent of viewer. Composer, authored ranges and generated-token rendering share one colour. No @ indicator or preference/translation-policy change. Current-main base still abc556d; fresh Android review underway.

- Native outgoing Practice check16560 FAILED visual readability: #F88C5A mention ink equals existing #F88C5A outgoing bubble fill, making tags invisible (07-sender-orange-16560.png). Incoming/picker/composer inspected pass; full1091pass/17skip. Product decision needed: recommend dark brand-brown mention ink only on orange outgoing bubbles, retaining regular weight/no background. No release or visual-complete claim.

- Latest approved16581/16588: dark-brown body in both directions/modes, terracotta incoming mentions, brown underlined outgoing; regular weight/no backgrounds. Actual Android packet16583–16586 accepted by commit/deploy/main instruction16588. 1093 Flutter tests pass/17skip, 214 backend tests pass, eight SQL admission checks pass. Full migration rebuild/live verification pending; local Docker ping times out. Integration and deployment authorized, not yet done.

### Mention picker overlay16599 / resume16617 ·29 October2026 ← in progress
- Dedicated worktree from integrated main388c71c. Suggestions now anchor above the composer without taking timeline layout space. Existing colours, typography, filtering and identity selection unchanged; no translation/preference change.
- 56 focused checks passed; resumed static analysis clean. Earlier Android attempt failed for lack of disk space; resume found21GiB available, no cleanup/deletion needed. Resumed50 targeted checks pass; Android keyboard-open before/overlay/selection captures inspected. Names cover the bubble without moving the date/composer; selection restores the bubble in its original position and retains keyboard. Synthetic-data native preview, not live-backend or iOS proof. Awaiting visual review; no approval, merge or release of this follow-up.

-16630 visual/workflow approval;16633 explicitly authorizes commit, main integration and deployment. Full1095 tests pass/17 environment skips; clean analysis. Four-target release preparation follows integrated revision; no backend change needed.

### BLA-13 five languages16713 ·29 October2026 ← in progress
- Approved: Korean, Finnish, Polish, Danish, Marathi and Marathi native/English-letters reading preference. Current-main dedicated branch; no picker redesign, existing form-correction policy unchanged.
- Done when: all five selectors/persistence/translation/word-help/audio journeys verified on Android and iOS, screenshots reviewed, current release gates satisfied.
- Candidate: registries, localized names/timeline labels, speech locales, Hangul admission, Polish/Marathi form audit, Marathi reading presentation and database allowlists. Existing interface locales, history, grants/RLS preserved.
- Initial checks: focused Flutter21 pass; existing translator187 pass; SQL fixture verifies admission, unchanged UI locales, permissions and existing rows. Full/native/live checks pending. No merge, deployment or release.

- BLA-13 verification16713: full1098pass/17skip, then6 audio/registry checks; translator190pass and SQL fixture (including actual source normalization) pass. Both native selector/settings journeys pass; iOS all-five text + Marathi script rendering pass. Android voices5/5, iOS4/5 (Marathi unavailable); physical-device audio and hosted persistence/history remain gates. Screenshots16744/16765 sent; no visual approval, integration or release. Build-only config restored.

- BLA-13 approval16774; commit/merge/deploy authorized16781. Combined release with approved held overlay; clean-schema CI and persistence checks in progress. Physical-phone Marathi speech unverified, no rollout completion claim.

### BLA-17 approved integration16778 ·29 October2026 ·delivered in coordinated45
- Approved tap/anchored panels and immediate composer deselection reconciled onto877fe8c with newer mention identities and picker overlay preserved. Source gates1110 passed/17 skipped and isolated CI40922822268 all3 jobs pass. Approved scoped dc4939c fast-forwarded/pushed to main; integrated Android composer/four inventories/real finite scroll verified. Both signed Android46 artifacts prepared locally; test33->46 same-cert update retains4 preference hashes/German welcome. No tracker checkbox completion, uploads/distribution, notices or tester sends. See docs/qa/2026-10-29-bla17-integration/README.md.


> **BLA17 latest-main follow-up16778:** signed Android47/current main f0806bf and refreshed native composer/finite-scroll verified. Final documentation held on integration branch because latest combined backend CI40928314274 is blocked before database creation by external registry data/rate limits. No further main promotion or distribution; original BLA17 dc4939c was already integrated after its all-green CI.

- BLA-13 release16781: visuals16774 approved; merged f0806bf, backend migration+translate-message/prepare-message-jobs deployed to staging and production with source/hash/language readback. Clean-schema/backend CI40925113532 and integrated Quality pass; signed Android45 (both flavors, exact update retention) and signed iOS45 parent+extensions prepared. NOT uploaded/distributed: current main includes explicitly-held BLA-17 panels; combined-scope/exact tester-copy approval pending. Staging broader manifest also lacks existing Stream keys; not silently configured. Notices stay43; physical-iPhone Marathi audio unverified. QA docs/qa/16713/README.md and shared releases/20261029-languages-16781.

> **Coordinated release16819:** combined rollout authorized; tester copy approved16830. Exclusive four-target lease acquired; current automated/backend/security/signed-update gates in progress. Historical holds above superseded for this scope. No tracker completion inferred.

> **Release16819 readiness:**1114 Flutter passes/17skips,217 Deno passes, analysis clean. Backend retry40928314274 now succeeds; production and staging manifest parity pass. Verified dedicated staging Stream app1733115 credentials restored to their explicitly bound staging project only; no review/production substitution. Four client deliveries remain pending.

## Coordinated version45 completion ·16819/16822 ·29 October2026
Supersedes historical blocked/held preparation states above. Combined owner16822 delivered both Android apps through existing Firebase audiences and both iOS apps through existing TestFlight groups from exact source f0806bf4d37d9d818156a2247a3feebb70469a17. Approved BLA17/composer dc4939c is an ancestor; affb141 changes documentation only, not runtime source. All four artifact bytes match original45 manifests. Firebase public1eedpvi5d082g (2 existing testers), test7hip4b4gp5ato (12); download-back hashes match. Apple public45 VALID/IN_BETA_TESTING for existing internal group; test45 VALID/IN_BETA_TESTING for existing internal and external groups. No audience expansion.
Backend retry40928314274 succeeds; local1114 Flutter passes/17skips,217 Deno passes, analysis clean. Both backend manifests pass. Intended protected staging Stream app1733115 credentials were authenticated/read-only verified and consumed to restore only their explicitly bound staging project; no review/production credential substitution or values logged.
Combined owner verified all4 applicable update-notice rows43→45, destinations/unrelated rows unchanged;5 focused notice checks pass. Receipts: shared releases/20261029-combined-16822/android-delivery-receipt.json, ios-delivery-receipt.json, staging-notices-after.json, production-notices-after.json, update-notice-final.log. Release availability is not physical-device installation acceptance; physical-iPhone Marathi voice remains unverified. No tracker checkbox completion inferred.
16819 uploaded/distributed/notified NOTHING for48 and changed no notices. Local48 artifacts preserved, iOS preparation stopped and build-only signing restored. Duplicate release work stopped;45 is canonical delivered batch.

## Invented mentions ·17217/17234 ·2 November2026 ·backend delivered
Explicit approval17234: conflict review passed, b7c5983 committed/merged/pushed to main, exact translate-message + prepare-message-jobs deployed to staging then production. 224 backend tests and clean integration CI41459086414 pass. Live staging 4-message/two-viewer matrix (8 outputs) plus stable repeat cache reads passes; temporary fixtures removed. Both deployment manifests pass; 17 downloaded source files per environment match. Production50 sampled historical rows unchanged and both unauthorized endpoints401. No schema/client release, historical repair or manual-device checkbox. Evidence: docs/qa/2026-11-02-invented-mentions/README.md.

- 2026-11-02 ·17542 — Continued explicit-form/name-fidelity candidate from current main, completed full and Android fixture verification, repaired chooser locale labels/wrapping, delivered review packet; mixed-language quality and live backend remain blocked. No completion checkbox inferred.

## BLA-38 · Android redundant notification icon ·3 November2026 ← in progress

Source diagnosis complete on current-main worktree. Extra leading icon is Android-owned decoration around custom content, not a duplicate XML element. Nastia17674 approves exploring native conversation presentation with system-styled badge. Android candidate implemented; 31 focused notification/privacy/routing checks,1204 full Flutter tests (17 environment skips),243 backend checks and analysis pass. Fresh native review is pending device handoff; both reusable devices remain claimed and untouched. No visual acceptance, integration or release claim. Evidence: docs/qa/2026-11-03-bla38/README.md.

17702 continuation: native API36 direct/group/private light/dark shade inspected and sample screenshots17710–17712 delivered. All3 native warm taps preserve receiver/chat identity; authenticated chat navigation/remote push not established. Third reusable shared emulator used under parallel-QA exception; prior reserved devices untouched. Await visual review, no merge/release. See BLA38 QA record.

17733: Nastia approves the delivered native notification style and implementation. Same-source31 presentation/state +11 router/session checks pass; approved source prepared for integration. Signed-in native chat opening remains unverified; no release claim.
### BLA-31 retention16789/16797 ·29 October ← in progress
- Partial source candidate: tombstone, history/send fences, Stream/UI/cache/locales. Full1096pass/17skip, final16focused/5Deno, analysis clean. Docker10s timeout blocks SQL runtime. Private-row/group-author/in-flight review and real Android+iOS gates remain. No merge/release. See docs/qa/2026-10-29-bla31/IMPLEMENTATION.md.

- Correction17198 (2Nov): same-state Normal/Practice ready/pending incoming/outgoing history styles unchanged by deletion;33focused pass, scoped analysis clean. Prior pale screenshot is unresolved Practice rendering with missing local Edge404, not deletion-disabled styling. No app-style change. Fresh native/media parity blocked below2.5GiB disk floor; cleanup awaits explicit approval. See docs/qa/2026-10-29-bla31/APPEARANCE-17198.md.

- Resume17479 (2Nov): cleanup completed externally; disk recovered. Existing5586 exclusively reserved/reused,5584 untouched. Fresh native four-case history parity plus Settings confirmation/injected-failure retry pass;11 actual screenshots inspected.35 focused client checks and20 mocked/static provider checks pass, including three interrupted provider stages. No application behavior changed. Main-entry isolated local debug candidate built, installed-r and Welcome inspected (artifact/hash in FINAL-17479.md). Full suite remains incomplete: serial rerun proactively stopped at3GiB headroom; subsequent shared-host free space2.2GiB. No further work/cleanup; device/claim released. Actual self-delete/recipient lifecycle remains blocked by Docker CLI/socket timeouts and isolated HTTP18431 unavailable; no engine restart attempted. Required PRD password confirmation conflicts with existing credential-free page/tests; owner/source reconciliation required before changing that behavior. No full-six acceptance, iOS, provider integration, merge or release.

- Decision17520 (2Nov): Nastia explicitly selects confirmation-only deletion/no password or reauthentication. PRD US-035 reconciled and technical decision recorded; former password conflict above resolved. Existing shared dialog, section container, actions and retained-chat notice reused unchanged. Added only confirmation/in-flight duplicate-submit guards and regression.14 focused confirmation/identity/history checks pass; matching existing native screenshots re-inspected (visual proof only; guard not rebuilt natively). No new build/cleanup/device activity. Backend/isolated Stream/iOS/full-gate limits remain; see docs/qa/2026-10-29-bla31/DECISION-17520.md.

### BLA-41 ·17867 ·4 November2026 ← in progress
- Scope: long-press menus, first Translate action/icon, persistent muted inline translation toggle, stable downward expansion on both platforms.
- Done when: focused/full checks pass; actual Android/iOS journey and motion captured, inspected and explicitly approved. No main integration or release before approval.
- QA: docs/qa/2026-11-04-bla41/README.md. Implementation complete;1252 Flutter pass/17skip,243 policy pass, clean analysis. Android2 native journeys pass, screenshots/video delivered17902/17903. iOS native verification running; visual approval/integration/release pending.

- BLA41 preview refinement: overall Android preview accepted, larger/closer shared notices requested.54focused checks + clean analysis after14px/closer-gap update. Initial iOS2native flows passed; independent UIKit probe confirms simulator-wide missing emoji. Updated iOS capture paused at~354MiBfree (no cleanup); Android revised proof underway. No merge/release; revised styling awaits visual review.

- BLA41 revised Android evidence17929/17930 delivered:2UI journeys pass; notice assertions pass, screenshot-helper failure recovered via actual adb capture (helper corrected, rerun pending).54focused/style analysis clean. Revised visual approval pending. Updated iOS recheck blocked by host disk; initialiOSflow passed, emoji visual blocked by native simulator font fault. Devices released/no merge/release.


BLA-41 colour refinement · Nastia17954 ·4 November2026: Show/Hide translation now uses the existing theme primary action/accent colour instead of textMuted. This supersedes the muted-toggle requirement only. Preserve14px typography, spacing and alignment; retry errors remain red and informational notices retain their muted styling. Source changed; fresh Android/iOS visual verification is blocked by host storage (306MiB free). Earlier screenshots do not prove this colour revision. No merge/release.

- Continuation18001: storage recovered; current-orange Android3native scenarios and6focused cases pass. Current inspected screenshots18019/18021/18022 and motion18023 delivered; actual review pending. Shared5588 released preserving data. First resumed iOS stale-app fallback rejected; corrected fresh synthetic-only ios-v4 verification underway. No merge/release/cleanup.


BLA-41 quieter colour revision · Nastia screenshot feedback during18001 continuation,4 November2026: orange attracts too much attention; use message-colour or an existing kit brown. Selected BlabColors.warmInk (#46281C), softer than bubbleInk (#231208), preserving stronger legibility than warmMuted. Show/Hide only; keep14px/medium weight/2px gap, red retries and muted non-action notices. This supersedes orange17954; new native previews require review.


Final continuation18001: warm-brown (#46281C) candidate verified on Android android-v4 and iOS ios-v5; all3native scenarios pass on each. Inspected expanded/hidden/shared-notice screenshots and recorded motion. Android screenshot18034/video18036 and iOS screenshot18039 delivered. Analysis clean;6focused controller/flow checks passed before colour-only refinement; no repeated full-suite claim. Old orange ios-v4 also passed but is superseded. iOS reaction emoji still missing (independent UIKit/simulator fault previously confirmed); complete reaction visual acceptance remains blocked, not silently waived. Synthetic UI/gesture evidence, not live-provider/physical-device verification. Temporary Android/native-validator overrides restored with zero platform/validator diff. Owned5588 and B15A31DB stopped, leases released, existing data preserved. No cleanup, commit, push, merge, release or backend change. Await revised visual review.


BLA41 delivery18045/18075 ·5 November2026: Nastia approved reviewed brown screenshots/workflow and requested commit/merge/deploy. Feature f6bd4f4 reconciled conflict-free with currentmain and integrated/pushed5f80ff4. Candidate41859957714 and main41862475107 CI completed success;1252clientpass/17skip,245backendpass; integratedAndroid3nativeflows pass. Scoped approved oldbuild/ios cache cleanup recovered3,449,360,384bytes without source/status changes. Signed Blab-test Android56 delivered to exact13existingtesters; native51→56 replacement retained5preferencehashes/firstInstallTime/signature and GermanWelcome; admin downloadback checksum matched. Stagingtest/androidnotice56 active,4focusednoticechecks pass. iOS57signed/exported with3identities/signature verified and uploaded; Apple processing pending, not yet available. Production/public channels unchanged; physical-device/live signed-in journey not claimed. Receipts ../releases/20261104-bla41-18045/.

BLA41 delivery FINAL18075: Apple57 VALID/reviewAPPROVED; internal+external IN_BETA_TESTING and assigned unchanged1internal/16external testers. ExportedIPA SHA256670ea946f3fb3280e26442f51726043c7702eb1a77c8536db102d8bd65db34f9. Stagingtest/iOSnotice53→57 only; Android56 and publicrows preserved. Both requested test-platform updates available; no public-store/production rollout or physicalinstallation claim. Receipt ../releases/20261104-bla41-18045/receipt.json.


## BLA-43 link gesture slice — [ ] integration verification in progress
- Scope: tap URL to browser, URL hold to existing floating actions, non-link hold to independent message/reactions. Refined18395 to existing measured bubble-relative placement,8px gap and viewport/keyboard avoidance.
- Verified candidate:1296 client pass/17 environment skips;58 focused gesture/geometry cases; analysis/diff clean; Android+iOS native8-case matrices pass with synthetic injected services. Actual earlier Chrome/Safari handoffs passed; no repeat broad investigation. Native fixtures do not establish live authenticated/provider or signed-update retention.
- Approval: Nastia18499 accepts actual18395 visuals/journey; Nastia18502 authorizes conflict check, scoped commit and main integration, using delegated approval17829. No tester/store distribution in this step.
- Done when: latest-main integration and required integrated Android checks pass; distribution remains a separate gate. Evidence: docs/qa/2026-11-07-bla43/integration-18502.md, shared queue/checkpoint and Linear.
- Changelog7Nov: added gesture/geometry coverage, verified both native candidates, recorded Nastia approvals and began approved integration.



### BLA-42 address actions ·18832 ·completed10 November2026
- Scope: conservative inline address recognition, exact-address Copy / Google Maps search in the approved existing anchored link popup; whole-message Copy/reactions/URL gestures preserved.
- Done when: regressions/full integrated gates, real Android+iOS journeys, inspected screenshots/motion and explicit visual approval pass; authorized existing private delivery separately verified.
- Status: approved18969 popup preserved; Nastia19078 release authority continued19158. Integrated runtime4e31d72 passes full main CI42780425961 and both real local-account native journeys. Signed1.0.0(110) is available on all four existing Firebase/TestFlight targets, including approved external test beta; unchanged audiences and downloaded APK byte hashes verified. Four matching notices110 pass anonymous readback and actual client eligibility checks. Physical-device, signed-in-history retention and live-provider quality are not claimed.
- Initial storage history: initial28 focused checks passed; headroom fell6.2GiB→653MiB; approved inactive BLA28 compiler/intermediate cleanup stopped when a preservation guard found concurrent evidence. Those historical blockers were resolved without deleting user data or review evidence.
- Changelog9Nov: registered approved BLA42 journey and implementation without changing translation policy.

BLA-42 revision Nastia18969 ·9 November2026: bottom-sheet presentation rejected. Address tap now reuses showMessageLinkMenu and its exact AnchoredMessagePanels card, destination styling, Open-then-Copy action rows, measured bubble/viewport placement, transparent barrier, dismissal and focus behavior. Address-specific exact text, Open in Google Maps and Copy address retained; address hold still belongs to parent message selection. URL tap/hold behavior unchanged. Previous sheet evidence superseded, not approved. New native review remains required; no commit/merge/release.
## BLA-28 mixed-language and genuine-correction slice — approved integration18965
- Approved Nastia18771 visuals;18965 scoped commit/main merge, no release. Exact original and beautiful recorded provider/backend/widget checks pass; whole-message none preservation, source-only correction provenance, target anchors, spacing/equal size and deterministic trim preserved.
- Current-main a5d2e46 reconciles without textual conflict. Other dirty worktrees and main artifacts preserved. No model/deadline/explanation-policy change, history backfill, new paid request or hosted deployment.
- Done when: integrated automated/clean migration/RLS gates pass and main ancestry is synchronized; integrated Android recorded-response verification separately recorded, not inferred from unit tests.

- Integration gate disposition:277backend PASS;134canonical migration ledger exact;8real SQL/RLS suites PASS;analysis/format/shell clean;complete Flutter1334pass/36skip plus2temporary-QA-config failures, both cleared in17-test restored-config rerun. Native QA APK compiles; existing emulator stalled, native acceptance remains OPEN. No release.


## BLA-39 main-only integration19161 ·10 November2026
- Nastia19097 accepted reviewed correction19075;19161 explicitly requests main code integration now and defers further staging. Minimal forward migration revokes inherited anonymous EXECUTE on update_my_avatar(text,uuid), leaving authenticated/service grants and applied00001 unchanged. Real PostgreSQL inherited-default-grant regression fails before and passes after; anonymous is denied at function permission boundary. Canonical replay and integrated checks pending.
- No UX changes; approved727ec6e/dab4f13 preserved. Prior staging135ledger/cleanup11+8 remains deployed; new hardening is code only. No production/staging mutations, uploads or distribution authorized this pass. Google human first/returning consent, physical camera and latest authenticated hosted acceptance remain explicit release-only gates, not passed.
- Main integration coordination: BLA42/request19158 currently owns shared integration lock; isolated code work proceeds without stealing it.

BLA-42 approval Nastia19078 ·9 November2026: reviewed18969 anchored popup accepted unchanged; tentative direct-Maps tap19060 superseded. Scoped commit/push/main integration and existing private Android+iOS Blab/Blab-test distribution authorized, subject to current-main automated/native/security/environment-parity gates. No backend/schema/history rollout or audience expansion.

BLA-42 continuation19158 ·10November: yesterday hosted-migration blocker superseded by actual deployment/production manifest PASS; staging exact approved135-ledger superset separately verified read-only. Clean134-migration local rebuild and10SQL/RLS suites PASS; exact7be57b4 CI all3PASS. Real-account native check exposed parent double-tap swallowing address tap; focused RED→GREEN arbitration-only repair preserves approved18969 popup. Full/native reruns in progress; no main merge/distribution yet.

BLA42 19158 native gate: BOTH real local-account journeys PASS, actual composer reply+exact clipboards+Maps/Safari handoff, inspected stills/motion; repaired-source full CI42778201153 all3PASS. Approved popup byte-identical; final harness readiness-only changes. Main integration authorized19078 now proceeding; signed private four-target delivery remains pending, not Done.

BLA39 continuation19165/19173: private release additionally authorized; fresh designated Google login share verified usable and expected browser session authenticated, not native proof. BLA42 handoff confirmed10:54, latest80878ad preserved in reconciliation. Forward permission migration remains undeployed; no production/furtherstaging writes. Integrated checks and signed111+ Android verification in progress; personal account/data preserved.


### BLA39 integrated19165 ·10 November2026 ·private release held
- Approved19097 implementation plus minimal permission hardening merged/synchronized main21532c7 after candidateCI42796197535 all3PASS. Latest80878ad/BLA42 behavior preserved; only additive localization/progress conflicts, generated outputs regenerated. Local1369PASS/36skip,277backend+7avatar contracts,analysis/formatPASS. EarlierCI42794846167 failed only Mac-specific icon-review font; portable regression21532c7 repaired it without app visual changes.
- Fresh integrated ordinary signedBlab-test111 SHA25646acc723b97e6da67629b84c00c188c759c6889d5522eb87985d5b46cc1eb295 updates110 in place,same existing certificate/originalfirstInstall and inspectedSpanishwelcome/ESretained. No authenticatedphotojourney or signed-inhistory claim. Main-push CI42798234850 still running at checkpoint; candidate exactsame source allgreen.
- Genuine ordinary-app Google flow reaches password entry; designated personal identity correctly recognized. Freshshare valid/existingbrowser authenticated, but secure Copy/nativePaste did not populate password; no secret extracted or password submitted. Private human credential entry needed, then realfirst/returning acceptance without revoke/reset/customphotooverwrite. No first-time account or consent claim.
- Actual read-onlyreleaseverifiersFAIL:staging lacks only20261110000000 permission hardening;production lacks20261107000001 photo schema+20261110000000. Current19161 excludes these hostedwrites;release19165 does not silently override. No production/furtherstaging mutation,no upload/testerdistribution/notice. Existing4signed109 remain nonintegratedcandidates;new111 AndroidTEST only prepared,not allfour/iOScompletion. Physicalcamera/latesthostedauth remain open. See ../qa-artifacts/bla39-main19161 receipts and shared pendingqueue.


## BLA-47 long-message timeout ·9 November2026 ← in progress
- Exact staging message matched: 1,285 characters, two viewer jobs terminal after four provider_timeout attempts, no saved translations. One local same-text/target probe with a 60-second deadline also timed out; no history context replay or hosted mutations.
- Earlier sentence-first proposal is not approved and not implemented. Owner19332 requested controlled root-cause experiments without experience changes; current local candidate repairs timeout ownership and explicit Retry, not released.
- Changelog9Nov: diagnosed BLA-47; preserved existing results and prepared bounded sentence-first recovery proposal.

- BLA47 11Nov request19332: existing branch fast-forwarded to91237e6 after byte-preserving backup of prior notes. Local direct65s provider/token renewal/shared80s generation/90s invocation candidate; group20s unchanged. Exact incident verified direct. Canonical136database delayed52s background replay and60Flutter acceptance tests passed; prior evidence retained under safe-candidate-19332 and acceptance-19332.
- BLA47 manual Retry19332: forward137migration routes failed direct Retry durably, preserving accepted cache/quota/viewer isolation. Actual authenticated endpoint+worker+canonicalSQL recorded52s replay PASS;289backend/60FlutterPASS,137cleanrebuild+SQLredgreenPASS. Cached-provenance response crash fixed. Native5554 simulated short-message Retry UI packet PASS/inspected; NOT ordinary connected52s long-message/iOS acceptance. No hostedwrites/paidcalls/merge/release. Evidence qa-artifacts/bla47/manual-retry-19332/REPORT.md.
- BLA47 independent review19332: Normal/known-language durable lookup gap repaired via exact prepared-package output lanes. Canonical completion Normalen/Practicede distinct-target regression red-to-green; no extraquota/provider call, other viewer preserved. Final137clean replay PASS; final52s endpoint replay52447ms/7renewals/one substitutedcall/final200.

- BLA47 request19332 connected-local acceptance: Android5554+iOS B9A0B7D0 actual ChatScreen/Auth/canonical137DB/current handler+worker recorded52s Retry recovery PASS,mode/cache/original/preferences preserved;10screenshots+2videos inspected. qa-artifacts/bla47/native-connected-19332/REPORT.md. No live-provider/hosted/physical acceptance,merge/release;owner review pending. <!-- project: github.com/aswinckr/clawdbot -->
- BLA47 review19433: boxed emojis reproduced outside Blab in native UIKit on sole iOS26.3.1 simulator; original/provider/localDB Unicode retained. Exact documented Apple runtime bug fixed26.4+, no fixed runtime installed. Separate variation-selector span splitting repaired with grapheme tokenizer;78focusedtestsPASS,Androidconnected52sReplayPASS. iOS emoji visual acceptance HELD pending compatible simulator/physical verification; no font substitution/machine upgrade/paidcall/hostedwrite/merge/release. Report qa-artifacts/bla47/emoji-19433/REPORT.md. <!-- project: github.com/aswinckr/clawdbot -->
- BLA52 review19609: corrected original/translation bottom-gap drift with explicit end alignment; baseline four geometry regressions fail, corrected four pass. Android isolated native four cases/16 stable samples PASS; full1378PASS/36skip, analysis clean. Long toggle gap12 logical pixels in both states; fixture-services boundary, iOS unverified, review pending. Evidence qa-artifacts/bla52-native19609/REPORT.md. No merge/release.
- BLA47 Nastia19446 explicitly requests conflict check, commit, deployment and main integration after reviewed recovery/emoji limitation. Current main91237e6 matches candidate base: no textual conflicts. Fresh137-migration clean rebuild/ledger and11canonicalSQL suites PASS;289backend,1376FlutterPASS/36environment skips,analysis/format/shell/entrypoint checks PASS. CI now includes direct_retry_recovery.sql. Independent static safety review found no blocker. Raw provider/incident/native fixture infrastructure remains excluded. Exact new production migration+two-function/app-target approval remains required by production gate; no production rollout inferred from broad deploy. iOS simulator emoji limitation disclosed,not visualPASS. <!-- project: github.com/aswinckr/clawdbot -->

## BLA-46 symmetric send arrow ·Nastia19571 ·13 November2026
- Approved design/build only: exact upright mirrored SVG in a chat-only asset, 24px in the existing shared send button. Direct44/group48 targets, white icon, fills, Practice shadow, tooltip/callback/enable policy unchanged. No other icon consumer changed. <!-- project: github.com/aswinckr/clawdbot -->
- Implementation remains uncommitted for visual review. Native verification is blocked by the shared BLA52 install-preservation incident recorded in automation/state/checkpoints/BLA-52.json: Android108 was auto-uninstalled by another task after downgrade rejection; iOS install state is unresolved. Do not install, reset or claim affected devices before owner-coordinated reconciliation. No native screenshot or full-journey acceptance claimed. Web preview also withheld because this request explicitly forbids deployment. No merge/push/distribution/backend change. <!-- project: github.com/aswinckr/clawdbot -->
- Follow-up19571: livePaper DO9-0 exact geometry verified; two inspected real Flutter component packets (8states, NOTnative) in media/bla46-19571. Unaffected B9A0B7D0 identity/terminal owner verified, booted under atomic own lease without reset; no Blab app installed. iOS114 compile stopped safely as available host disk fell5.4GiB→~0.76GiB from3.2GiB generated SPM sources; no runnable app/install/nativeproof. Owned simulator shut down/data retained. Native acceptance now concretely needs safe disk headroom plus preserve-safe manual install; affected5554/614 remain untouched. Full1385PASS/36skip, focused13PASS, component2PASS. <!-- project: github.com/aswinckr/clawdbot -->
- BLA46 Nastia19590 approves opaque disabled/no shadow;19592 separately authorizes regenerable cache cleanup. Direct opaque FFB5A7A0 verified by FlutteralphaBlend rounding (not approximate9F);groupFFB3A69D unchanged;shadow now canSend&&Practice&&!group. Exact24SVG/44/48/callbacks/enabled styling preserved. Focused14+component2PASS,analysisclean. New inspected NOTNATIVE packet media/bla46-19590 supersedes19571 direct. <!-- project: github.com/aswinckr/clawdbot -->
- Both native8state packets inspected media/bla46-19590/{android115,ios115}; actualChatScreen deterministiclocalservice/cache fixtures, not hosted/provider/physical acceptance. Android shared3 actualsigned113→115-r/certmatch/firstInstall2026-11-03 16:30:48 retained;17s4cases/8shotsPASS. iOS115 nativeimagesPASS visually for icon, runner firsttest semanticsHandle failure retained/NOTfullnativePASS. Both own devices shutdown/dataretained;incident5554/614 untouched. Cachecleanup manifest observedstep8.62GB, only verified inactive intermediates/ownSPM;no products/code/config/credentials/evidence/deviceData deletion. Uncommitted/reviewpending/no merge-push-release-deploy. <!-- project: github.com/aswinckr/clawdbot -->
- BLA46 final19590/19592: full1386PASS/36skip(141s),analysisclean3.6s,format4files0changes,diffclean. Candidate remains uncommitted; latest16native+2component images inspected; iOSsemanticsrunner limitation explicit. All ownclaimsreleased;report+receipt ../qa-artifacts/bla46-19590. <!-- project: github.com/aswinckr/clawdbot -->
- BLA46 iOS115followup: freshB9exclusivelease/identity/headroom;installedApp.frameworkSHA256ee93a5b0... matchesretained115. NObuild/install/sourcechange. Two16s4case+teardownPASS;secondattacheddriverexit0/Alltestspassed,8refreshedscreenshotsinspected media/bla46-ios-followup. ZEROownednativeensureSemanticscalls;historicalfailureNOTreproduced/rootcauseunresolved,notclaimedfixed/noassertionsuppression. PaperDPI-0#B5A7A0readback+exportinspected;groupunchanged. B9shutdown/dataretained/ownclaimsreleased. <!-- project: github.com/aswinckr/clawdbot -->
- BLA46 Nastia19600 supersedes19590noshadowdisabled: opaque#B5A7A0/#B3A69D retained;originalshadowtokenPracticeenabled+disabled bothdirect/group;Normalshadowless;24arrow44/48semanticsunchanged. Component16PASS/inspectedfirst;nativeAndroid11624s+iOS11616s4cases+teardownPASS,all16imagesinspected media/bla46-19600. Full1386PASS36skip140s/analyze12.4sclean/format4unchanged/diffPASS. HistoricaliOS115semanticsflakeNOTrecurred/rootcauseunresolved. PaperNormalpreserved+PracticeexplicitDSV-0/DTA-0/DTG-0verified/inspected. Signed115→116preserveupdates,noreset/uninstall/fallback/cleanup,newdevice/merge/push/release/deploy. Bothdevicesstopped/datapreserved/claimsreleased. Report ../qa-artifacts/bla46-19600/REPORT.md. <!-- project: github.com/aswinckr/clawdbot -->
- BLA46 approval19606 confirms latest19600 Android+iOS native visuals;19610 now authorizes scoped commit/main integration and existing private Firebase delivery. Historical no-commit/reviewpending entries above are superseded. Main inherits undeployed BLA47 production migration/functions; do not roll out that unrelated backend without exact approval. <!-- project: github.com/aswinckr/clawdbot -->

## BLA-54 profile photo transition and framing ·16 November2026 ← in progress
- Dedicated current-main worktree fixes minimum image scale and pan bounds against the visible circle diameter, not its 24px-larger canvas. The full shortest image dimension can now be included without uncovered circle interior.
- Picker and normalization now live inside the black crop route, eliminating the intervening settings-page wait; cancellation returns without modifying the draft. Shared150ms route policy retained.
- Focused15tests PASS, including square/portrait/landscape coverage and picker cancellation. Full checks, native Android+iOS screenshots and transition recording remain pending; no visual approval, commit, merge or release.
- Independent review: circle scale/pan/output mapping consistent; added picker-error and late-cancellation regressions (NOT executed). Focused rerun failed before any test with compiler ENOSPC; current free disk ~302MiB. Previous15PASS is historical evidence only. Full/native checks blocked until safe headroom and coordinated device handoff; no device/reset/install/cleanup performed.

- BLA54 resume20008: parent approvedSourcePackages cleanup recovered3.44GB. New latecancel regression exposed doublepop while route exiting; current-route guard fixed. Latest17focusedPASS/full1394PASS36skip111s/analyzeclean5s/format0changes/diffclean. Native proof pending; iOSB9 BLA22 and614 deepdive20000 require handoff. Android5588/shared3 previous19996 claims now released. Booted5554 Healed untouched. Uncommitted/NOTmerged/NOTreleased. <!-- project: github.com/aswinckr/clawdbot -->
- BLA54 approval20111: Nastia approved delivered iOS/Android previews20104/20105 and requested conflict check, scoped commit, main integration and existing private tester delivery. Fresh main/origin0c41efc has no divergence; no profile-source overlap with concurrent report/deep-dive candidates. Latest18focusedPASS, scopedanalysisclean, format/diffclean. iOS evidence corrected: LANDSCAPE workflow only; square/portrait and corrupt-image native checks remain unverified. Visual approval does not waive these acceptance gates. Candidate commit allowed; main integration and signed delivery remain held until required checks pass. No hosted/configuration/data mutation or cleanup. <!-- project: github.com/aswinckr/clawdbot -->
- BLA54 approval20111 continuation: remaining iOS square/portrait selected from freshly inspected Photos frames and verified by actual orange edge markers; native gallery/minimum/pan/confirm/save/reopen PASS, portrait gallery cancel PASS; actual recordings/screenshots inspected. Native malformed-picker bytes injected ONLY in isolated fixture into shipping normalization: localized recovery and saved avatar unchanged after Back/reopen PASS; not real corrupt OS selection. Ordinary fixture restored byte-exact/hot restarted. Source unchanged;1395PASS/36skip,18focused/analysis/format/diff retained. CandidateCI43896586100 required gates running. Prior native acceptance hold superseded; main/signed delivery remain pending. No hosted changes/cleanup; owned iOS shutdown/data retained. <!-- project: github.com/aswinckr/clawdbot -->



### BLA-22 — Translation failure reporting ← in progress
- [ ] Approved report-only journey: exact five reasons, note, sending/error, server-confirmed success, EN/DE/ES/UK and keyboard/large-text reachability.
- [ ] Authenticated separate intake, trusted environment, bounded diagnostics, idempotency/rate protections, private admin list/explicit triage.
- [ ] Frozen Paper/native Android+iOS acceptance, isolated migration/RLS/concurrency tests, authenticated Alice/Bob flow and owner visual/workflow approval.
- Candidate source and widget regressions are present in feat/bla22-report-19998 from origin/main 0c41efc. Existing abuse reporting is unchanged; separate Report translation + Report message actions explicitly approved20021, superseding the frozen UU2 single-report-row placement.
> **Acceptance open ·20300:** isolated138-migration SQL and real authenticated native-sheet intake on Android+iOS now verified. Native host is a fixture, not full ChatScreen. BOTH final fresh native builds and connected real intake PASS after local SwiftPM/Pod recovery; final243-file source freeze unchanged. Equal-viewport iOS comparison, ordinary menu/abuse journey, native locale matrix and final owner review remain. No cleanup/reset/release authorized. ·2026-11-17
- Evidence20300: actual five-state native PNGs and complete Android+iOS movies inspected; real local receipts verified in privileged private inbox,12 simultaneous retries deduplicate. Final measured native spacing corrections captured/re-inspected on both platforms;1395FlutterPASS/36skip and analyzerclean. Android411×914 comparison inspected; iOS402×874 is NOT equal-viewport parity. No completion checkbox claimed. See qa-artifacts/bla22-20300/REPORT.md and docs/translation-report-inbox.md.

- BLA-22 automated checkpoint:1394 Flutter PASS/36 skip,17 focused PASS,291 Deno PASS,analysis/format/whitespace clean. SQL/native/visual gates remain blocked; no completion checkbox changed. ·2026-11-16


BLA-22 approval20021: Nastia356111473 topic8856, 2026-11-16 13:29 Europe/Berlin approved separate Report translation + Report message actions. Placement only; no merge/deploy/release or unseen visuals approved. Duplicate-submission idempotency exists; semantic duplicate grouping does not. <!-- project: github.com/aswinckr/clawdbot -->

BLA22 verification20021:138 clean canonical migrations +12seeded SQL suites PASS; cleared-history SECURITY DEFINER leak red/green fixed, group-history gate restored;17focused PASS. Native Android boot recovered but isolated compile disk-safety stopped/no install/media; iOS local SwiftPM fetch stopped for headroom. Free179MiB ENOSPC then618MiB. No semantic grouping/merge/deploy/release. Receipt qa-artifacts/bla22-20021/receipt.json. <!-- project: github.com/aswinckr/clawdbot -->

BLA22 approval20360: Nastia approved shared showAppSuccessSnack; ONLY Paper success styling superseded. Custom rectangle replaced by shared pill/checkmark/noX/2500ms/composer clearance; shared component and global generation/navigation behavior unchanged.31 focused report/menu/shared-messenger tests PASS; analyzer clean0.8s; diff clean. Earlier20300 success captures/source freeze historical, not current-style proof. Full ordinary ChatScreen report/persisted receipt/unchanged abuse, native EN/DE/ES/UK/large-text/keyboard, iOS equal-viewport parity and owner review remain open. DeepDive native window preserved; no native/backend/commit/push/merge/deploy/release. <!-- project: github.com/aswinckr/clawdbot -->

BLA22 actual full ChatScreen20446 PARTIAL: real Alice auth/longpress/menu/reason/note/private SQL receipt/shared success pill now observed on Android+iOS EN/DE/ES; original component-only boundary superseded narrowly. UK/large-text/keyboard/stable frozen parity/native abuse submission NOTPASS. Harness realtime-remount failures; corrected mounted harness finalAndroid no-richtext failure; finaliOS freshbuildPASS but correctedrunNOTexecuted.1395FlutterPASS36skip/restored124s,31focusedPASS/analyzeclean5.9s. Both devicesoff/dataretained/configbyte-restored;8nativeclaimsreleased/ownaddedservicesstopped/DBKongpreserved. No merge/push/deploy/release; ownerreviewOPEN. Report blab-bla22-19998/qa-artifacts/bla22-fullchat/REPORT.md. <!-- project: github.com/aswinckr/clawdbot -->

BLA22 readiness recovery: removed incidental exact RichText-only readiness check; preflight now uses authenticated ChatService.fetchMessages asserting exact saved UUID/body, then stable production message-row-reply UUID key + descendant interaction target. Wait surfaces caught exceptions and preserves failure screenshot/widget dump. One router/ProviderScope persists across locale switches, no repeated identity teardown. Plain/rich interaction selector regressions + existing actual ChatScreen BLA41/report/menu/messenger37PASS; targeted analyzer clean pending logfile. Production report/cache rules unchanged. Native validation of revised harness pending; not a passed native gate. Nativebuild/Android5586 currently onboarding20469 ownerc533d968; iOSB9 claim absent but shared nativebuild occupied, no concurrentbuild/deviceclaims taken. Parent must request explicit completion/handoff to this session. <!-- project: github.com/aswinckr/clawdbot -->

## Deep Dive bounded QA20693 / approved continuation20737 ← in progress
- Genuine fresh141 SQL/ACL/parallel original-nonce resume proof passed. Same synthetic2 accounts/privatechat/message and real base reused. Real word+correction HTTP200 secured before UI; no new base/grants/refunds/resets. Total actual provider dispatches3 (base1/word1/correction1), conservative cumulative reservation$0.079504985≤$0.080; normal shared quota2requests/44chars, B0.
- Actual signed Android124 dff56eb… normal Auth/chat/DeepDive/mercado→market/correctionva→fui+why/Back/reopen/process-restart cached results PASS. Generic login failure was retained airplane mode, not credentials; owned connectivity restored for proof and previous offline state restored afterward. Eight PNGs plus real11.67sH264 compositor movie/contactsheet independently inspected by parent; no clipping/private content. Standalone correction meaning went is API-only, not part of the unchanged accepted correction-card UI.
- Postnative provider/budget/quota deltaZERO. Cleanup verified false/false/runclosed/only2newAuthsbanned/accessoff/all24originalsecretvaluesrestored; all cache/audit/charges preserved; watchdog exited0. iOS simulator attempt blocked by mDNS/disk guard, not passed; existing iOS delivery pause remains.
- Authorized existing Android Blab Test Firebase cohort+matching staging release continues, with no production/audience expansion. Existing UI approval retained; all client inputs unchanged from mainEB2. Default-closed operator-audited staging tester admission142 implemented; QA tombstones cannot fall through; normal exact-lease CAS retains existing60/min200/day100k shared quota semantics.341Deno/typecheckPASS; full142CI44307887886/security review running, NOT yet deployed/activated.
> **Held:** integrate/synchronize main and pass all integrated gates, rebuild/verify exact signed artifact and working matching staging backend, then existing-cohort App Tester delivery. Disabled or QA-only backend is NOT a releasable state. No additional approval needed for already-authorized scope. ·2026-11-18
- Evidence: qa-artifacts/bounded20693/resume20737-runtime-verified.json, resume20737-cache-verified.json, resume20737-closed-verified.json, native20737/android-recovery/. Media review copies /Users/aswin/.openclaw/media/blab-deep-dive-20737/.

## BLA-59 corrected-word identity ·18 November2026 ← in progress
- Legacy correction separators are now explicitly presentation-only and excluded from accepted-text lookup offsets. Full word identity now reaches both the analysis request and details page; visual spacing/language preference ownership unchanged. Offline original2 regressions red→green; expanded4 cases include one/two preceding corrections and Unicode surrogate/combining sequences. See docs/bla59-word-identity.md. <!-- project: github.com/aswinckr/clawdbot -->
- Disk guard cleared; reused Bob Android actual popup→details PASS with complete Uhrzeit request48..55 and heading. Three actual ADB PNGs/native35s H264+2fps sheet inspected,17s review trim; explicitly synthetic analysis/no provider/authenticated-chat claim. Added shifted-span/viewer/known-language cache regression;14 focused PASS. SAFETY INCIDENT: Flutter automatic deployment unexpectedly removed original blab.nastia.ez despite unique QA applicationId; original local data may be lost, restoration requires parent decision. Blab Test retained original install/update timestamps. Native config byte-restored,6claims released/deviceoff. iOS remains paused; no main/push/merge/hosted/provider/release. See qa-artifacts/bla59/native/SAFETY-INCIDENT.md. <!-- project: github.com/aswinckr/clawdbot -->


## BLA-57 review correction20890 ·19 November2026 ← in progress
- Mistake card heading now retains struck authored original → replacement. Only original opens mistake help; individual replacement-word lookup clears the prior mistake card and selection, retaining BLA59 accepted-text offsets and existing language ownership. No backend/translation changes. Native offline producer-segment Android6PNG+38.65s movie inspected; focused13/full1474PASS36skip, analysis clean. Visual approval pending; iOS paused. <!-- project: github.com/aswinckr/clawdbot -->
- Review20896: existing candidate physically switches mistake↔word and corrected/ordinary word→word in one tap; same-mistake repeat currently remains open, toggle not implemented pending approval. Added pending/out-of-order/late-error/disposal regression;14 focused pass, analysis clean. Native offline synthetic two-mistake/four-word13PNG+recording inspected in qa-artifacts/bla57/review20896. No production change needed; approval/iOS remain open. <!-- project: github.com/aswinckr/clawdbot -->

- Review20903: Nastia approved same-original repeat-tap dismissal. Selected mistake now closes during loading, success or error; explicit Retry bypasses toggle. Closing clears active future/selection; late results cannot reopen. Other mistakes and corrected/ordinary words retain exclusive single-tap replacement. Added pending-close/late-result/reopen and error-close/retry/cache regression. Native offline synthetic16PNG+25.28s finalized recording inspected; iOS paused, latest visual review pending. No merge/release. <!-- project: github.com/aswinckr/clawdbot -->

## Approved onboarding integration21764 —24 November2026 ← in progress
Nastia21758 authorized scoped commit/main integration/deployment; Ash21764 explicitly delegates all Blab approvals to Nastia. Candidate2037f17 includes reviewed demos1–3, official104dp logo, mandatory preauth Learning→Understood→Signup, protected new-account handoff and server-authoritative new-DM/group defaults. Actual Android/iOS acceptance21725/21742 is complete; preserve existing preferences/history/other participants and all approved visuals. Clean integration7407260 has no textual conflicts. Analysis passes; initial full suite1518pass/36skip plus one obsolete historical Welcome reference failure. Three separately versioned, inspected test references address only already-approved logo/picker changes, retain every historical PNG and production byte; normal visual test passes. Final full suite1519PASS/36skip, analyzer clean,494Dart files formatted and342Deno tests PASS. Main synchronization and exact signed integrated-release verification/delivery remain pending. No hosted migration or distribution yet; staging ledger also has unrelated production-only migration20261122000000 pending, which this request does not authorize deploying. <!-- project: github.com/aswinckr/clawdbot -->

## Reopened demo review21771 —24 November2026 ← in progress
All further integration/deployment/distribution HELD; mainf0bd25f was already merged/pushed before this correction and is not blindly undone. Fresh full-speed Android baseline confirmed original animations present, unequal first-message insets44/24/64, and correct existing Hide direction. Local candidate removes the two overrides to share44; stable intrinsic-height fallback retains compact-font tap reachability while native frame306x468 and DeepDive rich sentence/card/spacing stay unchanged. Current19focused tests PASS/analysis clean; actual native geometry44/44/44, preceding/German tops fixed and following replyUP75 onHide. New normal-speed65.156s all3demo video plus full individual cycles inspected, under /Users/aswin/.openclaw/media/blab-demo-review-21771/. No native rebuild/install/cleanup: existing verified offline QA APK retained, current source exercised by verified Dart restart/actual OSscreenrecord. Original foreground/settings/package inventory restored, claims/owned tunnels released. New visual approval OPEN; iOSfreshcapture BLOCKEDbelow8GiBpreflight/simulatorstillShutdown. No backend/languageflow changes, no new commit/push/merge/release. <!-- project: github.com/aswinckr/clawdbot -->
- Nastia21788 accepts delivered21786 except Demo1 correction-container drift; Demo2/3 approval preserved. Single local topRight animation anchor fixes original14px native jump while44dp inset/content growth/timings remain unchanged.66intermediate10ms regression samples red→green;3focusedPASS/scopedanalysisclean. Fresh no-installAndroid23sOSmovie:219visible native geometrysamples all44dp,404visible framepixel tops all449 versus old435–449. Dense transition+full contacts inspected;14.5s normal-speedDemo1 reviewclip media/blab-demo-drift-21788/demo1-top-anchored.mp4 ready for parent delivery. Previous foreground/settings/packages restored,4claimsreleased/emulatorrunning; no cleanup/install/fullsuite/commit/merge/deploy/release. Newfixapproval/iOS remain open. <!-- project: github.com/aswinckr/clawdbot -->

- Nastia21791 rejects remaining text slide21790; removed separate2dp landing translation, preserved220ms reveal/copy/44dp and other demos. Firstglyph regression30intermediate samples stationary;4focusedPASS/scopedanalysisclean. Fresh no-installAndroid244visible text samples stationary; transition/full native contacts inspected. New14.5s normal-speed clip media/blab-demo-text-21791/demo1-stationary-text.mp4 ready for parent review. Device restored/claims+tunnelsreleased/no build-install-cleanup-fullsuite-merge-deploy-release. <!-- project: github.com/aswinckr/clawdbot -->

- Nastia21796 explicitly approves final21795 Demo1 text-motion video and all reviewed21771 demo fixes; authorizes scoped commit/main integration/deploy to existing private Blab-test/staging contract. Release hold lifted only for approved scope; no unrelated production migration/public audience. Current7.44GiB below8GiB native build guard blocks Android/iOS builds, no cleanup/bypass. <!-- project: github.com/aswinckr/clawdbot -->

## Empty-chat21930 illustration — review candidate,24 November2026
Asset-only new full-quality illustration with two notes recolored actual onboarding RGB159,186,253; exterior-alpha normalization/tight crop, all character RGB and all productionDart/onboarding bytes unchanged. Actual isolated cold Android build/native360+390 empty screen and Invite navigation PASS; focused13/analyze clean. Full gate pending terminal receipt. Visual approval OPEN; before-native/iOS/fresh-native-demo evidence not collected. See qa-artifacts/empty-chat-21930/REPORT.md. RELEASE HOLD21923, no merge/push/distribute; uploaded126 preserved. <!-- project: github.com/aswinckr/clawdbot -->
-21930 final full Flutter suite1530PASS/36skip/EXIT0; focused13PASS/analyze clean, native Android both viewports PASS. Review-only and explicit evidence limitations unchanged. <!-- project: github.com/aswinckr/clawdbot -->

-21937 correction review-ready: empty illustration canonical #F88C5A; exact official black onboarding SVG fitted unchanged22dp Chats header. Actual fresh native before/after360+390 and Invite navigation PASS; all six final/comparison screens inspected,15focused PASS/analyzer clean. Approved demo/onboarding/theme bytes unchanged. Full suite running/terminal owned; iOS/live invite/native demos not newly exercised. Report qa-artifacts/empty-chat-21937/REPORT.md. New visual approval OPEN;21923HOLD/126undistributed/no merge/push/release. <!-- project: github.com/aswinckr/clawdbot -->
-21937 final fullFlutter1532PASS/36skip/EXIT0; focused15/analyze/diff PASS; no jobs/claims left. Review approval remains OPEN and release21923 HOLD unchanged. <!-- project: github.com/aswinckr/clawdbot -->

-21947 Nastia approved final21941: Yes looks all good. We can commit, deploy it. Supersedes21923 pause only for approved combined title/swipe and empty-chat artwork/official black logo. Exact asset SHA256022a67551be58340df29baf3a7be081c476a85d8cbe6553c21f35de0dbc24bd1. Integrated signed Android/upload pending; exact notes plus previous125 ten-recipient notification approval REQUIRED before distribution.126 superseded NEVER distribute. No backend/onboarding palette/iOS changes. <!-- project: github.com/aswinckr/clawdbot -->

## BLA-61 — Translation reports to Linear ← in progress
- Backend-only candidate from migrated `main` (`6d9f074`), for the regular Blab app only. No inbox, UI changes, staging rollout, or historical backfill. Linear receives only the reason and an opaque report reference.
- Local worker checks and isolated PostgreSQL fixture passed (hosted extensions stubbed). Done when one approved synthetic report in regular Blab produces exactly one ticket in the intended Linear team, including after a retry. Production rollout approved. Scoped Linear configuration and live verification remain open; leave main unchanged until the journey is verified.

## BLA-58 word lookup/loading ·20 November2026 ← in progress
- Reused exact accepted-sentence token gloss/occurrence metadata for immediate popup first paint without new analysis; full enrichment begins on More details when a prepared gloss exists. Missing metadata retains existing contextual lookup. More details opens immediately with shared in-flight/cache loading and explicit failure Retry. Request/cache identity and BLA57/BLA59 behavior retained; 31 focused checks passed. Final language-attested gate included: 34 focused and full1481PASS/36skip, analysis clean. Six final actual Android PNGs +14.80s synthetic/offline recording inspected; native config restored, existing packages retained, owned device stopped/claims released. iOS paused, no hosted/provider/release actions. Legacy generic opt-in renderer cleanup remains an explicit follow-up, not claimed removed. See docs/bla58-word-loading.md. <!-- project: github.com/aswinckr/clawdbot -->

- BLA58 bounded cleanup completed: chat renderers no longer expose lookup opt-in/TTS/popup state; unused chat-only token-popup API and inset plumbing removed after production-callsite audit. Shared Deep Dive positioning/dismissal and independent onboarding untouched. Final1473FlutterPASS/36skip/analyzeclean3.2s; final Android component journey/plain+corrected held actions and loading→details→synthetic result verified,9freshPNG+17.451244sH264 inspected. No hosted/provider claim; native config restored, original test installation retained, all owned claims released after evidence. Parent/Nastia visual approval remains open; no merge/commit/push/release/iOS. See docs/bla58-word-loading.md. <!-- project: github.com/aswinckr/clawdbot -->

- BLA58 approved21075: exact additive short-only canonical prompt/backend and isolated durable short cache implemented locally. Full details start only on explicit More details; existing full wording/translation packages unchanged. Final35focused/1483FlutterPASS36skip/343backendPASS, app analyzer clean and format/diff checks pass; whole-worktree analyzer only retains pre-existing benchmark avoid_print info. Optional native walkthrough safely blocked before any mutation by bounded headroom margin; no new screenshots or native acceptance. Hosted deployment and real-provider quality/speed pending; iOS paused. No commit/push/merge/release/Linear/provider calls; retained candidate remains in progress. See qa-artifacts/bla58/approved21075. <!-- project: github.com/aswinckr/clawdbot -->

- BLA58 integration21092: current origin/main aa9abca unchanged/no conflicts; scoped local commit authorized. Fresh1483FlutterPASS/36skip,19focusedPASS,343prescribed backendPASS (424broader backendPASS), app analyze/typecheck/format/whitespace pass. Native blocked before mutation: only~0.2GiB above sustained8GiB reserve; no cleanup authorized. No fresh media/visual approval, hosted deployment, merge/push/distribution/Linear/provider calls; iOS paused. Historical evidence retained; native/visual and exact rollout compatibility gates remain OPEN. <!-- project: github.com/aswinckr/clawdbot -->

- BLA58 retry22014: fresh15focusedPASS; current cf34d1a Android offline isolatedQA popup/loading→immediate details→synthetic result→cached reopen and cold-restart short reuse verified. AllPNG+16.93s movie/contact inspected. Existing app inventory/Blab metadata/original activity/native config preserved; own claims released. Deliberate7s synthetic fixture, NOT provider latency/quality/authenticated hosted proof. Native error/prepared scenarios, hosted compatibility/provider and iOS remain open; visual approval pending. No merge/deploy/release/cleanup. Report qa-artifacts/bla58/recheck22014/REPORT.md. <!-- project: github.com/aswinckr/clawdbot -->

- BLA58 skeleton22045 in progress: Nastia approved existing grey chat skeleton shimmer, not new pulse styling. Popup-only replacement reuses shared block/colours/default1500ms shimmer; 24px scaled meaning row, unchanged speaker/word/details action; localized Loading reduced-motion and semantic label added across4locales.18focusedPASS; full tests/analyze/native preparation running quiet-gulf. No service/cache/backend changes; details-page line outside current popup scope. Native review/visual approval pending; no merge/push/release. <!-- project: github.com/aswinckr/clawdbot -->

- BLA58 skeleton22045 REVIEW_READY: approved existing grey chat shimmer reused in popup only;18focusedPASS/full1486PASS36skip/analyzeclean. ActualAndroid3PNG+7.7174s shimmer movie inspected; final meaning separatePNG. Existing app data/metadata/activity/nativeconfig preserved; claims released. Synthetic7s response, no provider/hosted proof. Await visual review; no merge/push/release/iOS. Report qa-artifacts/bla58/skeleton22045/REPORT.md. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 approval22070: Nastia approved skeleton visuals and requested remaining checks, hosted verification, latest-main integration and both-platform private delivery after gates. iOS verification resumed. Exact production scope, new paid QA budget and notification wording remain explicit gates; no public rollout inferred. Native error/prepared, real-provider quality/speed and integrated acceptance OPEN. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 current-main reconciliation22070: preserved production admission regression and newer onboarding; removed obsolete unused popup inset argument only. Combined1542FlutterPASS36skip/344backendPASS/analyzeclean. Native synthetic error/retry/prepared verification beginning; no main merge/hosted mutation/release. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 22070 continuation: current-main c8f0b56 dedicated integration candidate preserves newer onboarding and production gates;1542FlutterPASS36skip/344backendPASS/analyzeclean. Android isolated actual error/manualRetry/prepared meaning PASS with exactly2short/0full/0prepared calls; all6PNGs inspected, preservation verified/claimsreleased, delivered22081 explicitly synthetic. iOS no-install native verification started. Hosted live speed/quality and production scope/new QA budget remain gates; no push/mainmerge/deploy/distribution. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 22106 in progress: exact chat MessageStatusNotice extracted unchanged and reused for popup/detail failures. Interface Language owns four-locale errors; known/learning targets and retry/cache behavior unchanged. Native review pending; no deployment/budget approval inferred. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 22106 review: exact existing chat notice reused for popup and details errors, no outlined button.10 focused tests PASS/analyzer clean. Fresh iOS simulator synthetic failures and manual recovery verified; final screenshots inspected, original apps/kernel preserved/simulator Shutdown. Previous capture hit existing short cache; preserved as rejected failure-fixture proof, fresh message identity corrected QA only. Android updated-copy native verification and all-locale layout/full gates pending. No release/backend/budget action. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 22120: Nastia approved delivered22115/22116 popup and Word details single-line chat-style error presentation. Preserve exact shared notice; no separate outlined button. Approval does not authorize pending staging deployment/0.10 USD paid QA or production rollout. Android latest-copy verification/full checks remain open. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 22120 regression checkpoint:1542 Flutter PASS/36existing skips after updating three stale error-copy assertions to approved shared line; German320px scale1/2 wrapping and tappable recovery PASS, preference ownership assertions retained. No product behavior change to resolve tests. iOS visuals approved; latest Android native copy/all-locale layout and hosted paid QA remain open. Staging/0.10 USD approval still awaiting explicit answer; no deployment/release. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 22157 authorization: Nastia explicitly approves staging-only short/full real-provider accuracy, timing, cache/request and compatibility tests with NEW maximum USD0.10 budget. Production untouched; no public/app distribution implied. Existing exhausted ledgers must remain immutable; fresh bounded admission required before any provider call. Preflight in progress. <!-- project: github.com/aswinckr/clawdbot -->

BLA58 22333 continuation: approved baseline now based on migrated main 6d9f074; 347 backend and 18 focused Flutter tests passed locally. Existing rollout guards preserved. Live Deep Dive verification on the fresh backend remains open; no merge, deployment or release. <!-- project: github.com/aswinckr/clawdbot -->

## BLA-65 — Standard onboarding for signed-out invitees · 25 November 2026 ← in progress
- Scope: US-025 / FR-1 / FR-2B. Save a valid direct or group invite before handing off to normal onboarding. After required account setup, continue the saved invitation. No changes to the browser landing, store handoff, signed-in invite behavior, or screen design.
- Done when: signed-out recipients see Welcome, then standard sign-up or login; after closing and reopening the app, the saved invite still continues. Verify installed-app and fresh-install paths separately, and keep owner acceptance open until the journey is manually confirmed.

## BLA-58 — Stop pre-generating word descriptions in Chat · 25 November 2026 ← in progress
- Scope: US-015 / US-022 / US-046. Keep sentence translations, corrections, grammatical forms and Latin-letter readings. Deep Dive retrieves meanings when a word is selected; no history rewrite or reasoning change.
- Done when: new Chat translation requests omit word descriptions, existing sentence behavior is preserved, and Deep Dive can still retrieve a selected word's meaning. Verify production activation separately from automated checks.

## BLA-68 — Match Deep Dive word-error styling to Chats · 25 November 2026 ← in progress
- Selected word: “Couldn’t translate. Retry” using the existing inline Chats status notice. More details keeps its accepted “Couldn’t load details · Retry” notice. Deep Dive title, audio and correction errors are unchanged.
- Interface Language owns both notices; the viewer’s Primary Known Language still owns meanings and explanations, and the message’s Learning Language and revision still determine the learning context. No changes to lookup requests, eligibility, caches or retry behavior.
- Done when: the selected-word error and unchanged details state are verified on Android and iOS, including retry and localized wrapping, and the selected-word update is visually reviewed.
- Corrected Flutter preview approved for main integration on 29 November. Native Android and iOS verification remains pending; no tester release requested.

## Chat translation dispatch under load · 2 December 2026 ← in progress
- Scope: preserve US-015 / US-022 / US-046, source and viewer rules, the translation prompt/model, and selected mention identities. Keep plain-text receipt off the attachment lookup path. Refill bounded translation capacity as slots free, and prefer chats without a pending turn in front of them. Existing exact-contract sharing, skip rules, and on-demand details remain unchanged.
- Android offline demo: real chat UI showed the original first, received a synthetic full translation that kept the same tagged identity, then selected a member in the existing composer mention picker. Captured before any deployment; delivered in task 24361. This is not a two-device timing test.
- Local database checks passed on PostgreSQL 17.5/PGlite, including fair scheduling with a synthetic 100-viewer group plus 50 DMs, recovery, lease fencing and rollback. This does not measure hosted capacity or delivery speed.
- Done when: both client journeys still work, the pool recovers missed wakes, and controlled end-to-end testing meets the original and translation targets separately for group and direct chats. Track failures as misses. Legacy sends still persist their translation jobs in the message transaction; this change does not establish a fix for the earlier database statement timeout. Hosted compatibility, load and quality evidence remain open. See [candidate runbook](../docs/translation-dispatch-pool.md).
- Production queue rollout for existing users approved after the Android demo on 2 December (Telegram 24370). Preflight live dependencies and rollback, verify the disabled worker, then start with the existing four-message cap and use only the authorized QA chat for live smoke testing. No app-store submission or production load test is included.
