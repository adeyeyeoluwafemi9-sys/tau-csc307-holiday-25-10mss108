import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../logic/cgpa.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import 'panel.dart';

class CourseForm extends StatefulWidget {
  const CourseForm({super.key, required this.onAdd});

  final ValueChanged<Course> onAdd;

  @override
  State<CourseForm> createState() => _CourseFormState();
}

class _CourseFormState extends State<CourseForm> {
  final _formKey = GlobalKey<FormState>();
  final _code = TextEditingController();
  final _units = TextEditingController();
  final _codeFocus = FocusNode();
  Grade _grade = Grade.a;
  // Turned on after a failed submit so errors clear as the user fixes them.
  bool _showErrors = false;

  @override
  void dispose() {
    _code.dispose();
    _units.dispose();
    _codeFocus.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      setState(() => _showErrors = true);
      return;
    }
    widget.onAdd(
      Course(
        code: _code.text.trim(),
        units: int.parse(_units.text.trim()),
        grade: _grade,
      ),
    );
    _code.clear();
    _units.clear();
    setState(() => _showErrors = false);
    _codeFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Panel(
      child: Form(
        key: _formKey,
        autovalidateMode: _showErrors
            ? AutovalidateMode.always
            : AutovalidateMode.disabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('New course', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('code'),
              controller: _code,
              focusNode: _codeFocus,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.next,
              inputFormatters: [LengthLimitingTextInputFormatter(20)],
              decoration: const InputDecoration(
                labelText: 'Course code (optional)',
                hintText: 'CSC 307',
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('units'),
              controller: _units,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              style: const TextStyle(fontFeatures: AppTheme.tabular),
              decoration: const InputDecoration(
                labelText: 'Credit units',
                hintText: '1 to $maxCreditUnits',
              ),
              validator: validateUnits,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            Text('Grade', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            SegmentedButton<Grade>(
              showSelectedIcon: false,
              expandedInsets: EdgeInsets.zero,
              style: SegmentedButton.styleFrom(padding: EdgeInsets.zero),
              segments: [
                for (final g in Grade.values)
                  ButtonSegment(value: g, label: Text(g.letter)),
              ],
              selected: {_grade},
              onSelectionChanged: (set) => setState(() => _grade = set.first),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.add),
              label: const Text('Add course'),
            ),
          ],
        ),
      ),
    );
  }
}
