class AuthService {
  AuthService._internal();

  static final AuthService _instance = AuthService._internal();

  factory AuthService() => _instance;

  final Map<String, String> _users = {};

  String? _currentUser;

  String? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  Future<String?> register(String username, String password) async {
    final key = username.trim().toLowerCase();

    _users[key] = password;
    _currentUser = key;

    return null;
  }

  Future<String?> login(String username, String password) async {
    final key = username.trim().toLowerCase();

    if (!_users.containsKey(key)) {
      return 'No account found for this username.';
    }

    if (_users[key] != password) {
      return 'Incorrect password.';
    }

    _currentUser = key;

    return null;
  }

  Future<void> logout() async {
    _currentUser = null;
  }
}
