import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'LoginPage.dart';
import 'Mydrawer.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final PageController _pageController = PageController();
  final TextEditingController _searchController = TextEditingController();
  int _currentPage = 0;
  int? _selectedFeatureIndex; // Tracks the expanded card

  final List<String> _carouselImages = [
    'assets/images/1.jpg',
    'assets/images/Landpage2.jpg',
    'assets/images/Landpage3.jpg',
  ];

  final List<Map<String, String>> _carouselContent = [
    {
      'title': 'Finally, a place for all the things.',
      'description':
      'Take advantage of exclusive deals and packages designed for your academic journey. Whether it\'s for a semester abroad, a summer internship, or a short-term research project, we have something just for you.',
    },
    {
      'title': 'The Perfect Study Environment.',
      'description':
      'Our accommodations provide dedicated study spaces and high-speed internet to ensure you have the perfect environment to focus on your studies.',
    },
    {
      'title': 'Community and Social Life.',
      'description':
      'Join a vibrant community of students. Our locations often host social events, making it easy to meet new people and make the most of your student life.',
    },
  ];

  final List<Map<String, dynamic>> _features = [
    {
      'icon': Icons.laptop_mac,
      'title': 'Dedicated Study Spaces',
      'description': 'Step into your academic haven with our dedicated study lounges. Equipped with high-speed fiber internet and comfortable seating, these quiet spaces are perfect for late-night study sessions or collaborative group projects.',
    },
    {
      'icon': Icons.people_alt_rounded,
      'title': 'Social & Community Events',
      'description': 'More than just a place to live, our community is a place to connect. Join your neighbors for our weekly social events, from game nights in the common room to weekend barbecues on the rooftop terrace.',
    },
    {
      'icon': Icons.verified_user_rounded,
      'title': 'High-End Security',
      'description': 'Rest easy with our industry-leading security. The building features 24/7 on-site staff, secure keycard entry to all floors, and a verified guest check-in system, ensuring your safety is always our top priority.',
    },
    {
      'icon': Icons.local_offer_rounded,
      'title': 'All-Inclusive Packages',
      'description': 'When you choose a UniStay accommodation, you are not just getting a room; you are getting a complete living solution. Our all-inclusive packages mean you pay one single price and your rent, utilities, and more are all covered. No surprise bills, no hidden fees, no hassle.',
    },
  ];

  static const Color _darkGreenColor = Color(0xFF1E3A34);
  static const Color _textColor = Colors.white;
  static const Color _lightTextColor = Colors.white70;
  static const Color _iconColor = Colors.white;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (String imagePath in _carouselImages) {
      precacheImage(AssetImage(imagePath), context);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: TextFormField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search for a location...',
          hintStyle: TextStyle(color: Colors.grey[600]),
          filled: true,
          fillColor: Colors.black.withOpacity(0.3),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear, color: Colors.grey),
            onPressed: () {
              _searchController.clear();
              setState(() {});
            },
          )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: const BorderSide(color: Color(0xFF8A2BE2), width: 2.0),
          ),
        ),
        onChanged: (text) {
          setState(() {});
        },
      ),
    );
  }

  Widget _exploreMoreSection() {
    return Container(
      width: double.infinity,
      color: _darkGreenColor,
      padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filled With Features',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _textColor,
            ),
          ),
          const SizedBox(height: 20.0),
          Stack(
            children: [
              // Grid View Layer (the base)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15.0,
                  mainAxisSpacing: 15.0,
                  childAspectRatio: 1.0,
                ),
                itemCount: _features.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedFeatureIndex = index;
                      });
                    },
                    borderRadius: BorderRadius.circular(10.0),
                    child: Container(
                      padding: const EdgeInsets.all(15.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10.0),
                        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(_features[index]['icon'] as IconData, color: _textColor, size: 40),
                          const SizedBox(height: 10),
                          Text(
                            _features[index]['title'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: _textColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              // Dimming Overlay (when a card is selected)
              if (_selectedFeatureIndex != null)
                Positioned.fill(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedFeatureIndex = null;
                      });
                    },
                    child: AnimatedOpacity(
                      opacity: 0.7,
                      duration: const Duration(milliseconds: 300),
                      child: Container(color: Colors.black),
                    ),
                  ),
                ),

              // Expanded Card Layer (the focus)
              if (_selectedFeatureIndex != null)
                _buildExpandedFeatureCard(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedFeatureCard() {
    final feature = _features[_selectedFeatureIndex!];
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: _darkGreenColor,
          borderRadius: BorderRadius.circular(15.0),
          border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.close, color: _textColor),
                onPressed: () {
                  setState(() {
                    _selectedFeatureIndex = null;
                  });
                },
              ),
            ),
            Center(
              child: Icon(feature['icon'] as IconData, color: _textColor, size: 60),
            ),
            const SizedBox(height: 20),
            Text(
              feature['title'] as String,
              style: const TextStyle(
                color: _textColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              feature['description'] as String,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.black,
      drawer: const MyDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: IconButton(
            icon: const Icon(Icons.menu, color: _textColor, size: 30),
            onPressed: () {
              _scaffoldKey.currentState!.openDrawer();
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 0, 20.0, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Discover the World the',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: _lightTextColor,
                    ),
                  ),
                  Text(
                    'Wilde Way',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: _textColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20.0),
            _searchBar(),
            const SizedBox(height: 20.0),
            SizedBox(
              height: 250,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _carouselImages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15.0),
                      child: Image.asset(
                        _carouselImages[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20.0),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: const BoxDecoration(
                color: _darkGreenColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_forward, color: _iconColor),
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    },
                  ),
                  Text(
                    _carouselContent[_currentPage]['title']!,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: _textColor,
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    _carouselContent[_currentPage]['description']!,
                    style: const TextStyle(
                      fontSize: 16,
                      color: _lightTextColor,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  ElevatedButton.icon(
                    onPressed: () {
                      print('Book Now tapped!');
                    },
                    icon: const Icon(Icons.call, color: _darkGreenColor),
                    label: const Text(
                      'Book Now',
                      style: TextStyle(color: _darkGreenColor, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _textColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                    ),
                  ),
                  const SizedBox(height: 30.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '0${_currentPage + 1} / 0${_carouselImages.length}',
                        style: const TextStyle(color: _textColor, fontSize: 16),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back, color: _iconColor),
                            onPressed: () {
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeIn,
                              );
                            },
                          ),

                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                ],
              ),
            ),
            _exploreMoreSection(),
            /*Container(
              width: double.infinity,
              color: _darkGreenColor,
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: TextButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                        (Route<dynamic> route) => false,
                  );
                },
                child: const Text(
                  'Logout',
                  style: TextStyle(color: Colors.redAccent, fontSize: 16),
                ),
              ),
            ),*/
          ],
        ),
      ),
    );
  }
}