import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/content.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/freelancing.dart';
import 'package:flutter_application_1/intro.dart';
import 'package:flutter_application_1/searchengine.dart';
import 'package:flutter_application_1/socialmedia.dart';
import 'profile.dart';
import 'subscription_page.dart';
import 'tutor_onboarding_dashboard.dart';
import 'module_quiz_page.dart';
import 'auth_layout.dart';
import 'login.dart'; // Ensure your interactive Login screen file is imported

void main() async {
  // 1. Ensure internal framework channels are bound before native calls
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Safely initialize Firebase with your platform configuration options
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 3. Fire up the application layout gateway
  runApp(const MyApp());
}

// Root application wrapper providing the MaterialApp configuration
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Academy App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark, // Keeps text readable against deep blue backgrounds
        useMaterial3: true,
      ),
      // App dynamically boots to AuthLayout. If no user session is cached, 
      // it handles displaying your Login view immediately.
      home: const AuthLayout(widgetIfNotConnected: Login()), 
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Elegant deep palette styling matching your profile layout
    const Color cardBackground = Color(0xFF1E293B); 
    const Color premiumGold = Color(0xFFF59E0B);

    // Mock variable to simulate user premium tier (Set to true or false)
    final bool isPremiumUser = false; 

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 5, 29, 95),
      appBar: AppBar(
        title: const Text("Academy Dashboard", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: const Icon(Icons.account_circle, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Profile()),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        children: [
          // --- Module 1: Introduction ---
          _buildModuleCard(
            context,
            title: "INTRODUCTION",
            subtitle: "Basics of Digital Marketing",
            leadingIcon: Icons.ads_click,
            trailingIcon: Icons.insights,
            cardColor: cardBackground,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Introduction())),
          ),

          // --- Module 2: SMM ---
          _buildModuleCard(
            context,
            title: "SOCIAL MEDIA MARKETING",
            subtitle: "Channels of Social Media Marketing",
            leadingIcon: Icons.share,
            trailingIcon: Icons.campaign,
            cardColor: cardBackground,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Socialmedia())),
          ),

          // --- Module 3: SEO ---
          _buildModuleCard(
            context,
            title: "SEARCH ENGINE OPTIMIZATION",
            subtitle: "Optimizing Search & Organic Growth",
            leadingIcon: Icons.manage_search,
            trailingIcon: Icons.trending_up,
            cardColor: cardBackground,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Searchengine())),
          ),

          // --- Module 4: Freelancing (Gated or Highlighted for Premium) ---
          _buildModuleCard(
            context,
            title: "FREELANCING",
            subtitle: "Upwork, Fiverr & Global Monetization",
            leadingIcon: Icons.laptop_mac,
            trailingIcon: isPremiumUser ? Icons.monetization_on : Icons.lock,
            iconColor: isPremiumUser ? premiumGold : Colors.white60,
            cardColor: cardBackground,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const Freelancing()));
            },
          ),

          // --- Module 5: Content Marketing ---
          _buildModuleCard(
            context,
            title: "CONTENT MARKETING",
            subtitle: "Copywriting & Social Media Branding",
            leadingIcon: Icons.post_add,
            trailingIcon: Icons.read_more,
            cardColor: cardBackground,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Content())),
          ),

          const SizedBox(height: 10),
          const Divider(color: Colors.white10, thickness: 1),
          const SizedBox(height: 10),

          // --- Onboarding Portal Integration ---
          Card(
            color: cardBackground,
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              leading: const Icon(Icons.school_outlined, color: Colors.blueAccent, size: 28),
              title: const Text(
                "Apply as a Mentor",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 0.5),
              ),
              subtitle: const Padding(
                padding: EdgeInsets.only(top: 4.0),
                child: Text(
                  "Host courses and train students", 
                  style: TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TutorOnboardingDashboard()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Unified clean widget helper method
  Widget _buildModuleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData leadingIcon,
    required IconData trailingIcon,
    required Color cardColor,
    required VoidCallback onTap,
    Color iconColor = Colors.white70,
  }) {
    return Card(
      color: cardColor,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        onTap: onTap,
        leading: Icon(leadingIcon, color: Colors.blueAccent, size: 28),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 0.5),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 12)),
        ),
        trailing: Icon(trailingIcon, color: iconColor, size: 20),
      ),
    );
  }
}