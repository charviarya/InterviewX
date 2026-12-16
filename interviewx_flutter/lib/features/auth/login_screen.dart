import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../core/api/client.dart';
import '../../core/errors/error_text.dart';

/// Registration (with email verification), login and forgot-password all live
/// in Serverpod's [SignInWidget]. After success the router guard moves the user
/// to `/app` because the session listenable changes.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          tooltip: 'Back to home',
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('InterviewX',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: scheme.primary)),
                    const SizedBox(height: 4),
                    Text('Sign in or create your account',
                        style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 20),
                    SignInWidget(
                      client: client,
                      onAuthenticated: () {},
                      onError: (error) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(friendlyError(error)),
                          backgroundColor: scheme.errorContainer,
                        ));
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
