import 'package:flutter/material.dart';

class Content extends StatelessWidget {
  const Content({super.key});

  @override
  Widget build(BuildContext context) {
    // Keeping your app's consistent premium corporate palette
    const Color backgroundNavy = Color.fromARGB(255, 5, 29, 95);
    const Color surfaceSlate = Color(0xFF1E293B);
    const Color vibrantBlue = Color(0xFF3B82F6);

    return Scaffold(
      backgroundColor: backgroundNavy,
      appBar: AppBar(
        title: const Text("Content Marketing", style: TextStyle(fontWeight: FontWeight.bold)),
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
                    "MODULE 5",
                    style: TextStyle(color: vibrantBlue, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Value Distribution & Media",
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // --- Core Definition Block ---
            const Text(
              "What is Content Marketing?",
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
                "Content marketing is the strategic business process of creating and distributing valuable, relevant, and consistent material—such as blogs, videos, and social media posts—to attract and retain a clearly defined audience, ultimately driving profitable customer action.",
                style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
              ),
            ),
            const SizedBox(height: 28),

            // --- Content Formats & Pillars ---
            const Text(
              "Core Content Verticals",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildContentPillar(
              icon: Icons.article,
              title: "Educational Content (Blogs & Guides)",
              description: "Building brand authority by solving direct customer problems through insightful long-form writing.",
            ),
            _buildContentPillar(
              icon: Icons.video_library,
              title: "Video & Visual Asset Production",
              description: "Capturing dynamic engagement using short-form video formats, infographics, and storytelling structures.",
            ),
            _buildContentPillar(
              icon: Icons.send_time_extension,
              title: "Consistency & Distribution Channels",
              description: "Setting up publishing rhythms across email networks and web assets to keep audiences hooked.",
            ),
          ],
        ),
      ),
    );
  }

  // Consistent helper widget for a clean, scannable codebase
  Widget _buildContentPillar({required IconData icon, required String title, required String description}) {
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