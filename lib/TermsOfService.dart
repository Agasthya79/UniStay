import 'package:flutter/material.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Terms of Service', style: TextStyle(color: Colors.white)),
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
            'By using the UniStay platform, you are agreeing to our Terms of Service, which are designed to create a safe, fair, and respectful community for all. This document clearly outlines your rights and responsibilities as a user, ensuring everyone understands the rules of the road. It covers everything from acceptable behavior within the app to the proper handling of property listings and communications with landlords and other students. We encourage all users to review these terms to ensure a smooth and enjoyable experience.',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          SizedBox(height: 20),
          Text(
            'Our goal is to prevent misunderstandings and disputes before they happen. The Terms of Service also clarify how our platform operates, including service limitations and dispute resolution processes. We have made this document as clear and straightforward as possible, so you can navigate our app with confidence and focus on what matters most: finding your ideal short-term accommodation.',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),

    ),
    );
  }
}