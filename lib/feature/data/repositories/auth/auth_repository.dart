import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRepository {
  Future<void> signUp(String username, String email, String password);
  Future<void> signIn(String email, String password);
  Future<void> signOut();
  User? get currentUser;
  Stream<void> get authStateChanges;
  Future<String> getSession();
  Future<String?> getRole();
  Future<void> changeEmailAndPassword(String newEmail,String newPassword);
  Future<void> resetPassword(String email);
  Future<void> resetEmail(String email);
}