import '../models/user_model.dart';

class AuthService {
  // Mock Database
  final List<User> _users = [
    User(
      email: 'admin@netops.com',
      name: 'Administrator',
      role: UserRole.admin,
    ),
    User(email: 'noc@netops.com', name: 'NOC Operator', role: UserRole.noc),
    User(
      email: 'tech@netops.com',
      name: 'Field Technician',
      role: UserRole.teknisi,
    ),
    User(email: 'cs@netops.com', name: 'CS Agent', role: UserRole.cs),
  ];

  // Hardcoded passwords for simplicity
  final Map<String, String> _passwords = {
    'admin@netops.com': 'admin123',
    'noc@netops.com': 'noc123',
    'tech@netops.com': 'tech123',
    'cs@netops.com': 'cs123',
  };

  Future<User> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    final userIndex = _users.indexWhere(
      (u) => u.email.toLowerCase() == email.toLowerCase(),
    );

    if (userIndex == -1) {
      throw Exception('Email tidak ditemukan');
    }

    if (_passwords[email.toLowerCase()] != password) {
      throw Exception('Kata sandi salah');
    }

    return _users[userIndex];
  }
}
