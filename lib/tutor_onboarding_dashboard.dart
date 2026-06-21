import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'database_service.dart';

class TutorOnboardingDashboard extends StatefulWidget {
  const TutorOnboardingDashboard({super.key});

  @override
  State<TutorOnboardingDashboard> createState() => _TutorOnboardingDashboardState();
}

class _TutorOnboardingDashboardState extends State<TutorOnboardingDashboard> {
  final _formKey = GlobalKey<FormState>();
  late final DatabaseService _databaseService;
  bool _isSubmitting = false;

  // Form State Capture Variables
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _portfolioController = TextEditingController();
  String _selectedTrack = "Digital Marketing Optimization";

  // Specialized tracks aligned with premium educational verticals
  final List<String> _mentorshipTracks = [
    "Digital Marketing Optimization",
    "Cross-Platform App Engineering",
    "Attraction Marketing & Growth",
    "Decentralized Asset Management",
  ];

  @override
  void initState() {
    super.initState();
    _databaseService = DatabaseService();
  }

  @override
  void dispose() {
    _experienceController.dispose();
    _bioController.dispose();
    _portfolioController.dispose();
    super.dispose();
  }

  String get _userId => FirebaseAuth.instance.currentUser?.uid ?? "anonymous_tutor";
  String get _userEmail => FirebaseAuth.instance.currentUser?.email ?? "no_email@domain.com";

  Future<void> _submitApplication() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      // Create a clean application payload inside Firebase database structure
      await _databaseService.create(
        path: 'mentor_applications/$_userId',
        data: {
          'applicant_id': _userId,
          'email': _userEmail,
          'specialization_track': _selectedTrack,
          'years_experience': int.tryParse(_experienceController.text.trim()) ?? 0,
          'professional_bio': _bioController.text.trim(),
          'portfolio_url': _portfolioController.text.trim(),
          'application_status': 'pending_review',
          'submission_date': DateTime.now().toIso8601String(),
        },
      );

      _showSnackBar("Application submitted successfully! Our panel will review it.", isError: false);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      _showSnackBar("Submission Blocked: $e", isError: true);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundNavy = Color.fromARGB(255, 4, 22, 58);
    const Color surfaceSlate = Color(0xFF1E293B);

    return Scaffold(
      backgroundColor: backgroundNavy,
      appBar: AppBar(
        title: const Text("Mentorship Portal", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Executive Portal Header Card ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: surfaceSlate,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.blueAccent.withOpacity(0.2)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.workspace_premium_outlined, color: Colors.blueAccent, size: 28),
                            SizedBox(width: 10),
                            Text(
                              "BECOME A BLUEPRINT MENTOR",
                              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Share your expertise with our digital community. Approved mentors gain direct dashboard hosting controls, course deployment privileges, and monetization channels.",
                          style: TextStyle(color: Colors.white60, fontSize: 13, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // --- Track Dropdown Selector ---
                  _buildFieldLabel("Select Core Domain Specialization"),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: surfaceSlate,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedTrack,
                        isExpanded: true,
                        dropdownColor: surfaceSlate,
                        style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                        icon: const Icon(Icons.arrow_drop_down, color: Colors.blueAccent),
                        items: _mentorshipTracks.map((String track) {
                          return DropdownMenuItem<String>(
                            value: track,
                            child: Text(track),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) setState(() => _selectedTrack = value);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // --- Experience Counter Field ---
                  _buildFieldLabel("Years of Verified Industry Experience"),
                  TextFormField(
                    controller: _experienceController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: _buildInputDecoration(hint: "e.g., 5", icon: Icons.timeline),
                    validator: (val) => val == null || val.trim().isEmpty ? "Please specify your years of experience" : null,
                  ),
                  const SizedBox(height: 20),

                  // --- Portfolio / Professional Link Field ---
                  _buildFieldLabel("Professional Portfolio or LinkedIn URL"),
                  TextFormField(
                    controller: _portfolioController,
                    keyboardType: TextInputType.url,
                    style: const TextStyle(color: Colors.white),
                    decoration: _buildInputDecoration(hint: "https://linkedin.com/in/username", icon: Icons.link),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) return "Please supply a profile reference link";
                      if (!val.trim().startsWith("http")) return "Enter a valid URL containing http:// or https://";
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // --- Comprehensive Biography Field ---
                  _buildFieldLabel("Professional Biography & Track Records"),
                  TextFormField(
                    controller: _bioController,
                    maxLines: 4,
                    style: const TextStyle(color: Colors.white),
                    decoration: _buildInputDecoration(
                      hint: "Describe your professional path, core technical skill sets, and experience working with or training digital creators...",
                      icon: Icons.article_outlined,
                    ),
                    validator: (val) => val == null || val.trim().length < 20 ? "Biography statement must contain at least 20 characters" : null,
                  ),
                  const SizedBox(height: 36),

                  // --- Application Submit Action Trigger ---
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
                      onPressed: _isSubmitting ? null : _submitApplication,
                      child: const Text("Submit Mentorship Application", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          
          // Network Action Interceptor Screen Layer
          if (_isSubmitting)
            Container(
              color: Colors.black45,
              child: const Center(child: CircularProgressIndicator.adaptive(valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent))),
            ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
    );
  }

  InputDecoration _buildInputDecoration({required String hint, required IconData icon}) {
    return InputDecoration(
      fillColor: const Color(0xFF1E293B),
      filled: true,
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white30, fontSize: 13, height: 1.4),
      prefixIcon: Icon(icon, color: Colors.blueAccent, size: 20),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.redAccent)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.redAccent, width: 1.5)),
    );
  }

  void _showSnackBar(String message, {required bool isError}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.redAccent : Colors.teal,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}