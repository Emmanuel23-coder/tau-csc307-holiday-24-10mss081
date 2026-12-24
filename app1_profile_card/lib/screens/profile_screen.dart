import 'package:flutter/material.dart';

import '../widgets/profile_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student profile'),
        actions: [
          Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          const SizedBox(width: 8),
          Switch(value: isDark, onChanged: onThemeChanged),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileHeader(
                    initials: 'AE',
                    name: 'Adeyemo Emmanuel Aduramigba',
                    department: 'Software Engineering',
                    matricNumber: '24/10MSS081',
                    level: '300',
                  ),
                  SizedBox(height: 12),
                  SectionCard(
                    title: 'About me',
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        "I'm a 300-level Software Engineering student with "
                            'an interest in mobile app development. I\'m learning '
                            'Flutter and enjoy turning ideas into useful apps.',
                        style: TextStyle(height: 1.5),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  SectionCard(
                    title: 'Contact',
                    child: Column(
                      children: [
                        ContactTile(
                          icon: Icons.email_outlined,
                          label: 'Email',
                          value: 'adeyemo.emmanuel@st.tau.edu.ng',
                        ),
                        ContactTile(
                          icon: Icons.phone_outlined,
                          label: 'Phone',
                          value: '07069534141',
                        ),
                        ContactTile(
                          icon: Icons.code,
                          label: 'GitHub',
                          value: 'Emmanuel23-coder',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}