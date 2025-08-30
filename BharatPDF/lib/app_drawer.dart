import 'package:flutter/material.dart';
import 'package:BharatPDF/welcome_screen.dart';
import 'package:BharatPDF/old_school_tools_page.dart';
import 'package:BharatPDF/new_school_tools_page.dart';
import 'package:BharatPDF/file_manager_page.dart';
import 'package:BharatPDF/settings_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  // Helper to create a navigation ListTile
  Widget _createDrawerItem({
    required IconData icon,
    required String text,
    required GestureTapCallback onTap,
    bool isSelected = false, // You can use this to highlight the current page
    required BuildContext context,
  }) {
    return ListTile(
      leading: Icon(icon, color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurfaceVariant),
      title: Text(
        text,
        style: TextStyle(
          color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: isSelected ? Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3) : null,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine the current route to highlight the selected item
    final String? currentRoute = ModalRoute.of(context)?.settings.name;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer, // M3 style header
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.picture_as_pdf_rounded, // App logo placeholder
                  size: 48,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
                const SizedBox(height: 8),
                Text(
                  'BharatPDF',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                Text(
                  'Your All-in-One PDF Solution',
                   style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.8),
                  ),
                )
              ],
            ),
          ),
          _createDrawerItem(
            context: context,
            icon: Icons.home_outlined,
            text: 'Home',
            // isSelected: currentRoute == '/', // Assuming WelcomeScreen is the root
            onTap: () {
              Navigator.pop(context); // Close drawer
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const WelcomeScreen()),
              );
            },
          ),
          _createDrawerItem(
            context: context,
            icon: Icons.construction_outlined, // Icon for "Old-School"
            text: 'Old-School PDF Tools',
            // isSelected: currentRoute == '/old_school_tools', // Example route name
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const OldSchoolToolsPage()),
              );
            },
          ),
          _createDrawerItem(
            context: context,
            icon: Icons.rocket_launch_outlined, // Icon for "New-School"
            text: 'New-School PDF Suite',
            // isSelected: currentRoute == '/new_school_tools', // Example route name
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const NewSchoolToolsPage()),
              );
            },
          ),
          const Divider(),
          _createDrawerItem(
            context: context,
            icon: Icons.folder_copy_outlined,
            text: 'File Manager',
            // isSelected: currentRoute == '/file_manager', // Example route name
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const FileManagerPage()),
              );
            },
          ),
          _createDrawerItem(
            context: context,
            icon: Icons.settings_outlined,
            text: 'Settings',
            // isSelected: currentRoute == '/settings', // Example route name
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
