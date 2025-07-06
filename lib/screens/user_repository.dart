class UserRepository {
  static final Map<String, Map<String, String?>> _users = {};
  static String? _currentUserEmail;

  static Map<String, String?>? get lastLoggedInUser {
    if (_currentUserEmail == null) {
      return null;
    }
    return _users[_currentUserEmail!];
  }

  static bool login(String email, String password) {
    if (_users.containsKey(email) && _users[email]!['password'] == password) {
      _currentUserEmail = email;
      return true;
    }
    return false;
  }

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
      'licenseClass': licenseClass ?? 'Nicht angegeben',
      'email': email,
      'profileImagePath': null,
    };

    // ** THE FIX IS HERE **
    // After registering, automatically log the user in by setting the current user email.
    _currentUserEmail = email;

    print("User registered and logged in successfully: ${_users[email]}");
  }

  static void updateProfileImagePath(String path) {
    if (_currentUserEmail != null && _users.containsKey(_currentUserEmail)) {
      _users[_currentUserEmail!]!['profileImagePath'] = path;
    }
  }

  static void logout() {
    _currentUserEmail = null;
  }
}
