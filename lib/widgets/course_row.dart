import 'package:flutter/material.dart';

import '../models/course.dart';
import '../theme/app_theme.dart';

class CourseRow extends StatelessWidget {
  const CourseRow({
    super.key,
    required this.course,
    required this.title,
    required this.onRemove,
  });

  final Course course;
  final String title;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.only(left: 16, right: 4),
      leading: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppTheme.ink,
          border: Border.all(color: scheme.outlineVariant),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          course.grade.letter,
          style: const TextStyle(
            color: AppTheme.amber,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      title: Text(title),
      subtitle: Text(
        'Units: ${course.units}, points: ${course.gradePoints}',
        style: const TextStyle(fontFeatures: AppTheme.tabular),
      ),
      trailing: IconButton(
        tooltip: 'Remove course',
        icon: const Icon(Icons.delete_outline),
        onPressed: onRemove,
      ),
    );
  }
}
