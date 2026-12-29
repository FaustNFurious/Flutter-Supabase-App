import 'package:app/core/auth_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthViewModel extends ChangeNotifier {

  final AuthService _authService = AuthService();

  bool isLoading = false;
  Session? session;

  AuthViewModel() {
    session = _authService.currentSession;
  }

  // Metodo per il login
  Future<void> login(String email, String password) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await _authService.signIn(email, password);
      session = response.session;
    } 
    catch (e) {
      print('Errore Login $e');
    }

    isLoading = false;
    notifyListeners();
  }

  // Metodo per la registrazione
  Future<void> register(String email, String password) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await _authService.signUp(email, password);
      session = response.session;
    } 
    catch (e) {
      print('Errore Registrazione $e');
    }

    isLoading = false;
    notifyListeners();
  }

  // Metodo per il logout
  Future<void> logout() async {
    await _authService.signOut();
    session = null;
    notifyListeners();
  }

}