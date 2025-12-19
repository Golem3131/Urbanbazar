class UrbanBazarFirebaseException implements Exception {
  final String code;

  UrbanBazarFirebaseException(this.code);

  String get message {
    switch (code) {
      case 'permission-denied':
        return 'You do not have permission to perform this action.';
      case 'unavailable':
        return 'The server is currently unavailable. Please try again later.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'The account already exists for that email.';
      case 'invalid-email':
        return 'The email address is malformed.';
      case 'user-not-found':
        return 'Invalid login details. User not found';
      case 'wrong-password':
        return 'Incorrect password. Please check your password and try again.';
      case 'email-already-exist':
        return 'The email address you entered is already exist. Please use a different email address.';
      default:
        return 'A Firebase error occurred. Please try again.';
    }
  }
}

class UrbanBazarFormatException implements Exception {
  const UrbanBazarFormatException();

  String get message => 'Invalid data format.';
}

class UrbanBazarPlatformException implements Exception {
  final String code;

  UrbanBazarPlatformException(this.code);

  String get message {
    switch (code) {
      case 'network_error':
        return 'Network error. Please check your internet connection.';
      case 'device_not_supported':
        return 'This feature is not supported on your device.';
        case 'user-not-found':
        return 'No user found for the given email and UID';
      default:
        return 'A platform error occurred. Please try again.';
    }
  }
}

class UrbanBazarFirebaseAuthException implements Exception {
  final String code;
  late final String message;

  UrbanBazarFirebaseAuthException(this.code) {
    message = _getMessageFromCode(code);
  }

  String _getMessageFromCode(String code) {
    switch (code) {
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'user-not-found':
        return 'No user found for this email.';
      case 'wrong-password':
        return 'The password is incorrect.';
      case 'email-already-in-use':
        return 'This email is already in use.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled.';
      default:
        return 'An unknown error occurred: $code';
    }
  }

  @override
  String toString() => message;
}
