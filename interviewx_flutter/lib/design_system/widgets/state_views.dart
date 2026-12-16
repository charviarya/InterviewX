import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../tokens.dart';
import 'app_button.dart';

/// Shown while data loads.
class LoadingState extends StatelessWidget {
  final String? message;
  const LoadingState({super.key, this.message});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(Gaps.lg),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const CircularProgressIndicator(),
            if (message != null) ...[
              const SizedBox(height: Gaps.md),
              Text(message!, style: context.text.bodyMedium),
            ],
          ]),
        ),
      );
}

/// Shown when there is nothing to display yet, with an optional next step.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(Gaps.lg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: context.colors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 28, color: context.colors.primary),
              ),
              const SizedBox(height: Gaps.md),
              Text(title,
                  textAlign: TextAlign.center, style: context.text.titleMedium),
              const SizedBox(height: Gaps.sm),
              Text(message,
                  textAlign: TextAlign.center,
                  style: context.text.bodyMedium
                      ?.copyWith(color: context.colors.onSurfaceVariant)),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: Gaps.md),
                AppButton(label: actionLabel!, onPressed: onAction),
              ],
            ]),
          ),
        ),
      );
}

/// Shown when a request fails, with a retry action.
class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  const ErrorState({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(Gaps.lg),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.error_outline, size: 36, color: context.colors.error),
            const SizedBox(height: Gaps.sm),
            Text(message, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              const SizedBox(height: Gaps.md),
              AppButton(
                  label: 'Try again',
                  icon: Icons.refresh,
                  variant: AppButtonVariant.secondary,
                  onPressed: onRetry),
            ],
          ]),
        ),
      );
}
