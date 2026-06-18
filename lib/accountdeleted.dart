import 'package:flutter/material.dart';
import 'login.dart';

class AccountDeleted extends StatelessWidget {
  const AccountDeleted({super.key});

  @override
  Widget build(BuildContext context) {
    const Color backgroundNavy = Color.fromARGB(255, 4, 22, 58);

    return Scaffold(
      backgroundColor: backgroundNavy,
      // Using an empty clean AppBar or hiding it completely ensures they can't click "back"
      appBar: AppBar(
        automaticallyImplyLeading: false, 
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- Success Acknowledgment Visual Icon ---
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xFF1E293B),
                  child: Icon(
                    Icons.check_circle_outline,
                    color: Colors.redAccent, // Highlights that an irreversible action finished safely
                    size: 48,
                  ),
                ),
                const SizedBox(height: 28),

                // --- Confirmation Messages ---
                const Text(
                  'Account Removed',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your profile, dashboard progress, and enrollment access data have been successfully deleted from our records.',
                  style: TextStyle(color: Colors.white60, fontSize: 14, height: 1.5),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // --- Action Button to Complete Flow ---
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0F172A),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    onPressed: () {
                      // Fully purge the routing loop history stacks
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const Login()),
                        (route) => false,
                      );
                    },
                    child: const Text(
                      'Return to Login',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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