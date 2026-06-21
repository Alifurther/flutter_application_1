import 'package:flutter/material.dart';

class Socialmedia extends StatelessWidget {
  const Socialmedia({super.key});

  @override
  Widget build(BuildContext context) {
    // Keeping your app's consistent premium corporate palette
    const Color backgroundNavy = Color.fromARGB(255, 5, 29, 95);
    const Color surfaceSlate = Color(0xFF1E293B);
    const Color vibrantBlue = Color(0xFF3B82F6);

    return Scaffold(
      backgroundColor: backgroundNavy,
      appBar: AppBar(
        title: const Text("Social Media Marketing", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Course Header Banner ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [surfaceSlate, Color(0xFF334155)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "MODULE 2",
                    style: TextStyle(color: vibrantBlue, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "SMM & Brand Interaction",
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // --- Core Definition Block ---
            const Text(
              "What is SMM?",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: surfaceSlate,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white10),
              ),
              child: const Text(
                "Social media marketing (SMM) is the strategic deployment of social media platforms to interact with customers to build brands, increase sales, and drive meaningful website traffic.",
                style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
              ),
            ),
            const SizedBox(height: 28),

            // --- Strategic Pillars ---
            const Text(
              "Key Components of SMM",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildSmmPillar(
              icon: Icons.campaign,
              title: "Content Strategy",
              description: "Planning and creating engaging text, image, and video content that triggers audience engagement.",
            ),
            _buildSmmPillar(
              icon: Icons.forum,
              title: "Community Management",
              description: "Interacting directly with subscribers, responding to feedback, and building brand loyalty.",
            ),
            _buildSmmPillar(
              icon: Icons.ads_click,
              title: "Paid Advertising",
              description: "Running highly targetable conversion campaigns via Facebook, Instagram, or LinkedIn Ads.",
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget to keep the codebase perfectly clean, dry, and professional
  Widget _buildSmmPillar({required IconData icon, required String title, required String description}) {
    return Card(
      color: const Color(0xFF1E293B),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blueAccent.withValues(alpha: 0.15),
          child: Icon(icon, color: const Color(0xFF60A5FA)),
        ),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(description, style: const TextStyle(color: Colors.white60, fontSize: 12, height: 1.4)),
        ),
      ),
    );
  }
}