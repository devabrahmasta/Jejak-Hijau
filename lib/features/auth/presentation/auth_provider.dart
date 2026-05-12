


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/auth_remote_source.dart';
import '../data/auth_repository.dart';
import '../domain/auth_repository_interface.dart';
import '../domain/user_model.dart';
import '../../../core/errors/failure.dart';
import '../../../services/supabase_service.dart';

part 'auth_provider.g.dart';



@riverpod
AuthRemoteSource authRemoteSource(Ref ref) {
  return AuthRemoteSource(SupabaseService.instance);
}

@riverpod
IAuthRepository authRepository(Ref ref) {
  return AuthRepository(
    ref.watch(authRemoteSourceProvider),
    SupabaseService.instance,
  );
}



@riverpod
Stream<UserModel?> authState(Ref ref) {
  return ref.watch(authRepositoryProvider).watchAuthState();
}




class AuthState {
  const AuthState({
    this.isLoading = false,
    this.error,
    this.user,
  });

  final bool isLoading;
  final String? error;
  final UserModel? user;

  AuthState copyWith({
    bool? isLoading,
    String? error,
    UserModel? user,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      user: user ?? this.user,
    );
  }
}

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() => const AuthState();


  Future<bool> signIn({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, error: null);

    final (user, failure) = await ref.read(authRepositoryProvider).signIn(
          email: email,
          password: password,
        );

    if (failure != null) {
      state = state.copyWith(isLoading: false, error: failure.message);
      return false;
    }

    state = state.copyWith(isLoading: false, user: user);
    return true;
  }


  Future<bool> signUp({
    required String email,
    required String password,
    required String alias,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final (user, failure) = await ref.read(authRepositoryProvider).signUp(
          email: email,
          password: password,
          alias: alias,
        );

    if (failure != null) {
      state = state.copyWith(isLoading: false, error: failure.message);
      return false;
    }

    state = state.copyWith(isLoading: false, user: user);
    return true;
  }


  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);
    await ref.read(authRepositoryProvider).signOut();
    state = const AuthState();
  }

  void clearError() => state = state.copyWith(error: null);
}
