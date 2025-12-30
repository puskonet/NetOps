enum UserRole {
  admin,
  noc,
  teknisi,
  cs,
}

class User {
  final String email;
  final String name;
  final UserRole role;

  User({
    required this.email,
    required this.name,
    required this.role,
  });

  String get roleName {
    switch (role) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.noc:
        return 'Network Operations Center';
      case UserRole.teknisi:
        return 'Teknisi';
      case UserRole.cs:
        return 'Customer Service';
    }
  }
}
