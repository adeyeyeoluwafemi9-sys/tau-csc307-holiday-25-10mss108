import 'package:flutter/material.dart';

import '../logic/cgpa.dart';
import '../models/course.dart';
import '../widgets/course_form.dart';
import '../widgets/course_row.dart';
import '../widgets/gpa_summary.dart';
import '../widgets/page_body.dart';
import '../widgets/panel.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final List<Course> _courses = [];

  @override
  bool get wantKeepAlive => true;

  void _remove(Course course) {
    final index = _courses.indexOf(course);
    setState(() => _courses.removeAt(index));
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: const Text('Course removed'),
          persist: false,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              if (!mounted) return;
              setState(() {
                _courses.insert(index.clamp(0, _courses.length), course);
              });
            },
          ),
        ),
      );
  }

  Future<void> _clearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all courses?'),
        content: const Text('This removes every course from the list.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear all'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(_courses.clear);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(const SnackBar(content: Text('All courses cleared')));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);

    return PageBody(
      children: [
        GpaSummary(
          summary: summarise(_courses),
          courseCount: _courses.length,
        ),
        const SizedBox(height: 16),
        CourseForm(onAdd: (course) => setState(() => _courses.add(course))),
        const SizedBox(height: 24),
        if (_courses.isEmpty)
          Panel(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.menu_book_outlined,
                  size: 32,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text('No courses yet', style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                const Text(
                  'Enter a course’s credit units, pick its grade, then tap '
                  'Add course. Your CGPA updates straight away.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
        else ...[
          Row(
            children: [
              Expanded(
                child: Text('Your courses', style: theme.textTheme.titleMedium),
              ),
              TextButton(onPressed: _clearAll, child: const Text('Clear all')),
            ],
          ),
          const SizedBox(height: 8),
          Panel(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final (index, course) in _courses.indexed) ...[
                  if (index > 0) const Divider(height: 1),
                  CourseRow(
                    key: ObjectKey(course),
                    course: course,
                    title: course.code.isEmpty
                        ? 'Course ${index + 1}'
                        : course.code,
                    onRemove: () => _remove(course),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
