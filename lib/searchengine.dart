import 'package:flutter/material.dart';

class Searchengine extends StatelessWidget {
  const Searchengine({super.key});

  @override
  Widget build(BuildContext context) {
    // Keeping your app's consistent premium corporate palette
    const Color backgroundNavy = Color.fromARGB(255, 5, 29, 95);
    const Color surfaceSlate = Color(0xFF1E293B);
    const Color vibrantBlue = Color(0xFF3B82F6);

    return Scaffold(
      backgroundColor: backgroundNavy,
      appBar: AppBar(
        title: const Text("Search Engine Optimization", style: TextStyle(fontWeight: FontWeight.bold)),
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
                    "MODULE 3",
                    style: TextStyle(color: vibrantBlue, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Organic Search Strategy",
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // --- Core Definition Block ---
            const Text(
              "What is SEO?",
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
                "SEO (Search Engine Optimization) is the systematic process of improving your website's structure, content, and authority so search engines like Google can easily crawl, index, and rank your pages higher in search results.",
                style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
              ),
            ),
            const SizedBox(height: 28),

            // --- Strategic Pillars ---
            const Text(
              "The Three Pillars of SEO",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildSeoPillar(
              icon: Icons.manage_search,
              title: "On-Page SEO",
              description: "Optimizing individual web pages, content copy, headings, and HTML tag sets around specific keyword search terms.",
            ),
            _buildSeoPillar(
              icon: Icons.lan,
              title: "Technical SEO",
              description: "Enhancing structural factors like site responsiveness, page loading speeds, site maps, and clean URL nesting schemas.",
            ),
            _buildSeoPillar(
              icon: Icons.link,
              title: "Off-Page SEO (Authority)",
              description: "Acquiring high-quality external backlink references from trusted domains to signal industry authority to Google.",
            ),
          ],
        ),
      ),
    );
  }

  // Consistent helper widget for a clean, scannable codebase
  Widget _buildSeoPillar({required IconData icon, required String title, required String description}) {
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