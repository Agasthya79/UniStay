import 'package:flutter/material.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  static const Color _darkGreyColor = Color(0xFF2A2A2A);
  static const Color _cardBackgroundColor = Color(0xFF2A2A2A);
  static const Color _textColor = Colors.white;
  static const Color _lightTextColor = Colors.white70;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Help & Support', style: TextStyle(color: _textColor)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _textColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 0),
              child: Text(
                'Hi, how can we help today?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: _textColor,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: _darkGreyColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const TextField(
                  style: TextStyle(color: _textColor),
                  decoration: InputDecoration(
                    hintText: 'Search for articles, FAQS...',
                    hintStyle: TextStyle(color: _lightTextColor),
                    prefixIcon: Icon(Icons.search, color: _lightTextColor),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick Links Section (now a single column)
                  const Text(
                    'Quick Links',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _textColor,
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildQuickLinkCard(
                      icon: Icons.school, title: 'Getting Started'),
                  const SizedBox(height: 15),
                  _buildQuickLinkCard(
                      icon: Icons.apartment, title: 'Finding a Place'),
                  const SizedBox(height: 15),
                  _buildQuickLinkCard(
                      icon: Icons.account_box, title: 'My Account'),
                  const SizedBox(height: 15),
                  _buildQuickLinkCard(
                      icon: Icons.chat, title: 'Live Chat'),

                  const SizedBox(height: 30), // Spacing between the two sections

                  // Browse Topics Section (now below Quick Links)
                  const Text(
                    'Browse Topics',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _textColor,
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildBrowseTopicItem(icon: Icons.question_answer, title: 'FAQs'),
                  _buildBrowseTopicItem(icon: Icons.lock_outline, title: 'Safety & Community'),
                  _buildBrowseTopicItem(icon: Icons.settings, title: 'Technical Help'),
                  _buildBrowseTopicItem(icon: Icons.payment, title: 'Bookings & Payments'),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              color: const Color(0xFF1E3A34),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Contact Us',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _textColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ListTile(
                    leading: const Icon(Icons.call, color: _textColor),
                    title: const Text('Helpline', style: TextStyle(color: _textColor)),
                    subtitle: const Text('+91 98765 43210', style: TextStyle(color: _lightTextColor)),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.email, color: _textColor),
                    title: const Text('Email Support', style: TextStyle(color: _textColor)),
                    subtitle: const Text('support@unistay.com', style: TextStyle(color: _lightTextColor)),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickLinkCard({required IconData icon, required String title}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: _cardBackgroundColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF00B0FF)),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: _textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrowseTopicItem({required IconData icon, required String title}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFF0954D)),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: _textColor,
            ),
          ),
        ],
      ),
    );
  }
}