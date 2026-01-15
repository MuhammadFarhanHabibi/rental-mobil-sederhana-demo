// lib/utils/auth_service.dart
class AuthService {
  // In-memory user store for now. Replace with secure storage or server in production.
  static final List<Map<String, String>> _users = [
    {'email': 'admin@rental.com', 'password': '12345', 'role': 'admin'},
  ];

  // Returns role (e.g., 'admin' or 'user') on success, or null on failure.
  static Future<String?> login(String email, String password) async {
    final user = _users.cast<Map<String, String>?>().firstWhere(
      (u) => u != null && u['email'] == email && u['password'] == password,
      orElse: () => null,
    );
    if (user == null) return null;
    return user['role'];
  }

  // Registers a new user. Returns true on success, false if email already exists.
  static Future<bool> register(String email, String password) async {
    final exists = _users.any((u) => u['email'] == email);
    if (exists) return false;
    _users.add({'email': email, 'password': password, 'role': 'user'});
    return true;
  }
}
