import 'dart:developer';
import 'package:bakery_shop/feature/data/repositories/auth/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService implements AuthRepository {
  final _client = Supabase.instance.client;
  @override
  Future<void> signIn(String email, String password) async {
    await _client.auth.signInWithPassword(email: email, password: password);
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  @override
  Future<void> signUp(String username, String email, String password) async {
    final user = await _client.auth.signUp(email: email, password: password);
    if (user.user != null) {
      await _client.from('profiles').insert({
        'id': user.user!.id,
        'username': username,
      });
    }
  }

  @override
  User? get currentUser => _client.auth.currentUser;

  @override
  Stream<void> get authStateChanges => _client.auth.onAuthStateChange;

  @override
  Future<String> getSession() async {
    return _client.auth.currentSession!.accessToken;
  }

  @override
  Future<String?> getRole() async {
    try {
      log('currentUser: ${currentUser}');
      final userId = currentUser?.id;
      log('userId: $userId');
      if (userId == null) {
        log('userId is null — returning null');
        return null;
      }
      final response = await _client
          .from("profiles")
          .select("role_id")
          .eq("id", userId)
          .single();

      log("Auth Service role: $response");
      log("role_id value: ${response['role_id']}");
      return response['role_id']?.toString();
    } catch (e) {
      log("Get Role Error: $e");
      return null;
    }
  }

  @override
  Future<void> changeEmailAndPassword(
    String newEmail,
    String newPassword,
  ) async {
    final change = await _client.auth.updateUser(
      UserAttributes(email: newEmail, password: newPassword),
    );
    log('AuthService : Email and password changed successfully');
  }
  
  @override
  Future<void> resetPassword(String email) async {
    final resetPass = await _client.auth.resetPasswordForEmail(email);
    log('AuthService : Password reseted successfully');
  }
  
  @override
  Future<void> resetEmail(String email) async {
    final resetEmail = await _client.auth.updateUser(UserAttributes(
      email: email
    ));
    log("AuthService: Email reseted successfully");
  }
}
