import "dart:async";
import "dart:convert";

import "package:app_links/app_links.dart";
import "package:bloco_na_rua/api/bloco_na_rua.models.swagger.dart"
    show LoginResponse;
import "package:bloco_na_rua/data/services/auth/auth_api_client.dart";
import "package:result_dart/result_dart.dart";
import "package:url_launcher/url_launcher.dart";

/// Coordinates the RFC 8252 external-browser Google OAuth flow.
///
/// The backend's `/Auth/google/complete` responds with a 302 redirect to
/// `br.com.bloconarua.app://auth/callback#access_token=...&refresh_token=...`,
/// so the app never calls the API itself: it just parses tokens from the deep
/// link. See docs/backend-google-complete-redirect.md.
///
/// The scheme is reverse-DNS of the app's domain (RFC 8252 §7.1) and the flow
/// uses an in-app browser tab (Custom Tabs) — the RFC §6 recommended external
/// user-agent on Android.
class GoogleSignInService {
  GoogleSignInService({
    required AuthApiClient authApiClient,
    AppLinks? appLinks,
  }) : _authApiClient = authApiClient,
       _appLinks = appLinks ?? AppLinks();

  static const _callbackScheme = "br.com.bloconarua.app";
  static const _callbackHost = "auth";
  static const _callbackPath = "/callback";
  static const _timeout = Duration(seconds: 60);

  final AuthApiClient _authApiClient;
  final AppLinks _appLinks;

  Future<Result<LoginResponse>> launchGoogleSignIn() async {
    final completion = Completer<Result<LoginResponse>>();

    LoginResponse? parseCallback(Uri uri) {
      if (uri.scheme != _callbackScheme ||
          uri.host != _callbackHost ||
          uri.path != _callbackPath) {
        return null;
      }
      // RFC 8252 §7.5: tokens arrive in the URL fragment, never the query.
      final fragment = Uri(query: uri.fragment).queryParameters;
      final accessToken = fragment["access_token"];
      final refreshToken = fragment["refresh_token"];
      if (accessToken == null || accessToken.isEmpty) return null;
      final expiresIn = int.tryParse(fragment["expires_in"] ?? "");
      return LoginResponse(
        userId: userIdFromJwt(accessToken),
        accessToken: accessToken,
        refreshToken: refreshToken,
        expiresIn: expiresIn,
        tokenType: fragment["token_type"],
      );
    }

    void completeFromCallback(Uri uri) {
      final response = parseCallback(uri);
      if (response != null && !completion.isCompleted) {
        completion.complete(Success(response));
      }
    }

    final subscription = _appLinks.uriLinkStream.listen(completeFromCallback);
    try {
      final launched = await launchUrl(
        Uri.parse(_authApiClient.googleChallengeUrl()),
        // In-app browser tab (Android Custom Tabs): RFC 8252 §6 recommends
        // this over the full browser for usability; still an external
        // user-agent sharing the browser's security context.
        mode: LaunchMode.inAppBrowserView,
      );
      if (!launched) {
        return Failure(Exception("Could not launch Google sign-in"));
      }
      return await completion.future.timeout(
        _timeout,
        onTimeout: () => Failure(Exception("Google sign-in timed out")),
      );
    } finally {
      await subscription.cancel();
    }
  }

  /// Extracts the `sub` claim (user UUID) from the JWT payload without
  /// verifying the signature — the backend validates it on every request.
  static String? userIdFromJwt(String jwt) {
    final parts = jwt.split('.');
    if (parts.length != 3) return null;
    final normalized = base64Url.normalize(parts[1]);
    final payload = utf8.decode(base64Url.decode(normalized));
    final claims = jsonDecode(payload) as Map<String, dynamic>;
    return claims['sub'] as String?;
  }
}
