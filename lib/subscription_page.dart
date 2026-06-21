import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'database_service.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  late final DatabaseService _databaseService;
  bool _isProcessing = false;

  // Subscription Tier Data Definitions
  final List<Map<String, dynamic>> _tiers = [
    {
      'title': 'Bronze Blueprint',
      'price': 5000, // Amount in NGN
      'description': 'Essential foundational access to core digital systems.',
      'features': ['Access to Module 1 & 2', 'Community Chat Access', 'Basic Layout Templates'],
      'color': Colors.amber.shade700,
    },
    {
      'title': 'Silver Blueprint',
      'price': 15000,
      'description': 'Our most popular tier for growing digital marketers.',
      'features': ['Unlock All 5 Core Modules', 'Weekly Live Q&A Sessions', 'Verified Certificate Track', 'Direct Peer Repositories'],
      'color': Colors.grey.shade400,
      'isPopular': true,
    },
    {
      'title': 'Gold Mentorship',
      'price': 35000,
      'description': 'Full scale operational acceleration & personal coaching.',
      'features': ['Everything in Silver Track', '1-on-1 Direct Brand Consulting', 'SkillHub Campaign Templates', 'Lifetime Premium Updates'],
      'color': const Color(0xFFFFD700),
    },
  ];

  @override
  void initState() {
    super.initState();
    _databaseService = DatabaseService();
  }

  String get _userId {
    return FirebaseAuth.instance.currentUser?.uid ?? "guest_user";
  }

  // Pure Database Activation Flow (Paystack Gateway Dependencies Removed)
  Future<void> _handleSubscriptionSelection(Map<String, dynamic> tier) async {
    setState(() => _isProcessing = true);

    try {
      // Simulating a minor network processing delay
      await Future.delayed(const Duration(milliseconds: 800));

      // Generate a mock transaction reference token locally
      final String genericReference = "SUB_${DateTime.now().millisecondsSinceEpoch}";

      // Directly update the Student Profile Database status natively
      await _databaseService.update(
        path: 'student_progress/$_userId/billing',
        data: {
          'tier': tier['title'],
          'amount_paid': tier['price'],
          'reference': genericReference, 
          'payment_date': DateTime.now().toIso8601String(),
          'status': 'active',
        },
      );

      _showSnackBar("Access Granted! Welcome to ${tier['title']}.");
      if (mounted) Navigator.pop(context);
    } catch (e) {
      _showSnackBar("Database Sync Error: $e");
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundNavy = Color.fromARGB(255, 4, 22, 58);
    const Color surfaceSlate = Color(0xFF1E293B);

    return Scaffold(
      backgroundColor: backgroundNavy,
      appBar: AppBar(
        title: const Text("Upgrade Workspace", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "CHOOSE YOUR BLUEPRINT TIER",
                  style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Unlock professional tools to scale your digital agency.",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const SizedBox(height: 24),

                // Map out tiers cleanly
                ..._tiers.map((tier) => _buildSubscriptionCard(tier, surfaceSlate)).toList(),
              ],
            ),
          ),
          if (_isProcessing)
            Container(
              color: Colors.black54,
              child: Center(
                child: CircularProgressIndicator(color: Colors.blueAccent),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionCard(Map<String, dynamic> tier, Color surfaceColor) {
    final bool isPopular = tier['isPopular'] ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPopular ? Colors.blueAccent : Colors.white10,
          width: isPopular ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isPopular) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.blueAccent, borderRadius: BorderRadius.circular(20)),
              child: const Text("MOST POPULAR", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
            const SizedBox(height: 10),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tier['title'],
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: tier['color']),
              ),
              Text(
                "₦${tier['price'].toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(tier['description'], style: const TextStyle(color: Colors.white60, fontSize: 13)),
          const Divider(height: 24, color: Colors.white10),
          
          // Render features list
          ...((tier['features'] as List<String>).map((feat) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_outline, color: Colors.tealAccent, size: 16),
                    const SizedBox(width: 8),
                    Expanded(child: Text(feat, style: const TextStyle(color: Colors.white70, fontSize: 13))),
                  ],
                ),
              ))),
              
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isPopular ? Colors.blueAccent : Colors.transparent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: const BorderSide(color: Colors.blueAccent),
                ),
                elevation: 0,
              ),
              onPressed: () => _handleSubscriptionSelection(tier),
              child: Text(
                isPopular ? "Activate ${tier['title']}" : "Select ${tier['title']}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF1E293B),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}