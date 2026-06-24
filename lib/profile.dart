import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_services.dart'; // Modernized AuthServices file
import 'updateusername.dart';
import 'updatepassword.dart';
import 'deleteaccount.dart';
// --- IMPORT YOUR SUBSCRIPTION PAGE HERE ---
import 'subscription_page.dart'; 

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium theme colors matching your Slate/Navy aesthetic
    const Color primaryNavy = Color(0xFF0F172A);
    const Color premiumGold = Color(0xFFF59E0B);

    // 1. Fetch live user data directly via the streamlined AuthServices layer
    final AuthServices authService = AuthServices();
    final User? user = authService.currentUser;

    final String currentUserName = user?.displayName ?? "Blueprint Student";
    final String currentUserEmail = user?.email ?? "No email found";
    
    // Fallback if phone is not set up on your Firebase instance yet
    final String currentUserPhone = user?.phoneNumber ?? "Not Linked"; 
    
    // Set dynamically from your database setup or premium architecture logic
    final bool isPremiumSubscriber = true; 

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 4, 22, 58),
      appBar: AppBar(
        title: const Text("Account Settings", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // --- Premium / Free Status Badge Header ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isPremiumSubscriber ? premiumGold.withAlpha(38) : Colors.white10,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isPremiumSubscriber ? premiumGold : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isPremiumSubscriber ? Icons.workspace_premium : Icons.account_circle,
                    color: isPremiumSubscriber ? premiumGold : Colors.white70,
                    size: 40,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentUserName,
                          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isPremiumSubscriber ? "Premium Mentorship Active" : "Free Tier Member",
                          style: TextStyle(
                            color: isPremiumSubscriber ? premiumGold : Colors.white60,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // --- PREMIUM SUBSCRIPTION GATEWAY ACTION ---
            _buildActionButton(
              context,
              label: isPremiumSubscriber ? "Manage Subscription Plans" : "Upgrade to Premium Membership",
              icon: Icons.star_purple500_rounded,
              iconColor: premiumGold, // Gives it a standout premium treatment
              onTap: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const SubscriptionPage()),
              ),
            ),
            const SizedBox(height: 14),

            // --- User Information Cards ---
            _buildInfoCard("Full Name", currentUserName, Icons.person),
            _buildInfoCard("Email Address", currentUserEmail, Icons.email),
            _buildInfoCard("Phone Number", currentUserPhone, Icons.phone),
            
            const SizedBox(height: 24),
            const Divider(color: Colors.white24),
            const SizedBox(height: 12),

            // --- Account Modification Actions ---
            _buildActionButton(
              context,
              label: "Update Username",
              icon: Icons.edit,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ChangeUsername())),
            ),
            _buildActionButton(
              context,
              label: "Change Password",
              icon: Icons.lock_reset,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ChangePassword())),
            ),
            
            const SizedBox(height: 24),

            // --- Danger Zone / Session Controls ---
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      side: const BorderSide(color: Colors.redAccent),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DeleteMyAccount())),
                    icon: const Icon(Icons.delete_forever, size: 18),
                    label: const Text("Delete Account"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primaryNavy,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () async {
                      // 1. Pop the Profile page out of view to reveal the root stack layer
                      Navigator.of(context).popUntil((route) => route.isFirst);
                      
                      // 2. Direct decoupled async call to terminate the active session context
                      await authService.signout();
                    },
                    icon: const Icon(Icons.logout, size: 18),
                    label: const Text("Logout", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for clean, structured data display
  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Card(
      color: const Color(0xFF1E293B), // Modern slate background card
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.white70),
        title: Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
        subtitle: Text(value, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
      ),
    );
  }

  // Helper method for profile routing buttons
  Widget _buildActionButton(
    BuildContext context, {
    required String label, 
    required IconData icon, 
    required VoidCallback onTap,
    Color iconColor = Colors.blueAccent, // Default blue accent value added
  }) {
    return Card(
      color: Colors.white.withAlpha(13),
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: iconColor, size: 20),
        title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right, color: Colors.white30, size: 18),
      ),
    );
  }
}