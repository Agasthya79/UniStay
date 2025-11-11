import 'package:flutter/material.dart';

class SupportPage extends StatefulWidget {
  const SupportPage({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  static const Color _darkBackground = Color(0xFF1F1D2B);
  static const Color _cardColor = Color(0xFF252835);
  static const Color _redAccent = Color(0xFFF1657A);
  static const Color _blueAccent = Color(0xFF3ECDE7);
  static const Color _pinkAccent = Color(0xFFF095D9);
  static const Color _purpleAccent = Color(0xFF906EFF);
  static const Color _yellowAccent = Color(0xFFFFC043);
  static const Color _searchBarBorderColor = Color(0xFF3ECDE7);
  static const Color _textColor = Colors.white;
  static const Color _lightTextColor = Color(0xFFCCCCCC);

  String _selectedContent = '';

  final List<Map<String, dynamic>> _supportCards = const [
    {
      'title': 'UniStay',
      'subtitle': 'Verified Stays',
      'icon': Icons.ac_unit,
      'color': _redAccent,
      'content': 'Find your verified, short-term student home with a single tap.',
    },
    {
      'title': 'About UniStay',
      'subtitle': 'Verified Stays',
      'icon': Icons.info_outline,
      'color': _blueAccent,
      'content': 'We are building a safe and trusted community for students, one stay at a time.',
    },
    {
      'title': 'FAQ',
      'subtitle': 'Common Questions',
      'icon': Icons.question_answer_outlined,
      'color': _purpleAccent,
      'content': 'Quick answers to your most important questionsy',
    },
    {
      'title': 'Contact us',
      'subtitle': 'Support',
      'icon': Icons.email_outlined,
      'color': _pinkAccent,
      'content': '• Sending email\n• Other platforms',
    },
  ];

  Widget _buildDynamicContent() {
    if (_selectedContent.isEmpty) {
      return const SizedBox.shrink();
    }

    if (_selectedContent == 'Contact us') {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _textColor,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Email: support@unistay.com',
              style: TextStyle(color: _lightTextColor),
            ),
            Text(
              'Phone: +91 98765 43210',
              style: TextStyle(color: _lightTextColor),
            ),
          ],
        ),
      );
    } else if (_selectedContent == 'FAQ') {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Common Questions',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _textColor,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Q: How do I know a listing is real and safe?',
              style: TextStyle(color: _lightTextColor, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              'A: Look for the \'Verified\' badge on every listing. This means our team has personally checked the property\'s legitimacy, safety, and listing accuracy.',
              style: TextStyle(color: _lightTextColor),
            ),
            SizedBox(height: 10),
            Text(
              'Q: Is my payment secure?',
              style: TextStyle(color: _lightTextColor, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              'A: Yes, your payment is fully secure. We use industry-standard encryption to protect your financial information. When you book through UniStay, your payment is held safely until your stay is confirmed.',
              style: TextStyle(color: _lightTextColor),
            ),
          ],
        ),
      );
    } else if (_selectedContent == 'UniStay') {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'UniStay: Verified Stays',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _textColor,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'At UniStay, we\'re changing how you find student accommodation. Our focus isn\'t just on showing listings; it\'s on verifying them for your safety. Every property on our platform is personally reviewed by our team to ensure it\'s legitimate and the information is accurate. This gives you peace of mind and allows you to book with confidence, knowing you\'re protected from scams.\n\nOur user-friendly app makes your search simple and fast. Use our smart filters to find a place that fits your budget, dates, and preferences in minutes. Our goal is to save you time and effort, so you can focus on your studies and enjoy your new city.',
              style: TextStyle(color: _lightTextColor),
            ),
          ],
        ),
      );
    } else if (_selectedContent == 'About UniStay') {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About UniStay',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _textColor,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Welcome to UniStay, a platform built to make finding student accommodation simple and stress-free. We understand the unique challenges of moving to a new city, and our mission is to make that transition as smooth as possible. We’re dedicated to building a safe and supportive community where you find more than just a place to live—you find a home.\n\nOur entire platform is designed around your needs. From secure communication to transparent listings, every feature is crafted to give you a worry-free experience. By connecting you with trusted landlords and properties, we help you focus on your academic journey and new adventures.',
              style: TextStyle(color: _lightTextColor),
            ),
          ],
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _darkBackground,
      appBar: AppBar(
        title: const Text('Support', style: TextStyle(color: _textColor)),
        backgroundColor: _darkBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _textColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 40,
              decoration: BoxDecoration(
                color: _cardColor,
                borderRadius: BorderRadius.circular(10.0),
                border: Border.all(
                  color: _searchBarBorderColor,
                  width: 2.0,
                ),
              ),
              child: const TextField(
                style: TextStyle(color: _textColor),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  hintText: 'Any question? search that here...',
                  hintStyle: TextStyle(color: _lightTextColor),
                  prefixIcon: Icon(Icons.search, color: _lightTextColor),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 30),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20.0,
                mainAxisSpacing: 20.0,
                childAspectRatio: 1.0,
              ),
              itemCount: _supportCards.length,
              itemBuilder: (context, index) {
                final cardData = _supportCards[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (cardData['title'] == 'UniStay' || cardData['title'] == 'About UniStay') {
                        _selectedContent = cardData['title']!;
                      } else {
                        _selectedContent = cardData['title']!;
                      }
                    });
                  },
                  child: _buildSupportCard(
                    title: cardData['title']!,
                    subtitle: cardData['subtitle']!,
                    icon: cardData['icon']!,
                    color: cardData['color']!,
                    content: cardData['content']!,
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
            _buildDynamicContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 10,
                        color: _lightTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              fontSize: 10,
              color: _lightTextColor,
            ),
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: Icon(Icons.arrow_forward, color: color, size: 20),
          ),
        ],
      ),
    );
  }
}