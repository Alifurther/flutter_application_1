import 'package:flutter/material.dart';
import 'auth_services.dart';
import 'updateusername.dart';
import 'updatepassword.dart';
import 'deleteaccount.dart';
import 'login.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium theme colors matching your Slate/Navy aesthetic
    const Color primaryNavy = Color(0xFF0F172A);
    const Color premiumGold = Color(0xFFF59E0B);

    // Mock active user session data (Replace with your actual authServices values)
    final String currentUserName = "User123ali";
    final String currentUserEmail = "ali@network.com";
    final String currentUserPhone = "+234 800 000 0000";
    final bool isPremiumSubscriber = true; // Set dynamically from backend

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
                color: isPremiumSubscriber ? premiumGold.withOpacity(0.15) : Colors.white10,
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentUserName,
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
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
                ],
              ),
            ),
            const SizedBox(height: 24),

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
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) =>  DeleteMyAccount())),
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
                    onPressed: () {
                      authServices.value.signout();
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const Login()),
                        (route) => false,
                      );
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
  Widget _buildActionButton(BuildContext context, {required String label, required IconData icon, required VoidCallback onTap}) {
    return Card(
      color: Colors.white.withOpacity(0.05),
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.blueAccent, size: 20),
        title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right, color: Colors.white30, size: 18),
      ),
    );
  }
}