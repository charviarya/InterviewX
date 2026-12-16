import 'package:test/test.dart';

import 'package:interviewx_server/src/services/common/security_headers.dart';

void main() {
  test('sets the headers that stop sniffing, framing and referrer leaks', () {
    final h = SecurityHeadersMiddleware.headers;
    expect(h['X-Content-Type-Options'], 'nosniff');
    expect(h['X-Frame-Options'], 'DENY');
    expect(h['Referrer-Policy'], 'no-referrer');
  });

  test('allows the microphone for this site only, and nothing else sensitive', () {
    final p = SecurityHeadersMiddleware.headers['Permissions-Policy']!;
    expect(p, contains('microphone=(self)'));
    expect(p, contains('camera=()'));
    expect(p, contains('geolocation=()'));
  });
}
