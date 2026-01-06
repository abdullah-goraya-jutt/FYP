import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/View/change_password.dart';
import 'package:flutter_application_1/View/edit_profile.dart';
import 'package:flutter_application_1/View/login.dart';
import 'package:flutter_application_1/services/auth_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final Future<bool> _avatarExistsFuture;

  @override
  void initState() {
    super.initState();
    _avatarExistsFuture = _assetExists('assets/profile.jpg');
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthController.instance.state.user;
    final displayName = user?.name ?? 'User';
    final displayEmail = user?.email ?? 'user@example.com';

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0A0E21), Color(0xFF111D4A)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              children: [
                // Custom Header with Working Back Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: _buildCircleIcon(Icons.arrow_back_ios_new),
                    ),
                    const Text(
                      "Profile",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),

                const SizedBox(height: 40),

                // Main Profile Card
                _buildMainProfileCard(context),

                const SizedBox(height: 30),

                // Account Information Card
                _buildAccountInfoCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Circle Icons for Header
  Widget _buildCircleIcon(IconData icon, {bool isBlue = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isBlue ? const Color(0xFF246BFD) : Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 22),
    );
  }

  // Main Profile Card with Photo, Name, Email & Buttons
  Widget _buildMainProfileCard(BuildContext context) {
    final user = AuthController.instance.state.user;
    final displayName = user?.name ?? 'User';
    final displayEmail = user?.email ?? 'user@example.com';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
      ),
      child: Column(
        children: [
          // Profile Photo with Camera Edit Button
          FutureBuilder<bool>(
            future: _avatarExistsFuture,
            builder: (context, snapshot) {
              final hasAvatar = snapshot.data == true;
              return Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 70,
                    backgroundColor: const Color(0xFF246BFD),
                    backgroundImage: hasAvatar ? const AssetImage('assets/profile.jpg') : null,
                    child: hasAvatar
                        ? null
                        : const Icon(Icons.person, size: 80, color: Colors.white70),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFF246BFD),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFF246BFD),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 20),

          // Name
          Text(
            displayName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // Email with Icon
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.alternate_email, color: Colors.white54, size: 18),
              const SizedBox(width: 8),
              Text(
                displayEmail,
                style: const TextStyle(color: Colors.white54, fontSize: 16),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // EDIT PROFILE Button (with glow)
          _buildProfileButton(
            label: "EDIT PROFILE",
            icon: Icons.edit_outlined,
            backgroundColor: const Color(0xFF246BFD),
            hasGlow: true,
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfilePage()),
              );
              if (mounted) setState(() {});
            },
          ),

          const SizedBox(height: 16),

          // CHANGE PASSWORD
          _buildProfileButton(
            label: "CHANGE PASSWORD",
            icon: Icons.lock_outline,
            backgroundColor: Colors.grey.withOpacity(0.3),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChangePasswordPage()),
              );
            },
          ),

          const SizedBox(height: 16),

          // LOG OUT (Red)
          _buildProfileButton(
            label: "LOG OUT",
            icon: Icons.logout,
            backgroundColor: const Color(0xFFE74C3C).withOpacity(0.3),
            textColor: const Color(0xFFE74C3C),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  backgroundColor: const Color(0xFF1E1E2D),
                  title: const Text("Log Out?", style: TextStyle(color: Colors.white)),
                  content: const Text("Are you sure you want to log out?", style: TextStyle(color: Colors.white70)),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
                    TextButton(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await AuthController.instance.logout();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginScreen()),
                          (_) => false,
                        );
                      },
                      child: const Text("Log Out", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // Account Information Card
  Widget _buildAccountInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.info_outline, color: Colors.blueAccent, size: 24),
              SizedBox(width: 12),
              Text(
                "Account Information",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoRow("Member Since", "January 2024"),
          const Divider(color: Colors.white10, height: 32),
          _buildInfoRow("Account Type", "Premium", valueColor: Colors.blueAccent),
          const Divider(color: Colors.white10, height: 32),
          _buildInfoRow("Connected Devices", "8 Devices"),
        ],
      ),
    );
  }

  // Info Row
  Widget _buildInfoRow(String label, String value, {Color valueColor = Colors.white}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 16),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // Reusable Action Button
  Widget _buildProfileButton({
    required String label,
    required IconData icon,
    required Color backgroundColor,
    Color textColor = Colors.white,
    bool hasGlow = false,
    VoidCallback? onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: onTap ?? () {},
        icon: Icon(icon, color: textColor, size: 24),
        label: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 17,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.8,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          elevation: hasGlow ? 12 : 0,
          shadowColor: hasGlow ? backgroundColor.withOpacity(0.6) : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }

  Future<bool> _assetExists(String path) async {
    try {
      await rootBundle.load(path);
      return true;
    } catch (_) {
      return false;
    }
  }
}