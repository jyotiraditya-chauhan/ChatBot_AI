import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashViewModel {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void checkUserLoggedIn(BuildContext context) {
    final User? user = _auth.currentUser;
    if (user != null) {
      // User is logged in, navigate to the chat screen
      context.go('/chat');
    } else {
      // User is not logged in, navigate to the login screen
      context.go('/authenticationView');
    }
  }
}
