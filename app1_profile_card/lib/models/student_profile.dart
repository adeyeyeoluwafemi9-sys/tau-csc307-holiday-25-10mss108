class StudentProfile {
  const StudentProfile({
    required this.fullName,
    required this.matricNumber,
    required this.department,
    required this.level,
    required this.bio,
    required this.email,
    required this.phone,
    required this.github,
    this.photoAsset,
  });

  final String fullName;
  final String matricNumber;
  final String department;
  final String level;
  final String bio;
  final String email;
  final String phone;
  final String github;

  /// Bundled photo path. The initials show when this is null or fails.
  final String? photoAsset;

  /// First letters of the first and last names, used by the avatar.
  String get initials {
    final parts = fullName.trim().split(RegExp(r'\s+'))
      ..removeWhere((part) => part.isEmpty);
    if (parts.isEmpty) return '?';
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return '$first$last'.toUpperCase();
  }

  // Placeholder data: replace with your own details.
  static const sample = StudentProfile(
    fullName: 'Adeyeye Oluwafemi',
    matricNumber: '22/10mss108',
    department: 'Software Engineering',
    level: '300 Level',
    bio: 'Software Engineering student learning to build mobile apps with '
        'Flutter.',
    email: 'adeyeyeoluwafemi9@gmail.com',
    phone: '+234 800 930 2040',
    github: '@your-github-handle',
    photoAsset: 'assets/images/avatar.png',
  );
}
