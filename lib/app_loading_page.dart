import 'package:flutter/material.dart';

class AppLoadingPage extends StatelessWidget {
  const AppLoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Reusing the app's signature corporate dark navy palette
    const Color backgroundNavy = Color.fromARGB(255, 4, 22, 58);

    return Scaffold(
      backgroundColor: backgroundNavy,
      body: SafeArea(
        child: Stack(
          children: [
            // --- Centered Core Branding & Loading State ---
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // App branding logo/icon placement
                  const Icon(
                    Icons.campaign,
                    color: Colors.white,
                    size: 72,
                  ),
                  const SizedBox(height: 24),
                  
                  // Adaptive indicator (automatically switches style on iOS/Android)
                  const CircularProgressIndicator.adaptive(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                  ),
                ],
              ),
            ),

            // --- Footer Identity Tag ---
            const Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Text(
                "DIGITAL MARKETING BLUEPRINT",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white30,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}