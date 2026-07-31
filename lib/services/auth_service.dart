import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient supabase = Supabase.instance.client;

Future<AuthResponse> register({
  required String email,
  required String password,
}) async {
  final response = await supabase.auth.signUp(
    email: email,
    password: password,
  );

  print('User: ${response.user}');
  print('Session: ${response.session}');

  return response;
}

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    return await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> logout() async {
    await supabase.auth.signOut();
  }

  User? get currentUser => supabase.auth.currentUser;
}