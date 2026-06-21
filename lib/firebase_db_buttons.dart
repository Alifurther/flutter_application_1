import 'package:flutter/material.dart';
import 'database_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DbBlueprintActions extends StatefulWidget {
  const DbBlueprintActions({super.key});

  @override
  State<DbBlueprintActions> createState() => _DbBlueprintActionsState();
}

class _DbBlueprintActionsState extends State<DbBlueprintActions> {
  late final DatabaseService _databaseService;
  
  // Dynamically reading the authenticated student's unique ID token
  String get _userId {
    final User? user = FirebaseAuth.instance.currentUser;
    return user?.uid ?? 'guest_user';
  }

  @override
  void initState() {
    super.initState();
    _databaseService = DatabaseService();
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundNavy = Color.fromARGB(255, 4, 22, 58);
    const Color surfaceSlate = Color(0xFF1E293B);

    return Scaffold(
      backgroundColor: backgroundNavy,
      appBar: AppBar(
        title: const Text(
          "Academy Data Sync",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Info Header Card ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: surfaceSlate,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "DATABASE ACTION CENTER",
                    style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Target Node: student_progress/$_userId",
                    style: const TextStyle(color: Colors.white70, fontSize: 13, fontFamily: 'monospace'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 1. INITIALIZE PROGRESS (CREATE)
            _buildActionButton(
              label: 'Initialize Course Progress',
              icon: Icons.playlist_add,
              color: Colors.blueAccent,
              onPressed: () async {
                try {
                  await _databaseService.create(
                    path: 'student_progress/$_userId',
                    data: {
                      'student_id': _userId,
                      'current_module': 'Module 1: Introduction to Freelancing',
                      'completion_percentage': 0,
                      'last_updated': DateTime.now().toIso8601String(),
                    },
                  );
                  _showSnackBar("Success: Progress record initialized!");
                } catch (e) {
                  _showSnackBar("Initialization Error: $e");
                }
              },
            ),
            const SizedBox(height: 14.0),

            // 2. FETCH STATUS (READ)
            _buildActionButton(
              label: 'Fetch Student Progress Data',
              icon: Icons.cloud_download_outlined,
              color: Colors.tealAccent,
              onPressed: () async {
                try {
                  final snapshot = await _databaseService.read(
                    path: 'student_progress/$_userId',
                  );
                  if (snapshot != null) {
                    _showSnackBar("Success: Progress logs loaded! Check console.");
                    print("--- Student Progress Payload ---");
                    print(snapshot.value);
                  } else {
                    _showSnackBar("Alert: No existing progress log records found.");
                  }
                } catch (e) {
                  _showSnackBar("Fetch Error: $e");
                }
              },
            ),
            const SizedBox(height: 14.0),

            // 3. UPDATE PERCENTAGE (UPDATE)
            _buildActionButton(
              label: 'Advance Progress to Module 3',
              icon: Icons.published_with_changes,
              color: Colors.orangeAccent,
              onPressed: () async {
                try {
                  await _databaseService.update(
                    path: 'student_progress/$_userId',
                    data: {
                      'current_module': 'Module 3: Search Engine Optimization',
                      'completion_percentage': 60,
                      'last_updated': DateTime.now().toIso8601String(),
                    },
                  );
                  _showSnackBar("Success: Progress updated to Module 3!");
                } catch (e) {
                  _showSnackBar("Update Error: $e");
                }
              },
            ),
            const SizedBox(height: 14.0),

            // 4. RESET RECORDS (DELETE)
            _buildActionButton(
              label: 'Reset Progress Track Logs',
              icon: Icons.delete_forever_outlined,
              color: Colors.redAccent,
              onPressed: () async {
                try {
                  await _databaseService.delete(
                    path: 'student_progress/$_userId',
                  );
                  _showSnackBar("Success: Student progress logs purged.");
                } catch (e) {
                  _showSnackBar("Reset Error: $e");
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  // Consistent button factory template matching your premium theme layout
  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E293B),
          foregroundColor: Colors.white,
          elevation: 0,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: color.withValues(alpha: 0.3), width: 1),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icon, color: color, size: 22),
        label: Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.2),
        ),
      ),
    );
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontWeight: FontWeight.w500)),
        backgroundColor: const Color(0xFF1E293B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}