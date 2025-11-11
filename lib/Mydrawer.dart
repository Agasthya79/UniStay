import 'package:flutter/material.dart';
import 'package:student_accommodation/LandingPage.dart';
import 'package:student_accommodation/Settingpage.dart';

import 'BookingPage.dart';
import 'LoginPage.dart';
import 'PaymentPage.dart';
import 'ProfilePage.dart';
import 'ReferAndEarn.dart';
import 'SupportPage.dart';
import 'WishlistPage.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF242735), // Dark blue-grey background
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25.0),
          bottomRight: Radius.circular(25.0),
        ),
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const SizedBox(height: 50),
          _buildDrawerItem(icon: Icons.dashboard, title: 'Dashboard', onTap: () {
            // Correct navigation: Pop the drawer, then push the landing page.
            // This clears the stack and sets the landing page as the new root.
            Navigator.of(context).pop();
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LandingPage()),
                  (Route<dynamic> route) => false,
            );
          },
          ),
          _buildDrawerItem(icon: Icons.settings, title: 'Settings', onTap: () {

            Navigator.of(context).pop();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsPage()),
            );
          }),
          _buildDrawerItem(icon: Icons.credit_card, title: 'Payment', onTap: () {
            Navigator.of(context).pop();
            Navigator.push(context,MaterialPageRoute(builder: (context) => const PaymentPage()),
            );
          }),
          _buildDrawerItem(
            icon: Icons.group_add,
            title: 'Refer and Earn',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ReferAndEarnPage()),
              );
            },
          ),
          _buildDrawerItem(
            icon: Icons.dashboard,
            title: 'View/Manage Bookings',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const BookingsPage()));
            },
          ),
          _buildDrawerItem(
            icon: Icons.favorite_border,
            title: 'Wishlist',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const WishlistPage()));
            },
          ),
          _buildDrawerItem(
            icon: Icons.headset_mic,
            title: 'Support',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportPage()));
            },
          ),
          const SizedBox(height: 20),
          _buildProfileItem(
            icon: Icons.person,
            title: 'Profile',
            notificationCount: 12,
            onTap: () {
              // Correct navigation: Pop the drawer, then push the profile page.
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
          const SizedBox(height: 50),
          _buildDrawerItem(icon: Icons.logout, title: 'Log Out', onTap: (){
            // Correct navigation for logging out: This clears the entire stack.
            Navigator.of(context).pop();
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
                  (Route<dynamic> route) => false,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    int? notificationCount,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Row(
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
          if (notificationCount != null)
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$notificationCount',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
        ],
      ),
      onTap: onTap,
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required String title,
    int? notificationCount,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF5035A1), // Purple background for the profile item
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Row(
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            if (notificationCount != null)
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white30,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$notificationCount',
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}