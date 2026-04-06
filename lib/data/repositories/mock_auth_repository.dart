import 'auth_repository.dart';
import '../models/user.dart';

class MockAuthRepository implements AuthRepository {
  User? _currentUser;

  @override
  Future<User?> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _currentUser;
  }

  @override
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = User(
      id: '123',
      name: 'John Doe',
      email: email,
      role: 'current',
      verificationStatus: 'approved',
    );
    return _currentUser!;
  }

  @override
  Future<User> register({
    required String name, 
    required String email, 
    required String password,
    required String role,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = User(
      id: '456',
      name: name,
      email: email,
      role: role,
      verificationStatus: role == 'aspiring' ? 'not_required' : 'pending',
    );
    return _currentUser!;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
  }
}
