import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';
import 'profile_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          final scheme = Theme.of(context).colorScheme;
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: scheme.primary),
            ),
          );
        }
        if (snapshot.hasData && snapshot.data != null) {
          return ProfileScreen();
        }
        return LoginScreen();
      },
    );
  }
}