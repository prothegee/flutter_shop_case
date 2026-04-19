import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';

/// Profile Page - End-user profile management
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings - Feature coming soon!')),
              );
            },
          ),
        ],
      ),
      body: user == null
          ? const Center(child: Text('No user data available'))
          : SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  // Profile Header
                  _buildProfileHeader(user),
                  const SizedBox(height: 24),
                  // Profile Menu Items
                  _buildProfileMenu(context),
                  const SizedBox(height: 24),
                  // Sign Out Button
                  _buildSignOutButton(context),
                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }

  /// Profile Header with user info
  Widget _buildProfileHeader(user) {
    return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple.shade400, Colors.deepPurple.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar
          CircleAvatar(
            radius: 48,
            backgroundColor: Colors.white,
            child: Text(
              (user.fullName ?? user.username).substring(0, 1).toUpperCase(),
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // User Name
          Text(
            user.fullName ?? user.username,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          // Username
          Text(
            '@${user.username}',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          // Email
          Text(
            user.email,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.95),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// Profile Menu Items
  Widget _buildProfileMenu(BuildContext context) {
    final menuItems = [
      // Theme Toggle
      _ThemeMenuItem(
        icon: Icons.brightness_6_outlined,
        title: 'Theme',
        subtitle: _getThemeLabel(context.watch<ThemeProvider>().themeMode),
        widget: _buildThemeSelector(context),
      ),
      _MenuItem(
        icon: Icons.shopping_bag_outlined,
        title: 'My Orders',
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('My Orders - Feature coming soon!')),
          );
        },
      ),
      _MenuItem(
        icon: Icons.favorite_border,
        title: 'Wishlist',
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Wishlist - Feature coming soon!')),
          );
        },
      ),
      _MenuItem(
        icon: Icons.location_on_outlined,
        title: 'Shipping Addresses',
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Addresses - Feature coming soon!')),
          );
        },
      ),
      _MenuItem(
        icon: Icons.payment_outlined,
        title: 'Payment Methods',
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Payment Methods - Feature coming soon!')),
          );
        },
      ),
      _MenuItem(
        icon: Icons.help_outline,
        title: 'Help & Support',
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Help & Support - Feature coming soon!')),
          );
        },
      ),
      _MenuItem(
        icon: Icons.privacy_tip_outlined,
        title: 'Privacy Policy',
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Privacy Policy - Feature coming soon!')),
          );
        },
      ),
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: menuItems
            .map((item) {
              if (item is _ThemeMenuItem) {
                return _buildThemeMenuItem(item);
              }
              return _buildMenuItem(item as _MenuItem);
            })
            .toList(),
      ),
    );
  }

  /// Single Menu Item Widget
  Widget _buildMenuItem(_MenuItem item) {
    return InkWell(
      onTap: item.onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Icon(item.icon, color: Colors.deepPurple),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  /// Sign Out Button
  Widget _buildSignOutButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: OutlinedButton.icon(
        onPressed: () => _showSignOutDialog(context),
        icon: const Icon(Icons.logout, color: Colors.red),
        label: const Text(
          'Sign Out',
          style: TextStyle(color: Colors.red),
        ),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          side: const BorderSide(color: Colors.red),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  /// Show sign out confirmation dialog
  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await context.read<AuthProvider>().signOut();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}

/// Menu Item Data Class
class _MenuItem {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });
}

/// Theme Menu Item Data Class
class _ThemeMenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget widget;

  _ThemeMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.widget,
  });
}

/// Get theme label helper
String _getThemeLabel(ThemeMode mode) {
  switch (mode) {
    case ThemeMode.light:
      return 'Light';
    case ThemeMode.dark:
      return 'Dark';
    case ThemeMode.system:
      return 'System';
  }
}

/// Build theme selector widget
Widget _buildThemeSelector(BuildContext context) {
  final themeMode = context.watch<ThemeProvider>().themeMode;
  
  return SegmentedButton<ThemeMode>(
    segments: [
      ButtonSegment(
        value: ThemeMode.light,
        icon: Icon(
          Icons.light_mode, 
          size: 18, 
          color: themeMode == ThemeMode.light ? null : Colors.grey.shade700,
        ),
      ),
      ButtonSegment(
        value: ThemeMode.system,
        icon: Icon(
          Icons.settings_brightness, 
          size: 18,
          color: themeMode == ThemeMode.system ? null : Colors.grey.shade700,
        ),
      ),
      ButtonSegment(
        value: ThemeMode.dark,
        icon: Icon(
          Icons.dark_mode, 
          size: 18,
          color: themeMode == ThemeMode.dark ? null : Colors.grey.shade700,
        ),
      ),
    ],
    selected: {themeMode},
    onSelectionChanged: (Set<ThemeMode> selection) {
      context.read<ThemeProvider>().setThemeMode(selection.first);
    },
    showSelectedIcon: false,
    style: ButtonStyle(
      visualDensity: VisualDensity.compact,
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
    ),
  );
}

/// Build theme menu item with selector
Widget _buildThemeMenuItem(_ThemeMenuItem item) {
  return InkWell(
    onTap: null,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(item.icon, color: Colors.deepPurple),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  item.subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          item.widget,
        ],
      ),
    ),
  );
}
