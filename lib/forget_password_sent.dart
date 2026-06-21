import 'package:flutter/material.dart';

class ForgetPasswordSent extends StatelessWidget {
  const ForgetPasswordSent({super.key});

  @override
  Widget build(BuildContext context) {
    const Color backgroundNavy = Color.fromARGB(255, 5, 29, 95);
    const Color surfaceSlate = Color(0xFF1E293B);

    return Scaffold(
      backgroundColor: backgroundNavy,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- Success Visual Indicator ---
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: surfaceSlate,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.blueAccent.withValues(alpha: 0.3), width: 2),
                  ),
                  child: const Icon(
                    Icons.mark_email_read,
                    color: Colors.blueAccent,
                    size: 64,
                  ),
                ),
                const SizedBox(height: 32),

                // --- Confirmation Text ---
                const Text(
                  "Check Your Inbox",
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  "A secure password reset link has been successfully dispatched to your email address. Please follow the instructions in the email to restore account access.",
                  style: TextStyle(color: Colors.white60, fontSize: 14, height: 1.5),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // --- Return Action Button ---
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0F172A), // Premium Dark Slate Text
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text(
                      "Back to Login",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}