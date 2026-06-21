import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_services.dart'; // Points to your updated AuthServices class
import 'app_loading_page.dart';
import 'dashboard.dart';
import 'login.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, this.widgetIfNotConnected});

  final Widget? widgetIfNotConnected;

  @override
  Widget build(BuildContext context) {
    // Instantiate your streamlined service directly
    final AuthServices authService = AuthServices();

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        Widget targetWidget;

        // --- 1. Evaluate Current Authentication Connection States ---
        if (snapshot.connectionState == ConnectionState.waiting) {
          targetWidget = const AppLoadingPage(key: ValueKey('loading_page'));
        } else if (snapshot.hasData) {
          targetWidget = const Dashboard(key: ValueKey('app_dashboard'));
        } else {
          // Fallback directly onto the interactive primary workspace login path
          targetWidget = widgetIfNotConnected ?? const Login(key: ValueKey('login_page'));
        }

        // --- 2. Render Smooth Fluid Transition Styles Between States ---
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          switchInCurve: Curves.easeInOutCubic,
          switchOutCurve: Curves.easeInOutCubic,
          child: targetWidget,
        );
      },
    );
  }
}