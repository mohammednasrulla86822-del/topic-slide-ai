
import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';

class AuthService {
  static final SupabaseClient client = SupabaseClient(
    SupabaseConfig.APIURL, SupabaseConfig.ANONKEY,
  );

  Future<AuthResponse?> signIn(String email, String password) async {
    return await client.auth.signInWithPassword(
        email: email, password: password);
  }

  Future<AuthResponse?> signUp(String email, String password) async {
    return await client.auth.signUp(email: email, password: password);
  }

  Future<void> signOut() async {
    await client.auth.signOut();
  }
}
