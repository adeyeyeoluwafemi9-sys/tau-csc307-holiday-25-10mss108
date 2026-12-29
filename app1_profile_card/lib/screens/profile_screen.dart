import 'package:flutter/material.dart';

import '../models/student_profile.dart';
import '../widgets/contact_tile.dart';
import '../widgets/id_card.dart';
import '../widgets/section_card.dart';
import '../widgets/theme_switch.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.profile,
    required this.onDarkModeChanged,
  });

  final StudentProfile profile;
  final ValueChanged<bool> onDarkModeChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student ID'),
        actions: [
          ThemeSwitch(onChanged: onDarkModeChanged),
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  IdCard(profile: profile),
                  const SizedBox(height: 24),
                  SectionCard(
                    title: 'About',
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        profile.bio,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.copyWith(height: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SectionCard(
                    title: 'Contact',
                    child: Column(
                      children: [
                        ContactTile(
                          icon: Icons.email_outlined,
                          label: 'Email',
                          value: profile.email,
                          copiedMessage: 'Copied email to clipboard',
                        ),
                        const Divider(indent: 56),
                        ContactTile(
                          icon: Icons.phone_outlined,
                          label: 'Phone',
                          value: profile.phone,
                          copiedMessage: 'Copied phone number to clipboard',
                        ),
                        const Divider(indent: 56),
                        ContactTile(
                          icon: Icons.code,
                          label: 'GitHub',
                          value: profile.github,
                          copiedMessage: 'Copied GitHub handle to clipboard',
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
