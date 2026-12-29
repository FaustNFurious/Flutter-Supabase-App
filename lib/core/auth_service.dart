import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {

  final SupabaseClient _client = Supabase.instance.client;

  // Metodo per registrare un nuovo utente
  Future<AuthResponse> signUp(String email, String password) async {
    return await _client.auth.signUp(email: email, password: password);
  }
  // Metodo per il login utente
  Future<AuthResponse> signIn(String email, String password) async {
    return await _client.auth.signInWithPassword(email: email, password: password);
  }
  // Metodo per il logout utente
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Session? get currentSession => _client.auth.currentSession;

}