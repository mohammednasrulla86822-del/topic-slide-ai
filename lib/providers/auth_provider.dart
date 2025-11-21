import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/local_storage_service.dart';
import '../services/supabase_service.dart';
import '../models/session_model.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;

  String? get error => _error;

  bool get isAuthenticated =>
      LocalStorageService.getString('access_token') != null;

  String? get userEmail {
    // Use Supabase or however your user is stored
    // For example, from Supabase: Supabase.instance.client.auth.currentUser?.email
    return Supabase.instance.client.auth.currentUser?.email;
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final response = await SupabaseService().signIn(email, password);
      if (response.session != null) {
        final sessionModel = SessionModel(
          accessToken: response.session!.accessToken,
          expiresIn: response.session!.expiresIn ?? 0,
          refreshToken: response.session?.refreshToken,
          tokenType: response.session?.tokenType,
          userId: response.user?.id,
          email: response.user?.email,
        );
        await LocalStorageService.saveString(
            'user_id', response.user?.id ?? '');
        await LocalStorageService.saveString(
            'access_token', sessionModel.accessToken);
        await LocalStorageService.saveString(
            'session', sessionModel.toJson().toString());
        print('LOGIN SUCCESS: User ID = ${response.user
            ?.id}, TOKEN = ${sessionModel.accessToken}');
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        print('LOGIN ERROR: user is null');
        _error = 'Invalid credentials';
      }
    } catch (e) {
      print('LOGIN ERROR: $e');
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
    return false;
  }
  // auth_provider.dart – add this method
  Future<void> logout(BuildContext context) async {
    try {
      await SupabaseService().signOut();
      await LocalStorageService.remove('access_token');
      await LocalStorageService.remove('user_id');
      await LocalStorageService.remove('session');

      if (context.mounted) {
        Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
      }
    } catch (e) {
      print('Logout error: $e');
    }
  }

  Future<bool> signup(String email, String password,
      {String? name, String? phone}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final response = await SupabaseService().signUp(email, password, data: {
        if (name != null) 'name': name,
        if (phone != null) 'phone': phone,
      });
      if (response.session != null) {
        final sessionModel = SessionModel(
          accessToken: response.session!.accessToken,
          expiresIn: response.session!.expiresIn ?? 0,
          refreshToken: response.session?.refreshToken,
          tokenType: response.session?.tokenType,
          userId: response.user?.id,
          email: response.user?.email,
        );
        await LocalStorageService.saveString(
            'user_id', response.user?.id ?? '');
        await LocalStorageService.saveString(
            'access_token', sessionModel.accessToken);
        await LocalStorageService.saveString(
            'session', sessionModel.toJson().toString());
        print('SIGNUP SUCCESS: User ID = ${response.user
            ?.id}, TOKEN = ${sessionModel.accessToken}');
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        print('SIGNUP ERROR: user is null');
        _error = 'Signup failed';
      }
    } catch (e) {
      print('SIGNUP ERROR: $e');
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
    return false;
  }
// signOut logic here

  /// Allows provider usage for login, as a Future<bool>.
  Future<bool> providerLogin(String email, String password) =>
      login(email, password);

  /// Allows provider usage for signup, as a Future<bool>.
  Future<bool> providerSignup(String email, String password) =>
      signup(email, password);
}
