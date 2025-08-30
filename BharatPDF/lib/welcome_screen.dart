import 'package:flutter/material.dart';
import 'package:BharatPDF/old_school_tools_page.dart';
import 'package:BharatPDF/new_school_tools_page.dart';
import 'package:BharatPDF/app_drawer.dart'; // Import AppDrawer

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  // Helper method for the "Old-School PDF" section
  Widget _buildOldSchoolSection(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color oldPaperColor = isDarkMode ? const Color(0xFF4A4A28) : const Color(0xFFF5F5DC);
    final Color oldSchoolTextColor = isDarkMode ? Colors.white70 : Colors.black87;

    return Expanded(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const OldSchoolToolsPage()),
          );
        },
        child: Container(
          color: oldPaperColor,
          padding: const EdgeInsets.all(16.0),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                'Old-School PDF Tools',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif',
                  color: oldSchoolTextColor,
                ),
              ),
              const SizedBox(height: 20),
              Icon(
                Icons.folder_open_outlined,
                size: 48,
                color: oldSchoolTextColor,
              ),
              const SizedBox(height: 12),
              Text(
                'Access classic PDF utilities like Merge, Split, Compress, and more.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: oldSchoolTextColor,
                  fontFamily: 'serif',
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDarkMode ? Colors.grey[700] : Colors.grey[400],
                  foregroundColor: oldSchoolTextColor,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const OldSchoolToolsPage()),
                  );
                },
                child: const Text('View All Tools'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method for the "New-School PDF" section
  Widget _buildNewSchoolSection(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NewSchoolToolsPage()),
          );
        },
        child: Container(
          // Use a gradient or a vibrant Material 3 color
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primaryContainer,
                Theme.of(context).colorScheme.tertiaryContainer,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(16.0),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
               Text(
                'New-School PDF Suite',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 20),
              Icon(
                Icons.smart_toy_outlined, // Icon representing modern/AI tools
                size: 48,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
              const SizedBox(height: 12),
              Text(
                'Explore AI-powered editing, smart summaries, and cloud features.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.9),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Explore Smart Tools'),
                onPressed: () {
                   Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NewSchoolToolsPage()),
                  );
                },
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const double breakpoint = 600.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to BharatPDF'),
        backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
      ),
      drawer: const AppDrawer(), // Add the AppDrawer here
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          bool useRowLayout = constraints.maxWidth > breakpoint;

          if (useRowLayout) {
            return Row(
              children: [
                _buildOldSchoolSection(context),
                _buildNewSchoolSection(context),
              ],
            );
          } else {
            return Column(
              children: [
                Flexible(flex: 1, child: _buildOldSchoolSection(context)),
                Flexible(flex: 1, child: _buildNewSchoolSection(context)),
              ],
            );
          }
        },
      ),
    );
  }
}
