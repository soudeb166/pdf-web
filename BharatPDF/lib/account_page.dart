import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Details'),
        backgroundColor: Theme.of(context).colorScheme.surfaceTintBlend,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: <Widget>[
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.account_circle,
                    size: 80,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'John Doe (Placeholder)', // Placeholder name
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(
                    'john.doe@example.com', // Placeholder email
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Profile Settings'),
              subtitle: const Text('Update your name, email, etc.'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () { /* Navigate to profile edit page */ },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.lock_outline),
              title: const Text('Change Password'),
              subtitle: const Text('Update your login password'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () { /* Navigate to change password page */ },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.cloud_sync_outlined),
              title: const Text('Cloud Sync Status'),
              subtitle: const Text('Not Synced (Placeholder)'), // Placeholder status
              onTap: () { /* Navigate to cloud sync settings or status page */ },
            ),
            const Divider(),
            const SizedBox(height: 20),
            Center(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Log Out'),
                onPressed: () {
                  // Placeholder: Perform logout
                  Navigator.of(context).popUntil((route) => route.isFirst); // Example: Go back to home
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Logged out (Placeholder).')),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                  side: BorderSide(color: Theme.of(context).colorScheme.error),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Optional: Ensure ColorSchemeBlend extension is available.
extension ColorSchemeBlend on ColorScheme {
  Color get surfaceTintBlend => Color.alphaBlend(surfaceTint.withOpacity(0.05), surface);
}
