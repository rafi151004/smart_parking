import '../models/user_model.dart';

class AuthService {
  AppUser login(String email, String password) {
    // Dummy login
    if (email.contains("admin")) {
      return AppUser(email: email, role: "admin");
    } else {
      return AppUser(email: email, role: "user");
    }
  }
}
