<!-- Context: project-intelligence/concepts/auth-oauth | Priority: high | Version: 2.0 | Updated: 2026-11-27 -->

# Google OAuth via External Browser

**Core Concept**: Google OAuth uses the external browser (RFC 8252 pattern, via in-app browser tab/Custom Tabs), launched at `GET /api/v1/Auth/google/challenge`. The backend's `/complete` responds 302 redirecting to `br.com.bloconarua.app://auth/callback#access_token=...&refresh_token=...`; the app parses tokens from the deep-link fragment and never calls `/complete` itself.

---

## Key Points

- **External browser only** — launched via `url_launcher`; no webviews.
- **Tokens via deep link fragment** — backend 302s to `br.com.bloconarua.app://auth/callback` (reverse-DNS scheme, RFC 8252 §7.1) with tokens in the URL fragment (§7.5; never query string). App parses fragment in `GoogleSignInService`.
- **No polling, no app-side `/complete` call** — the old 60s polling fallback and `googleComplete()` were removed (2026-11-27): the `bnr_google_state` cookie lives in the browser's jar (HttpOnly, single-use), so the app could never call `/complete` successfully.
- **Deep link is Android-only** — intent-filter registered for Android; iOS/Windows have no working callback path yet.
- **Backend blocker** — until the backend ships the 302 redirect, sign-in hangs: the browser displays the raw token JSON at `/complete`. Requirements in `docs/backend-google-complete-redirect.md`.

---

## Reference

- Backend requirements: `docs/backend-google-complete-redirect.md`
- Historical binding analysis: `docs/oauth-callback-binding.md`

## Related

- `lib/data/services/auth/google_sign_in_service.dart`
- `lib/data/services/auth/auth_api_client.dart`
