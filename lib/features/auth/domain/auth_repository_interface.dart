



import 'user_model.dart';
import '../../../core/errors/failure.dart';


abstract interface class IAuthRepository {


  Future<(UserModel?, Failure?)> signIn({
    required String email,
    required String password,
  });


  Future<(UserModel?, Failure?)> signUp({
    required String email,
    required String password,
    required String alias,
  });


  Future<Failure?> signOut();


  Future<(UserModel?, Failure?)> getCurrentUser();


  Stream<UserModel?> watchAuthState();
}
