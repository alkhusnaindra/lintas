import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacySecurityPage extends StatefulWidget {
  const PrivacySecurityPage({super.key});

  @override
  State<PrivacySecurityPage> createState() => _PrivacySecurityPageState();
}

class _PrivacySecurityPageState extends State<PrivacySecurityPage> {
  bool _biometricEnabled = true;
  bool _privateAccount = false;
  bool _activeStatus = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Privacy & Security',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.black, // Explicitly black for this theme
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionHeader(title: 'Security'),
              const SizedBox(height: 8),
              _PrivacyItem(
                icon: Icons.lock_reset_outlined,
                title: 'Change Password',
                onTap: () => context.push('/change-password'),
              ),
              _PrivacyItem(
                icon: Icons.fingerprint,
                title: 'Biometric Authentication',
                hasSwitch: true,
                value: _biometricEnabled,
                onChanged: (val) {
                  setState(() => _biometricEnabled = val);
                },
              ),
              _PrivacyItem(
                icon: Icons.phonelink_lock_outlined,
                title: 'Two-Factor Authentication',
                onTap: () {},
              ),

              const SizedBox(height: 32),
              _SectionHeader(title: 'Privacy'),
              const SizedBox(height: 8),
              _PrivacyItem(
                icon: Icons.lock_outline,
                title: 'Private Account',
                subtitle:
                    'Only people you approve can see your photos and videos',
                hasSwitch: true,
                value: _privateAccount,
                onChanged: (val) {
                  setState(() => _privateAccount = val);
                },
              ),
              _PrivacyItem(
                icon: Icons.circle_outlined,
                title: 'Activity Status',
                hasSwitch: true,
                value: _activeStatus,
                onChanged: (val) {
                  setState(() => _activeStatus = val);
                },
              ),
              _PrivacyItem(
                icon: Icons.block_outlined,
                title: 'Blocked Accounts',
                onTap: () {},
              ),

              const SizedBox(height: 32),
              _SectionHeader(title: 'Data & History'),
              const SizedBox(height: 8),
              _PrivacyItem(
                icon: Icons.download_outlined,
                title: 'Download Your Data',
                onTap: () {},
              ),
              _PrivacyItem(
                icon: Icons.delete_outline,
                title: 'Delete Account',
                isDestructive: true,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: const Color(0xFFFF3A44),
        ),
      ),
    );
  }
}

class _PrivacyItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool hasSwitch;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final VoidCallback? onTap;
  final bool isDestructive;

  const _PrivacyItem({
    required this.icon,
    required this.title,
    this.subtitle,
    this.hasSwitch = false,
    this.value = false,
    this.onChanged,
    this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: hasSwitch ? () => onChanged?.call(!value) : onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDestructive
                    ? Colors.red.withOpacity(0.1)
                    : Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isDestructive ? Colors.red : Colors.black87,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDestructive ? Colors.red : Colors.black87,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle!,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (hasSwitch)
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: const Color(0xFFFF3A44),
              )
            else
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
