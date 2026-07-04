import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthConfig {
  static const String webClientId = String.fromEnvironment('GOOGLE_WEB_CLIENT_ID');
}

Future<void>? _googleSignInInitialization;

Future<void> _ensureGoogleSignInInitialized() {
  _googleSignInInitialization ??= GoogleSignIn.instance.initialize(
    clientId: kIsWeb && GoogleAuthConfig.webClientId.isNotEmpty
        ? GoogleAuthConfig.webClientId
        : null,
  );
  return _googleSignInInitialization!;
}

Future<UserCredential> signInWithGoogle() async {
  if (!isGoogleSignInSupportedPlatform()) {
    throw UnsupportedError(
      'Google sign-in is not supported on this platform by the google_sign_in package. Use Android, iOS, macOS, or web.',
    );
  }

  if (kIsWeb && GoogleAuthConfig.webClientId.isEmpty) {
    throw StateError(
      'Set GOOGLE_WEB_CLIENT_ID with --dart-define before using Google sign-in on web.',
    );
  }

  await _ensureGoogleSignInInitialized();

  final googleAccount = await GoogleSignIn.instance.authenticate(
    scopeHint: const <String>['email', 'profile'],
  );

  final googleAuth = googleAccount.authentication;
  final idToken = googleAuth.idToken;
  if (idToken == null) {
    throw FirebaseAuthException(
      code: 'missing-id-token',
      message: 'Google sign-in did not return an ID token.',
    );
  }

  final credential = GoogleAuthProvider.credential(
    idToken: idToken,
  );

  return FirebaseAuth.instance.signInWithCredential(credential);
}

bool isGoogleSignInSupportedPlatform() {
  if (kIsWeb) {
    return true;
  }

  return switch (defaultTargetPlatform) {
    TargetPlatform.android => true,
    TargetPlatform.iOS => true,
    TargetPlatform.macOS => true,
    TargetPlatform.fuchsia => false,
    TargetPlatform.linux => false,
    TargetPlatform.windows => false,
  };
}