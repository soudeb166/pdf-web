import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:BharatPDF/theme_notifier.dart';
import 'package:BharatPDF/language_selection_page.dart'; // For optional page
import 'package:BharatPDF/account_page.dart'; // For optional page

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).colorScheme.surfaceTintBlend,
      ),
      body: Consumer<ThemeNotifier>( // Consume ThemeNotifier for dynamic updates
        builder: (context, themeNotifier, child) {
          String themeModeText;
          switch (themeNotifier.themeMode) {
            case ThemeMode.light:
              themeModeText = 'Light Mode';
              break;
            case ThemeMode.dark:
              themeModeText = 'Dark Mode';
              break;
            case ThemeMode.system:
              themeModeText = 'System Default';
              break;
          }

          return ListView(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.palette_outlined),
                title: const Text('Appearance (Theme)'),
                subtitle: Text(themeModeText), // Updated based on notifier
                trailing: Switch(
                  value: themeNotifier.themeMode == ThemeMode.dark,
                  onChanged: (bool value) {
                    themeNotifier.toggleTheme(value);
                  },
                ),
                // Optionally, allow cycling through ThemeMode.system as well
                onTap: () {
                  // Example: Cycle through light, dark, system
                  if (themeNotifier.themeMode == ThemeMode.light) {
                    themeNotifier.setThemeMode(ThemeMode.dark);
                  } else if (themeNotifier.themeMode == ThemeMode.dark) {
                    themeNotifier.setThemeMode(ThemeMode.system);
                  } else {
                    themeNotifier.setThemeMode(ThemeMode.light);
                  }
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.language_outlined),
                title: const Text('Language'),
                subtitle: const Text('Change the application language'),
                trailing: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('English'), // Placeholder
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward_ios, size: 14),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LanguageSelectionPage()),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.account_circle_outlined),
                title: const Text('Account'),
                subtitle: const Text('Manage your BharatPDF account'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AccountPage()),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.folder_managed_outlined),
                title: const Text('Default Save Location'),
                subtitle: const Text('Choose where your files are saved'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () { /* Open file picker or path selection dialog */ },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('About BharatPDF'),
                subtitle: const Text('Version, licenses, and acknowledgements'),
                onTap: () { /* Show About dialog or navigate to About page */ },
              ),
            ],
          );
        },
      ),
    );
  }
}

// Extension for a slightly blended AppBar color (Material 3 style)
// This might already exist in new_school_tools_page.dart, if so, it's fine.
// If not, keeping it here or moving to a common utility file is good.
extension ColorSchemeBlend on ColorScheme {
  Color get surfaceTintBlend => Color.alphaBlend(surfaceTint.withOpacity(0.05), surface);
}
