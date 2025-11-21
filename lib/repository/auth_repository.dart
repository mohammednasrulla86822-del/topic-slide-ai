import '../services/supabase_service.dart';

class AuthRepository {
  final SupabaseService _service = SupabaseService();

  Future<void> login(String email, String password) async {
    await _service.signIn(email, password);
  }

  Future<void> signup(String email, String password) async {
    await _service.signUp(email, password);
  }

  Future<void> signOut() async {
    await _service.signOut();
  }
}
