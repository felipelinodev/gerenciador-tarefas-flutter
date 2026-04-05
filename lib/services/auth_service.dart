class UserData {
  final String name;
  final String email;
  final String password;

  UserData({
    required this.name,
    required this.email,
    required this.password,
  });
}

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final Map<String, UserData> _users = {};
  UserData? _currentUser;

  UserData? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  String? register(String name, String email, String password) {
    if (name.trim().isEmpty) return 'Nome é obrigatório';
    if (email.trim().isEmpty) return 'E-mail é obrigatório';
    if (!email.contains('@')) return 'E-mail inválido';
    if (password.length < 6) return 'Senha deve ter no mínimo 6 caracteres';
    if (_users.containsKey(email)) return 'E-mail já cadastrado';

    _users[email] = UserData(
      name: name.trim(),
      email: email.trim(),
      password: password,
    );
    return null;
  }

  String? login(String email, String password) {
    if (email.trim().isEmpty) return 'E-mail é obrigatório';
    if (password.isEmpty) return 'Senha é obrigatória';

    final user = _users[email.trim()];
    if (user == null) return 'Usuário não encontrado';
    if (user.password != password) return 'Senha incorreta';

    _currentUser = user;
    return null;
  }

  void logout() {
    _currentUser = null;
  }
}
