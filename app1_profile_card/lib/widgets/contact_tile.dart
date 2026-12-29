import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A contact row that copies its value to the clipboard when tapped.
class ContactTile extends StatelessWidget {
  const ContactTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.copiedMessage,
  });

  final IconData icon;
  final String label;
  final String value;
  final String copiedMessage;

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(copiedMessage),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Icon(icon, color: scheme.primary),
      title: Text(
        label,
        style: theme.textTheme.bodySmall
            ?.copyWith(color: scheme.onSurfaceVariant),
      ),
      subtitle: Text(value, style: theme.textTheme.bodyLarge),
      trailing: Icon(
        Icons.copy_outlined,
        size: 20,
        color: scheme.onSurfaceVariant,
        semanticLabel: 'Copy',
      ),
      onTap: () => _copy(context),
    );
  }
}
