import '../models/user.dart';

abstract class AuthRepository {
  Future<User?> getCurrentUser();
  Future<User> login(String email, String password);
  Future<User> register({
    required String name, 
    required String email, 
    required String password,
    required String role,
    String? documentPath,
  });
  Future<void> logout();
}
