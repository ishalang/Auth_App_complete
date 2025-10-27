Future<String?> resetPassword({required String email}) async {
  try {
    await _auth.sendPasswordResetEmail(email: email.trim());
    return null;
  } on FirebaseAuthException catch (e) {
    return _handleAuthException(e);
  }
}