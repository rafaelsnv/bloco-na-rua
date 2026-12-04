# Backend: `/api/v1/Auth/google/complete` must redirect tokens to the app

**Raised:** 2026-11-27
**Repos:** bloco-na-rua backend (API) / bloco-na-rua (Flutter app)
**Severity:** High — Google sign-in hangs; user is stranded on a raw JSON page in the browser.

## Symptom

After Google consent, the browser lands on `https://api-dev.bloconarua.app.br/api/v1/Auth/google/complete` and displays the raw token JSON:

```json
{
  "access_token": "…",
  "refresh_token": "…",
  "expires_in": 3600,
  "token_type": "bearer"
}
```

The app never receives the tokens and the user is stuck on this page.

## Cause

The native app flow (RFC 8252) is:

1. App opens external browser at `GET /api/v1/Auth/google/challenge` → backend sets the single-use `bnr_google_state` HttpOnly cookie **in the browser**.
2. Google redirects back to `GET /api/v1/Auth/google/complete` **in the browser**.
3. Backend consumes the cookie and returns the token JSON **to the browser**, not to the app.

The app has no way to read the response: the browser rendered it, the cookie is HttpOnly and single-use (already consumed), and the app's Dio client has no cookie jar. The app's only signal channel is the Android deep link `br.com.bloconarua.app://auth/callback`, which the backend never fires.

## Required change

When the pending `bnr_google_state` cookie is valid, `/complete` must respond **`302 Found`** redirecting to the app's deep link, with tokens in the **URL fragment** (fragments are never sent to servers — required by RFC 8252 §7.5; never use the query string):

```
HTTP/1.1 302 Found
Location: br.com.bloconarua.app://auth/callback#access_token=<jwt>&refresh_token=<token>&expires_in=3600&token_type=bearer
```

Rules:

- **Tokens in fragment only**, not query string (query strings leak into server logs, browser history, proxies).
- Keep the cookie consumption exactly as-is (single-use, 10-min expiry, signed out before issuing) — replay protection is unaffected; the response only changes from a JSON 200 body to a 302.
- On failure (missing/expired/invalid cookie), keep returning `401` — the app treats any non-redirect as failure.
- If a redirect URL is hard to build server-side, at minimum the fragment keys must be exactly `access_token`, `refresh_token`, `expires_in`, `token_type`.

## App side (already handled, no backend action)

The Flutter app will parse the tokens from the deep-link fragment. The old contract (app calls `/complete` itself with the cookie) is removed from the app: it never worked, because the cookie lives in the browser's jar, not the app's.

## Swagger

Document the `302` response on `/api/v1/Auth/google/complete` (currently only `200`/`400`/`401`/`500`/`503` are listed).

## References

- RFC 8252 (OAuth 2.0 for Native Apps) §7.2–§7.5
- Flutter app deep-link intent filter: `br.com.bloconarua.app://auth/callback` (reverse-DNS scheme per RFC 8252 §7.1; Android; iOS/Windows registration pending on the app side)
