import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fullauth/ContentScreen.dart';
import 'package:fullauth/Homepage.dart';
import 'package:fullauth/SignupPage.dart';
import 'package:fullauth/authservice.dart';
class AuthLayOut extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AuthService>(
      valueListenable: authServices,
      builder: (context, authService, _) {
        return StreamBuilder<User?>(
          stream: authService.authStateChange,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            // 👉 Just return the appropriate subtree
            if (snapshot.hasData) {
              return ContentScreen();
            } else {
              return HomePage();
            }
          },
        );
      },
    );
  }
}


