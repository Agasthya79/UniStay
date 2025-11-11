import 'package:flutter/material.dart';
import 'LandingPage.dart'; // Import LandingPage to navigate to it

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text('My Bookings', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Pending'),
              Tab(text: 'Completed'),
              Tab(text: 'Upcoming'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text('Pending Bookings here...', style: TextStyle(color: Colors.white70))),
            Center(child: Text('Completed Bookings here...', style: TextStyle(color: Colors.white70))),
            Center(child: Text('Upcoming Stays here...', style: TextStyle(color: Colors.white70))),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            // Navigate back to the LandingPage's search bar
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const LandingPage()),
                  (Route<dynamic> route) => false,
            );
          },
          label: const Text('New Booking'),
          icon: const Icon(Icons.add),
          backgroundColor: const Color(0xFF8A2BE2),
        ),
      ),
    );
  }
}