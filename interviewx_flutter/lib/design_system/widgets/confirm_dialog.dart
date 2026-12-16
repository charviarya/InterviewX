import 'package:flutter/material.dart';

import 'app_button.dart';

/// Yes/no confirmation. Returns true only when the user confirms.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        AppButton(
            label: 'Cancel',
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.pop(ctx, false)),
        AppButton(
            label: confirmLabel,
            variant:
                destructive ? AppButtonVariant.danger : AppButtonVariant.primary,
            onPressed: () => Navigator.pop(ctx, true)),
      ],
    ),
  );
  return result ?? false;
}

/// Confirmation that requires typing [phrase] exactly (used for irreversible
/// actions such as deleting an account).
Future<bool> showTypeToConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String phrase,
  required String confirmLabel,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (_) => _TypeToConfirmDialog(
        title: title,
        message: message,
        phrase: phrase,
        confirmLabel: confirmLabel),
  );
  return result ?? false;
}

/// Owns its controller, so it is disposed only after the dialog (including its
/// closing animation) is gone.
class _TypeToConfirmDialog extends StatefulWidget {
  final String title;
  final String message;
  final String phrase;
  final String confirmLabel;
  const _TypeToConfirmDialog({
    required this.title,
    required this.message,
    required this.phrase,
    required this.confirmLabel,
  });

  @override
  State<_TypeToConfirmDialog> createState() => _TypeToConfirmDialogState();
}

class _TypeToConfirmDialogState extends State<_TypeToConfirmDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${widget.message} Type ${widget.phrase} to confirm.'),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(labelText: 'Type ${widget.phrase}'),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        AppButton(
            label: 'Cancel',
            variant: AppButtonVariant.ghost,
            onPressed: () => Navigator.pop(context, false)),
        AppButton(
          label: widget.confirmLabel,
          variant: AppButtonVariant.danger,
          onPressed: _controller.text.trim() == widget.phrase
              ? () => Navigator.pop(context, true)
              : null,
        ),
      ],
    );
  }
}
