import 'package:flutter/material.dart';

import '../models/student_profile.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.profile});

  final StudentProfile profile;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final photo = profile.photoAsset;

    return Semantics(
      label: 'Photo of ${profile.fullName}',
      image: true,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: scheme.outlineVariant, width: 1.5),
        ),
        child: CircleAvatar(
          radius: 42,
          backgroundColor: scheme.primaryContainer,
          foregroundColor: scheme.onPrimaryContainer,
          foregroundImage: photo == null ? null : AssetImage(photo),
          onForegroundImageError: photo == null ? null : (error, stack) {},
          child: Text(
            profile.initials,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
