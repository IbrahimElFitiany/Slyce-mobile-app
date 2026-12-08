# How auth works in Slyce mobile

## The big picture

The app has one global provider called `sessionProvider`. It holds the state of the
session, and the rest of the app reads from it. It has three statuses:

- `loading`: the app just started and we don't know yet who the user is
- `authenticated`: we have a user
- `unauthenticated`: guest, no user

The session provider is **just state**. It never makes network calls. But someone has
to do the network calls to figure out the session, and that's where the **auth feature
module** comes in. It talks to the backend and pushes the result into the session using
`setSessionUser(user)` or `clearSessionUser()`.

## Startup: the auth bootstrap

When the app starts, `authBootstrapperProvider` figures out whether the user is already
logged in. It's triggered by this line in `MyApp.build`:

```dart
ref.listen(authBootstrapperProvider, (_, _) {});
```

Nothing else reads this provider, so without that line it would never run.

What it does:

1. Read the refresh token from the token storage (flutter secure storage).
2. If it's null or empty, call `clearSessionUser()` and stop. The user is a guest.
3. If a refresh token exists, call `authRepository.getCurrentUser()`.
   - Success: `setSessionUser(user)`.
   - Any error (no network, timeout, server error, 401): `clearSessionUser()`.
     The token storage is left untouched, so the next launch tries again.

Everything is inside the `try`, including the storage read. If the storage read threw
outside of it, the session would stay `loading` forever and the user would be stuck on
the splash screen.

> Note: the bootstrap only checks that a refresh token *exists*, not that it's valid.
> We find out when `getCurrentUser()` runs.

## Redirection: go_router

So far we only bootstrap on startup and update the session. But how does the app
actually move the user to the right screen? That's go_router's `redirect`.

The problem: `GoRouter.refreshListenable` can't take Riverpod providers. So we create
a `RouterNotifier extends ChangeNotifier` and give it the `ref`. Inside it we listen to
`sessionProvider` and `onboardingProvider` (the "has the user seen/skipped sign-in"
flag), and call `notifyListeners()` on every change. go_router then re-runs `redirect`.

The redirect rules, in order:

1. Session is `loading`: go to `/splash`.
2. On `/splash` and loading is done:
   - logged in: go to `/`
   - guest who already saw or skipped sign-in: go to `/`
   - guest who hasn't: go to `/sign-in`
3. Logged in and on an auth route (`/sign-in`, `/register`, `/forgot-password`): go to `/`.
4. Guest who hasn't seen sign-in yet: only auth routes are allowed, everything else
   goes to `/sign-in`.
5. Guest who skipped sign-in and lands on `/sign-in`: go to `/`.

**Screens never navigate after login or logout.** They change the session, and the
router reacts and does the navigation.

## Login

Login is handled by the auth feature module, not the session. `LoginScreenController`
is an `AsyncNotifier<void>`, so its state (`AsyncLoading`, `AsyncError`, `AsyncData`)
is what the screen reacts to.

```dart
Future<void> onLogin({required String email, required String password}) async {
  state = const AsyncLoading();
  state = await AsyncValue.guard(() async {
    final user = await ref
        .read(authRepositoryProvider)
        .login(email: email, password: password);

    ref.read(sessionProvider.notifier).setSessionUser(
      SessionUser(
        id: user.id,
        name: user.name,
        profilePicture: user.profilePicture,
      ),
    );
  });
}
```

The flow: the controller calls the repository, the repository saves the tokens, and the
controller sets the session user. The session becomes `authenticated`, the router
redirects away from `/sign-in`, and that's it.