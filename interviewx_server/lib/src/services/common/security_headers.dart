import 'package:serverpod/serverpod.dart';

/// Response headers for everything the web server serves (the Flutter app and
/// its static files).
///
/// - `nosniff`, no framing and no referrer: stop content-type guessing,
///   clickjacking and leaking the page URL.
/// - `Permissions-Policy` allows only the microphone (voice answers), for this
///   site only.
///
/// There is deliberately no `Content-Security-Policy` or HSTS here: Flutter web
/// loads its own WebAssembly and fonts, so a CSP has to be written for the
/// real deployment origin, and HSTS must only be sent over HTTPS. Both belong
/// on the reverse proxy in production (see the README).
class SecurityHeadersMiddleware extends MiddlewareObject {
  static const headers = {
    'X-Content-Type-Options': 'nosniff',
    'X-Frame-Options': 'DENY',
    'Referrer-Policy': 'no-referrer',
    'Permissions-Policy': 'microphone=(self), camera=(), geolocation=()',
    'Cross-Origin-Opener-Policy': 'same-origin',
  };

  const SecurityHeadersMiddleware();

  @override
  Handler call(Handler next) {
    return (Request req) async {
      final result = await next(req);
      if (result is! Response) return result;
      return result.copyWith(
        headers: result.headers.transform((mh) {
          headers.forEach((key, value) => mh[key] = [value]);
        }),
      );
    };
  }
}
