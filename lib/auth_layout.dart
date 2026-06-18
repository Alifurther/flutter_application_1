import 'package:flutter/material.dart';
import 'auth_services.dart';
import 'app_loading_page.dart';
import 'dashboard.dart';
import 'login.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, this.widgetIfNotConnected});

  final Widget? widgetIfNotConnected;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AuthServices>(
      valueListenable: authServices,
      builder: (context, currentAuthService, _) {
        return StreamBuilder(
          stream: currentAuthService.authStateChanges,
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
      },
    );
  }
}