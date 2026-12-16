import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interviewx_client/interviewx_client.dart';

import '../../core/api/client.dart';
import '../../core/errors/error_text.dart';
import '../../state/auth_state.dart';

final accountInfoProvider = FutureProvider.autoDispose<AccountInfo>(
    (ref) => client.profile.getAccountInfo());

/// Session information, sign-out controls and account deletion.
class SecurityScreen extends ConsumerWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final info = ref.watch(accountInfoProvider);
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Security & account', style: text.headlineMedium),
                const SizedBox(height: 20),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: info.when(
                      loading: () => const Center(
                          child: Padding(
                              padding: EdgeInsets.all(12),
                              child: CircularProgressIndicator())),
                      error: (e, _) => Text(friendlyError(e)),
                      data: (a) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Current session', style: text.titleMedium),
                          const SizedBox(height: 12),
                          _row('Email', a.email),
                          _row('Role', a.role == UserRole.admin ? 'Administrator' : 'User'),
                          _row('Sign-in method', a.signInMethod),
                          _row('Session tokens', a.tokenType),
                          _row('Member since',
                              a.memberSince.toLocal().toString().split(' ').first),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Sessions', style: text.titleMedium),
                        const SizedBox(height: 8),
                        const Text(
                            'To change your password, sign out and use '
                            '"Forgot password?" on the sign-in page. A reset '
                            'code is sent to your email.'),
                        const SizedBox(height: 16),
                        Wrap(spacing: 12, runSpacing: 8, children: [
                          OutlinedButton.icon(
                            icon: const Icon(Icons.logout),
                            label: const Text('Sign out'),
                            onPressed: () =>
                                ref.read(authProvider.notifier).signOut(),
                          ),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.devices_other),
                            label: const Text('Sign out of all devices'),
                            onPressed: () => ref
                                .read(authProvider.notifier)
                                .signOutEverywhere(),
                          ),
                        ]),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  color: Theme.of(context)
                      .colorScheme
                      .errorContainer
                      .withValues(alpha: 0.25),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Delete account', style: text.titleMedium),
                        const SizedBox(height: 8),
                        const Text(
                            'Permanently deletes your profile, resumes, interviews, '
                            'reports and settings. This cannot be undone.'),
                        const SizedBox(height: 16),
                        FilledButton.tonalIcon(
                          icon: const Icon(Icons.delete_forever),
                          label: const Text('Delete my account'),
                          onPressed: () => _confirmDelete(context, ref),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 150, child: Text(k)),
            Expanded(child: Text(v, style: const TextStyle(fontWeight: FontWeight.w600))),
          ],
        ),
      );

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Delete your account?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('All of your data will be permanently removed. '
                  'Type DELETE to confirm.'),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Type DELETE'),
                onChanged: (_) => setState(() {}),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel')),
            FilledButton(
              onPressed: controller.text.trim() == 'DELETE'
                  ? () => Navigator.pop(ctx, true)
                  : null,
              child: const Text('Delete forever'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (confirmed != true || !context.mounted) return;
    try {
      await client.profile.deleteMyAccount('DELETE');
      // The account no longer exists; clear the local session.
      await ref.read(authProvider.notifier).signOut();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }
}
