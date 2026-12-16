import 'package:flutter/material.dart';

enum AppButtonVariant { primary, secondary, ghost, danger }

/// The only button style used in the app: one place to change look and feel,
/// with a built-in loading state that also blocks double submits.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;
  final bool loading;
  final bool expand;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.loading = false,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    final VoidCallback? handler = enabled ? onPressed : null;

    final child = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (loading)
          const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2))
        else if (icon != null)
          Icon(icon, size: 18),
        if (loading || icon != null) const SizedBox(width: 8),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );

    final scheme = Theme.of(context).colorScheme;
    return switch (variant) {
      AppButtonVariant.primary =>
        FilledButton(onPressed: handler, child: child),
      AppButtonVariant.secondary =>
        OutlinedButton(onPressed: handler, child: child),
      AppButtonVariant.ghost => TextButton(onPressed: handler, child: child),
      AppButtonVariant.danger => FilledButton(
          onPressed: handler,
          style: FilledButton.styleFrom(
              backgroundColor: scheme.error, foregroundColor: scheme.onError),
          child: child),
    };
  }
}
