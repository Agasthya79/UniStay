import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart'; //
import 'LandingPage.dart';

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  final supabase = Supabase.instance.client;
  List<dynamic> _allBookings = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchMyBookings(); // Fetch data when page opens
  }

  Future<void> _fetchMyBookings() async {
    try {
      final user = supabase.auth.currentUser; //
      if (user == null) return;

      // Fetch bookings for this student and join with hostel details
      final data = await supabase
          .from('bookings')
          .select('*, hostels(name, address, price_per_m, image_url)')
          .eq('student_id', user.id); //

      setState(() {
        _allBookings = data as List<dynamic>;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint("Error: $e");
      setState(() => _isLoading = false);
    }
  }

  // Helper to build the list for each status
  Widget _buildBookingList(String status) {
    final filtered = _allBookings.where((b) => b['status'] == status).toList();

    if (_isLoading) return const Center(child: CircularProgressIndicator(color: Colors.white));
    if (filtered.isEmpty) {
      return Center(child: Text('No $status bookings found.', style: const TextStyle(color: Colors.white70)));
    }

    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final booking = filtered[index];
        final hostel = booking['hostels']; // Joined data

        return Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  hostel['image_url'] ?? '',
                  width: 60, height: 60, fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => const Icon(Icons.hotel, color: Colors.white),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hostel['name'] ?? 'Hostel', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text("₹${hostel['price_per_m']}/mo", style: const TextStyle(color: Colors.greenAccent)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _getStatusColor(status),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(status.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 10)),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getStatusColor(String status) {
    if (status == 'pending') return Colors.orange;
    if (status == 'completed') return Colors.green;
    return Colors.blue; // upcoming
  }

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
            onPressed: () => Navigator.pop(context),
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
        body: TabBarView(
          children: [
            _buildBookingList('pending'), // Matches 'pending' status
            _buildBookingList('completed'),
            _buildBookingList('upcoming'),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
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