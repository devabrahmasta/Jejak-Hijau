

// TODO: Implementasi lengkap oleh developer fitur auth

import '../../../services/supabase_service.dart';
import '../domain/user_model.dart';


class AuthRemoteSource {
  const AuthRemoteSource(this._supabaseService);

  final SupabaseService _supabaseService;



  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    // TODO: Implementasi
    final response = await _supabaseService.signInWithEmail(
      email: email,
      password: password,
    );

    final user = response.user;
    if (user == null) {
      throw Exception('Login gagal: user null');
    }

    return UserModel(
      id: user.id,
      email: user.email ?? email,
      alias: user.userMetadata?['alias'] as String?,
      avatarUrl: user.userMetadata?['avatar_url'] as String?,
      createdAt: DateTime.tryParse(user.createdAt),
    );
  }


  Future<UserModel> signUp({
    required String email,
    required String password,
    required String alias,
  }) async {
    // TODO: Implementasi lengkap
    final response = await _supabaseService.signUpWithEmail(
      email: email,
      password: password,
      metadata: {'alias': alias},
    );

    final user = response.user;
    if (user == null) {
      throw Exception('Registrasi gagal: user null');
    }

    return UserModel(
      id: user.id,
      email: user.email ?? email,
      alias: alias,
      createdAt: DateTime.tryParse(user.createdAt),
    );
  }


  Future<void> signOut() async {
    await _supabaseService.signOut();
  }


  Future<UserModel?> fetchUserProfile(String userId) async {
    // TODO: Implementasi fetch dari tabel profiles Supabase






    throw UnimplementedError('fetchUserProfile belum diimplementasi');
  }
}
