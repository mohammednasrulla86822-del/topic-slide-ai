import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final SupabaseClient client = Supabase.instance.client;

  // Authentication
  Future<AuthResponse> signIn(String email, String password) async {
    return await client.auth.signInWithPassword(
        email: email, password: password);
  }

  Future<AuthResponse> signUp(String email, String password,
      {Map<String, dynamic>? data}) async {
    return await client.auth.signUp(
        email: email, password: password, data: data);
  }

  Future<void> signOut() async {
    await client.auth.signOut();
  }
// Add database methods here
}
