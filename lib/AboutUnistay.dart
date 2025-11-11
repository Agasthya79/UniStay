import 'package:flutter/material.dart';

class AboutUnistayPage extends StatelessWidget {
  const AboutUnistayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('About UniStay', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Welcome to UniStay, the platform built to redefine short-term student accommodation. Our mission is simple: to make finding a secure, verified, and comfortable place to live a stress-free experience for every student. We understand the unique challenges you face when searching for a temporary home, whether it is for a semester abroad, an internship, or a summer session. Our platform cuts through the noise and provides a curated list of properties that are specifically designed to meet your academic and lifestyle needs.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              'We stand by our core values of trust and community. Every property on UniStay goes through a stringent verification process to ensure its legitimacy, giving you peace of mind. Beyond just listings, we provide a safe space to connect with landlords and other students, fostering a community where you can ask questions and share experiences. Our focus is on connecting you with verified properties and reliable landlords, so you can stop worrying about your living situation and start focusing on your academic journey.',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),

      ),
    );
  }
}