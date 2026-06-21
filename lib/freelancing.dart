import 'package:flutter/material.dart';

class Freelancing extends StatelessWidget {
  const Freelancing({super.key});

  @override
  Widget build(BuildContext context) {
    // Keeping your app's consistent premium corporate palette
    const Color backgroundNavy = Color.fromARGB(255, 5, 29, 95);
    const Color surfaceSlate = Color(0xFF1E293B);
    const Color vibrantBlue = Color(0xFF3B82F6);

    return Scaffold(
      backgroundColor: backgroundNavy,
      appBar: AppBar(
        title: const Text("Freelancing", style: TextStyle(fontWeight: FontWeight.bold)),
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
                    "MODULE 4",
                    style: TextStyle(color: vibrantBlue, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Global Skill Monetization",
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // --- Core Definition Block ---
            const Text(
              "What is Freelancing?",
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
                "Freelancing is a dynamic form of self-employment where you offer specialized services to multiple clients on a contract or project basis, rather than committing to a single full-time employer.",
                style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
              ),
            ),
            const SizedBox(height: 28),

            // --- Freelancing Core Ecosystem ---
            const Text(
              "Top Freelancing Landscapes",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildFreelancingPillar(
              icon: Icons.badge,
              title: "Upwork & Contract Platforms",
              description: "Submit custom proposals to active client job postings and secure hourly or fixed-price contracts.",
            ),
            _buildFreelancingPillar(
              icon: Icons.storefront,
              title: "Fiverr & Service Marketplaces",
              description: "Productize your digital marketing skills into distinct gigs that clients can buy instantly.",
            ),
            _buildFreelancingPillar(
              icon: Icons.gavel,
              title: "Proposal Crafting",
              description: "Learn how to stand out from competitors by drafting winning proposals that address client problems.",
            ),
          ],
        ),
      ),
    );
  }

  // Unified helper widget to keep the codebase clean, readable, and dry
  Widget _buildFreelancingPillar({required IconData icon, required String title, required String description}) {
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