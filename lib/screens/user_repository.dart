class UserRepository {
  // Simulierter Benutzerspeicher (E-Mail → Passwort)
  static final Map<String, String> _registeredUsers = {};

  // Speichert den zuletzt eingeloggten Benutzer
  static String? lastLoggedInUser;

  /// Registriert einen Benutzer (gibt false zurück, wenn E-Mail bereits existiert)
  static bool register(String email, String password) {
    if (_registeredUsers.containsKey(email)) return false;
    _registeredUsers[email] = password;
    return true;
  }

  /// Versucht, den Benutzer mit E-Mail + Passwort einzuloggen
  static bool login(String email, String password) {
    final isValid = _registeredUsers[email] == password;
    if (isValid) {
      lastLoggedInUser = email;
    }
    return isValid;
  }

  /// Gibt true zurück, wenn E-Mail bereits registriert ist
  static bool userExists(String email) {
    return _registeredUsers.containsKey(email);
  }

  /// Gibt das Passwort zu einer E-Mail zurück (nur zum Testen/debuggen)
  static String? getPassword(String email) {
    return _registeredUsers[email];
  }

  /// Leert alle gespeicherten Benutzer (optional für Tests)
  static void reset() {
    _registeredUsers.clear();
    lastLoggedInUser = null;
  }
}
