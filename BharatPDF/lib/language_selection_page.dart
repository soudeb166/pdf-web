import 'package:flutter/material.dart';

class LanguageSelectionPage extends StatelessWidget {
  const LanguageSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Language'),
        backgroundColor: Theme.of(context).colorScheme.surfaceTintBlend,
      ),
      body: ListView(
        children: <Widget>[
          ListTile(
            title: const Text('English'),
            trailing: Icon(
              Icons.check_circle,
              color: Theme.of(context).colorScheme.primary, // Indicate current selection
            ),
            onTap: () {
              // Placeholder: Set language to English
              Navigator.pop(context); // Go back to settings
            },
          ),
          ListTile(
            title: const Text('हिन्दी (Hindi)'),
            onTap: () {
              // Placeholder: Set language to Hindi
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Hindi language not implemented yet.')),
              );
              // Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('Español (Spanish)'),
            onTap: () {
              // Placeholder: Set language to Spanish
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Spanish language not implemented yet.')),
              );
              // Navigator.pop(context);
            },
          ),
          // Add more languages as needed
        ],
      ),
    );
  }
}

// Optional: Ensure ColorSchemeBlend extension is available.
// Re-defining it here to be safe, though it should ideally be in a common utility file.
extension ColorSchemeBlend on ColorScheme {
  Color get surfaceTintBlend => Color.alphaBlend(surfaceTint.withOpacity(0.05), surface);
}
