import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/services/auth_service.dart';

void main() {
  group('AuthService.mapAuthErrorCode', () {
    test('maps common Firebase auth error codes to friendly messages', () {
      expect(
        AuthService.mapAuthErrorCode('invalid-email'),
        'The email address format is invalid.',
      );
      expect(
        AuthService.mapAuthErrorCode('user-not-found'),
        'No account found for this email address.',
      );
      expect(
        AuthService.mapAuthErrorCode('invalid-credential'),
        'Incorrect email or password. Please try again.',
      );
      expect(
        AuthService.mapAuthErrorCode('email-already-in-use'),
        'An account already exists with this email address.',
      );
      expect(
        AuthService.mapAuthErrorCode('weak-password'),
        'Password is too weak. Use at least 6 characters.',
      );
      expect(
        AuthService.mapAuthErrorCode('network-request-failed'),
        'Network error. Check your internet connection and retry.',
      );
    });

    test('returns fallback message for unknown error codes', () {
      expect(
        AuthService.mapAuthErrorCode('custom-error'),
        'Authentication failed (custom-error). Please try again.',
      );
    });
  });

  test('AuthFailure toString returns message', () {
    const failure = AuthFailure('Network error.', code: 'network-request-failed');
    expect(failure.toString(), 'Network error.');
    expect(failure.code, 'network-request-failed');
  });
}
