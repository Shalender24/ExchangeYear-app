import '../auth_repository.dart';
import '../../models/user.dart';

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
    
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password cannot be empty.');
    }
    
    // Mock user creation for login
    _currentUser = User(
      id: '1',
      name: 'Exchange Student',
      email: email,
      role: 'aspiring', // default role for mock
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
    
    if (name.isEmpty || email.isEmpty || password.isEmpty || role.isEmpty) {
      throw Exception('All fields must be provided.');
    }
    
    _currentUser = User(
      id: '1',
      name: name,
      email: email,
      role: role,
    );
    
    return _currentUser!;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }
}
