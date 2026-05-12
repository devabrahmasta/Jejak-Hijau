



import '../domain/auth_repository_interface.dart';
import '../domain/user_model.dart';
import '../../../core/errors/failure.dart';
import '../../../services/supabase_service.dart';
import 'auth_remote_source.dart';

class AuthRepository implements IAuthRepository {
  const AuthRepository(this._remoteSource, this._supabaseService);

  final AuthRemoteSource _remoteSource;
  final SupabaseService _supabaseService;

  @override
  Future<(UserModel?, Failure?)> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteSource.signIn(
        email: email,
        password: password,
      );
      return (user, null);
    } catch (e) {
      return (null, AuthFailure(message: e.toString()));
    }
  }

  @override
  Future<(UserModel?, Failure?)> signUp({
    required String email,
    required String password,
    required String alias,
  }) async {
    try {
      final user = await _remoteSource.signUp(
        email: email,
        password: password,
        alias: alias,
      );
      return (user, null);
    } catch (e) {
      return (null, AuthFailure(message: e.toString()));
    }
  }

  @override
  Future<Failure?> signOut() async {
    try {
      await _remoteSource.signOut();
      return null;
    } catch (e) {
      return AuthFailure(message: e.toString());
    }
  }

  @override
  Future<(UserModel?, Failure?)> getCurrentUser() async {
    try {
      final supabaseUser = _supabaseService.currentUser;
      if (supabaseUser == null) return (null, null);

      final user = UserModel(
        id: supabaseUser.id,
        email: supabaseUser.email ?? '',
        alias: supabaseUser.userMetadata?['alias'] as String?,
        avatarUrl: supabaseUser.userMetadata?['avatar_url'] as String?,
        createdAt: DateTime.tryParse(supabaseUser.createdAt),
      );
      return (user, null);
    } catch (e) {
      return (null, AuthFailure(message: e.toString()));
    }
  }

  @override
  Stream<UserModel?> watchAuthState() {
    return _supabaseService.authStateChanges.map((state) {
      final user = state.session?.user;
      if (user == null) return null;
      return UserModel(
        id: user.id,
        email: user.email ?? '',
        alias: user.userMetadata?['alias'] as String?,
        createdAt: DateTime.tryParse(user.createdAt),
      );
    });
  }
}
