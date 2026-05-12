


import 'package:supabase_flutter/supabase_flutter.dart';



class SupabaseService {
  SupabaseService._();

  static final SupabaseService _instance = SupabaseService._();
  static SupabaseService get instance => _instance;




  SupabaseClient get supabaseClient => Supabase.instance.client;




  User? get currentUser => supabaseClient.auth.currentUser;


  Session? get currentSession => supabaseClient.auth.currentSession;


  bool get isAuthenticated => currentUser != null;


  Stream<AuthState> get authStateChanges =>
      supabaseClient.auth.onAuthStateChange;




  SupabaseQueryBuilder table(String tableName) =>
      supabaseClient.from(tableName);




  StorageFileApi bucket(String bucketName) =>
      supabaseClient.storage.from(bucketName);



  // TODO: Tambahkan method untuk subscribe ke realtime channel





  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }


  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    Map<String, dynamic>? metadata,
  }) async {
    return supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: metadata,
    );
  }


  Future<void> signOut() async {
    await supabaseClient.auth.signOut();
  }


  Future<AuthResponse> refreshSession() async {
    return supabaseClient.auth.refreshSession();
  }
}
