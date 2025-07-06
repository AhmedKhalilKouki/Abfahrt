class UserRepository {
  // A simple in-memory map to store user data.
  static final Map<String, Map<String, String>> _users = {};
  static String? _currentUserEmail;

  // New getter to retrieve the currently logged-in user's data.
  static Map<String, String>? get lastLoggedInUser {
    if (_currentUserEmail == null) {
      return null;
    }
    return _users[_currentUserEmail!];
  }

  /// Logs a user in and sets them as the current user.
  static bool login(String email, String password) {
    if (_users.containsKey(email) && _users[email]!['password'] == password) {
      _currentUserEmail = email; // Set the current user on login
      return true;
    }
    return false;
  }

  /// Registers a new user with their personal details.
  static void register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String dob,
    required String address,
    required String phone,
    required String? licenseClass,
  }) {
    if (_users.containsKey(email)) {
      print("User with this email already exists.");
      return;
    }

    _users[email] = {
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'dob': dob,
      'address': address,
      'phone': phone,
      'licenseClass': licenseClass ?? 'Not Specified',
      'email': email, // Also store the email in the user map
    };
    print("User registered successfully: ${_users[email]}");
  }

  /// Logs the current user out.
  static void logout() {
    _currentUserEmail = null;
  }
}
