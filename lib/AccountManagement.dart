import 'package:flutter/material.dart';

class AccountManagementPage extends StatefulWidget {
  const AccountManagementPage({super.key});

  @override
  State<AccountManagementPage> createState() => _AccountManagementPageState();
}

class _AccountManagementPageState extends State<AccountManagementPage> {
  final List<String> _loggedInDevices = [
    'iPhone 15 Pro (This Device)',
    'MacBook Pro (Active Session)',
    'Android Tablet (Last seen: 2 days ago)',
  ];

  void _deleteAccount() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[850],
          title: const Text('Confirm Account Deletion', style: TextStyle(color: Colors.white)),
          content: const Text(
            'Are you sure you want to permanently delete your account? This action cannot be undone.',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
            ),
            TextButton(
              onPressed: () {
                print('Account deletion confirmed');
                Navigator.of(context).pop();
                Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _logoutAllDevices() {
    print('Logging out of all devices...');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logged out of all other devices!')),
    );
  }

  void _logoutSpecificDevice(int index) {
    print('Logging out device at index: $index');
    // You would call a backend service to log out this specific session
    setState(() {
      _loggedInDevices.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Device logged out successfully!')),
    );
  }

  void _reportSpecificDevice(int index) {
    print('Reporting device at index: $index');
    // You would call a backend service to report this session
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Device reported for review!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Account Management', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Security',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Divider(color: Colors.white24),
            _buildActionItem(
              title: 'Log Out of All Devices',
              description: 'Sign out from all active sessions on other devices.',
              icon: Icons.security,
              onTap: _logoutAllDevices,
            ),
            const SizedBox(height: 16),
            _buildActionItem(
              title: 'Delete Account',
              description: 'Permanently delete your account and all associated data.',
              icon: Icons.delete_forever,
              iconColor: Colors.red,
              onTap: _deleteAccount,
            ),
            const SizedBox(height: 24),
            const Text(
              'Active Sessions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Divider(color: Colors.white24),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _loggedInDevices.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.computer, color: Colors.white70),
                  title: Text(_loggedInDevices[index], style: const TextStyle(color: Colors.white)),
                  trailing: PopupMenuButton<String>(
                    onSelected: (String result) {
                      if (result == 'logout') {
                        _logoutSpecificDevice(index);
                      } else if (result == 'report') {
                        _reportSpecificDevice(index);
                      }
                    },
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      const PopupMenuItem<String>(
                        value: 'logout',
                        child: Text('Log Out'),
                      ),
                      const PopupMenuItem<String>(
                        value: 'report',
                        child: Text('Report'),
                      ),
                    ],
                    icon: const Icon(Icons.more_vert, color: Colors.white70),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Linked Accounts',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Divider(color: Colors.white24),
            _buildActionItem(
              title: 'Manage Social Logins',
              description: 'Connect or disconnect your social media accounts.',
              icon: Icons.link,
              onTap: () {
                print('Manage social logins tapped');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem({
    required String title,
    required String description,
    required IconData icon,
    Color? iconColor,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor ?? Colors.white70),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
      subtitle: Text(description, style: const TextStyle(color: Colors.white54, fontSize: 14)),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
      onTap: onTap,
    );
  }
}