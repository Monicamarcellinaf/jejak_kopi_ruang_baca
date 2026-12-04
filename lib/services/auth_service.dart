class AuthService {
  final Map<String, String> _users = {
    'monica@example.com': '123456',
  };

  bool login(String email, String password) {
    final savedPassword = _users[email.trim().toLowerCase()];
    return savedPassword != null && savedPassword == password;
  }

  bool register(String email, String password) {
    final key = email.trim().toLowerCase();
    if (key.isEmpty || password.length < 6) return false;
    if (_users.containsKey(key)) return false;
    _users[key] = password;
    return true;
  }
}
