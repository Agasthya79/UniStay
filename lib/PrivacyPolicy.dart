import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Privacy Policy', style: TextStyle(color: Colors.white)),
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
                'Your privacy is our highest priority. The UniStay Privacy Policy is a comprehensive guide to how we collect, use, and protect your personal information, designed to give you peace of mind. We are committed to complete transparency, so you will always know exactly what data we gather and why—whether it’s to verify your identity, streamline the booking process, or personalize your search results. We use this information solely to enhance your experience and secure your interactions on our platform.',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              SizedBox(height: 20),
              Text(
                'Rest assured, we have implemented robust, industry-standard security protocols to protect your data from unauthorized access. Our commitment to your privacy extends to every interaction you have with the app, ensuring your information is never sold to third parties. By being open about our data practices, we empower you to use UniStay with confidence, knowing that your personal information is treated with the utmost care and respect.',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
      ),
    );
  }
}