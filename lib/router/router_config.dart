
import 'package:authentication_ui/core/auth/view/authentication_ui.dart';
import 'package:authentication_ui/core/auth/view/splash_screen.dart';
import 'package:authentication_ui/router/router.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/view/forget_password.dart';
import '../core/auth/view/login_view.dart';
import '../core/auth/view/new_password.dart';
import '../core/auth/view/otp_verification.dart';
import '../core/auth/view/password_changed.dart';
import '../core/auth/view/signup_view.dart';
import '../core/chat/view/chat_screen.dart';

final router = GoRouter(routes: [
  GoRoute(
    path: Routers.splashScreen.path,
    name: Routers.splashScreen.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: SplashScreen());
    },
  ),
  GoRoute(
    path: Routers.chatScreen.path,
    name: Routers.chatScreen.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: ChatScreen());
    },
  ),
  GoRoute(
    path: Routers.loginView.path,
    name: Routers.loginView.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: LoginView());
    },
  ),
  GoRoute(
    path: Routers.signuppage.path,
    name: Routers.signuppage.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: SignupPage());
    },
  ),
  GoRoute(
    path: Routers.forgetpassword.path,
    name: Routers.forgetpassword.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: ForgetPasswordPage());
    },
  ),
  GoRoute(
    path: Routers.newpassword.path,
    name: Routers.newpassword.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: NewPasswordPage());
    },
  ),
  GoRoute(
    path: Routers.otpverification.path,
    name: Routers.otpverification.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: OtpVerificationPage());
    },
  ),
  GoRoute(
    path: Routers.passwordchanges.path,
    name: Routers.passwordchanges.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: PasswordChangesPage());
    },
  ),
   GoRoute(
    path: Routers.authenticationView.path,
    name: Routers.authenticationView.name,
    pageBuilder: (context, state) {
      return const CupertinoPage(child: AuthenticationUI());
    },
  )
]);
