import 'package:firebase_auth/firebase_auth.dart';

String mapFirebaseAuthException(FirebaseAuthException e) {
  switch (e.code) {
    case 'weak-password':
      return 'Password is too weak';

    case 'email-already-in-use':
      return 'Email already in use';

    case 'user-not-found':
      return 'User not found';

    case 'wrong-password':
      return 'Wrong password';

    default:
      return 'Something went wrong';
  }
}