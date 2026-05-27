import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/data/models/user_model.dart';

/// Auth state: holds the current user (null if not authenticated).
class AuthNotifier extends StateNotifier<UserModel?> {
  AuthNotifier() : super(null);

  bool get isAuthenticated => state != null;
  bool get isAdmin => state?.isAdmin ?? false;

  /// Demo login — accepts any credentials.
  Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    state = UserModel(
      id: 'user_001',
      name: 'Alex Morgan',
      email: email,
      phone: '+1 555 123 4567',
      avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&q=80',
      role: email.contains('admin') ? 'admin' : 'user',
      favoriteCarIds: [],
      createdAt: DateTime.now(),
    );
    return true;
  }

  /// Demo register.
  Future<bool> register(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));

    state = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      role: 'user',
      favoriteCarIds: [],
      createdAt: DateTime.now(),
    );
    return true;
  }

  /// Demo Google sign-in.
  Future<bool> googleSignIn() async {
    await Future.delayed(const Duration(milliseconds: 1000));

    state = UserModel(
      id: 'user_google_001',
      name: 'Alex Morgan',
      email: 'alex.morgan@gmail.com',
      avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&q=80',
      role: 'user',
      favoriteCarIds: [],
      createdAt: DateTime.now(),
    );
    return true;
  }

  void logout() {
    state = null;
  }

  void updateUser(UserModel user) {
    state = user;
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, UserModel?>(
  (ref) => AuthNotifier(),
);
