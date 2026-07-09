abstract class AuthPort {
  Future<void> signIn({required String email, required String password});
  Future<void> signUp({required String email, required String password});
  Future<void> signOut();
  Stream<String?> get authStateChanges;
  String? get currentUserEmail;
  String? get currentUserId;
}

class AuthFailure implements Exception {
  final String message;
  AuthFailure(this.message);
}
