import 'package:flutter/material.dart';

class HostelDetailsPage extends StatelessWidget {
  final Map<String, dynamic> hostel;

  const HostelDetailsPage({super.key, required this.hostel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A34), // Matching your theme
        title: Text(hostel['name'] ?? 'Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Image.network(
              hostel['image_url'] ?? '',
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hostel['name'] ?? '',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "₹${hostel['price_per_m']}/month", //
                    style: const TextStyle(fontSize: 22, color: Colors.greenAccent, fontWeight: FontWeight.w600),
                  ),
                  const Divider(color: Colors.white24, height: 30),

                  const Text("Address", style: TextStyle(color: Colors.grey, fontSize: 16)),
                  const SizedBox(height: 5),
                  Text(hostel['address'] ?? '', style: const TextStyle(color: Colors.white, fontSize: 18)),

                  const SizedBox(height: 20),
                  const Text("Amenities", style: TextStyle(color: Colors.grey, fontSize: 16)),
                  const SizedBox(height: 5),
                  // Splitting the amenities string from your DB
                  Wrap(
                    spacing: 10,
                    children: (hostel['amenities'] ?? "N/A").toString().split(',').map((item) {
                      return Chip(
                        label: Text(item.trim()),
                        backgroundColor: const Color(0xFF1E3A34),
                        labelStyle: const TextStyle(color: Colors.white),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}