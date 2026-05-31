import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  // Register Customer
  Future<String?> register({
    required String phone,
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      // Daftar via Supabase Auth
      final response = await supabase.auth.signUp(
        email: email,
        password: password,
        data: {'phone': phone, 'full_name': fullName},
      );

      if (response.user != null) {
        // Simpan ke tabel users
        await supabase.from('users').insert({
          'id': response.user!.id,
          'email': email,
          'phone': phone,
          'full_name': fullName,
        });
        return null; // Sukses
      }
      return 'Gagal mendaftar';
    } catch (e) {
      return e.toString();
    }
  }

  // Login
  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await supabase.auth.signInWithPassword(email: email, password: password);
      return null; // Sukses
    } catch (e) {
      return 'Email atau password salah';
    }
  }

  // Logout
  Future<void> logout() async {
    await supabase.auth.signOut();
  }

  // Cek user sudah login
  bool isLoggedIn() {
    return supabase.auth.currentUser != null;
  }
}
