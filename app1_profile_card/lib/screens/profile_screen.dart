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
        title: const Row(
          children: [
            Icon(Icons.school),
            SizedBox(width: 8),
            Flexible(
              child: Text('Student Profile', overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: [
          Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          const SizedBox(width: 8),
          Switch(value: isDark, onChanged: onThemeChanged),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: const Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    PhotoHeader(
                      initials: 'AE',
                      imagePath: 'assets/profile.jpg',
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
                      child: Column(
                        children: [
                          NameAndDetails(
                            name: 'Adeyemo Emmanuel Aduramigba',
                            matricNumber: '24/10MSS081',
                            department: 'Software Engineering',
                            level: '300 Level',
                          ),
                          Divider(height: 32),
                          SectionTitle(
                            icon: Icons.person_outline,
                            title: 'About Me',
                          ),
                          SizedBox(height: 8),
                          Text(
                            "I'm a 300-level Software Engineering student "
                                'with an interest in mobile app development. '
                                "I'm learning Flutter and enjoy turning ideas "
                                'into useful apps.',
                            style: TextStyle(height: 1.5),
                          ),
                          Divider(height: 32),
                          SectionTitle(
                            icon: Icons.contact_page_outlined,
                            title: 'Contact Information',
                          ),
                          SizedBox(height: 8),
                          ContactTile(
                            icon: Icons.email_outlined,
                            value: 'adeyemo.emmanuel@st.tau.edu.ng',
                          ),
                          ContactTile(
                            icon: Icons.phone_outlined,
                            value: '07069534141',
                          ),
                          ContactTile(
                            icon: Icons.code,
                            value: 'github.com/Emmanuel23-coder',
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
      ),
    );
  }
}