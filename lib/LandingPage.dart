import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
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
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _hostelListKey = GlobalKey();

  int _currentPage = 0;
  int? _selectedFeatureIndex;

  List<dynamic> _hostels = [];
  bool _isHostelLoading = true;

  // --- THEME COLORS ---
  static const Color _darkGreenColor = Color(0xFF1E3A34);
  static const Color _textColor = Colors.white;
  static const Color _lightTextColor = Colors.white70;
  static const Color _iconColor = Colors.white;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<String> _carouselImages = [
    'assets/images/1.jpg',
    'assets/images/Landpage2.jpg',
    'assets/images/Landpage3.jpg',
  ];

  final List<Map<String, String>> _carouselContent = [
    {
      'title': 'Finally, a place for all the things.',
      'description': 'Take advantage of exclusive deals and packages designed for your academic journey.',
    },
    {
      'title': 'The Perfect Study Environment.',
      'description': 'Our accommodations provide dedicated study spaces and high-speed internet.',
    },
    {
      'title': 'Community and Social Life.',
      'description': 'Join a vibrant community of students. Our locations host social events.',
    },
  ];

  final List<Map<String, dynamic>> _features = [
    {
      'icon': Icons.laptop_mac,
      'title': 'Dedicated Study Spaces',
      'description': 'Step into your academic haven with our dedicated study lounges.',
    },
    {
      'icon': Icons.people_alt_rounded,
      'title': 'Social & Community Events',
      'description': 'More than just a place to live, our community is a place to connect.',
    },
    {
      'icon': Icons.verified_user_rounded,
      'title': 'High-End Security',
      'description': 'Rest easy with our industry-leading security.',
    },
    {
      'icon': Icons.local_offer_rounded,
      'title': 'All-Inclusive Packages',
      'description': 'When you choose a UniStay accommodation, you get a complete living solution.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
    _fetchHostels();
  }

  Future<void> _fetchHostels() async {
    try {
      final data = await Supabase.instance.client.from('hostels').select();
      if (mounted) {
        setState(() {
          _hostels = data as List<dynamic>;
          _isHostelLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching hostels: $e");
      if (mounted) setState(() => _isHostelLoading = false);
    }
  }

  // --- 1. HOSTEL DETAILS MODAL ---
  void _showHostelDetails(Map<String, dynamic> hostel) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: _darkGreenColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                child: Image.network(
                  hostel['image_url'] ?? '',
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(height: 250, color: Colors.grey),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hostel['name'] ?? '', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 8),
                    Text("₹${hostel['price_per_m']}/month", style: const TextStyle(fontSize: 22, color: Colors.greenAccent, fontWeight: FontWeight.bold)),
                    const Divider(color: Colors.white24, height: 30),
                    const Text("Address", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                    Text(hostel['address'] ?? '', style: const TextStyle(color: Colors.white, fontSize: 16)),
                    const SizedBox(height: 20),
                    const Text("Amenities", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                    Wrap(
                      spacing: 8,
                      children: (hostel['amenities'] ?? "N/A").toString().split(',').map((e) => Chip(
                        label: Text(e.trim(), style: const TextStyle(fontSize: 12)),
                        backgroundColor: Colors.black26,
                        labelStyle: const TextStyle(color: Colors.white),
                      )).toList(),
                    ),
                    const SizedBox(height: 30),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _handleBooking(hostel['id']);
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                        child: const Text("Confirm Booking", style: TextStyle(color: _darkGreenColor, fontWeight: FontWeight.bold)),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- 2. FEATURE GRID LOGIC ---
  Widget _exploreMoreSection() {
    return Container(
      width: double.infinity,
      color: _darkGreenColor,
      padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Filled With Features', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _textColor)),
          const SizedBox(height: 20.0),
          Stack(
            children: [
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 15.0, mainAxisSpacing: 15.0, childAspectRatio: 1.0),
                itemCount: _features.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () => setState(() => _selectedFeatureIndex = index),
                    borderRadius: BorderRadius.circular(10.0),
                    child: Container(
                      padding: const EdgeInsets.all(15.0),
                      decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), borderRadius: BorderRadius.circular(10.0), border: Border.all(color: Colors.white.withOpacity(0.1), width: 1)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(_features[index]['icon'] as IconData, color: _textColor, size: 40),
                          const SizedBox(height: 10),
                          Text(_features[index]['title'] as String, textAlign: TextAlign.center, style: const TextStyle(color: _textColor, fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  );
                },
              ),
              if (_selectedFeatureIndex != null)
                Positioned.fill(
                    child: GestureDetector(
                        onTap: () => setState(() => _selectedFeatureIndex = null),
                        child: Container(color: Colors.black.withOpacity(0.7))
                    )
                ),
              if (_selectedFeatureIndex != null) _buildExpandedFeatureCard(),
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
        margin: const EdgeInsets.symmetric(horizontal: 10.0),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(color: _darkGreenColor, borderRadius: BorderRadius.circular(15.0), border: Border.all(color: Colors.white.withOpacity(0.1), width: 1)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(alignment: Alignment.topRight, child: IconButton(icon: const Icon(Icons.close, color: _textColor), onPressed: () => setState(() => _selectedFeatureIndex = null))),
            Icon(feature['icon'] as IconData, color: _textColor, size: 60),
            const SizedBox(height: 20),
            Text(feature['title'] as String, style: const TextStyle(color: _textColor, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(feature['description'] as String, style: const TextStyle(color: Colors.white70, fontSize: 15), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  // ... (Rest of your helper methods: _handleBooking, _scrollToSelection, _searchBar, _buildHostelList remain the same)

  Future<void> _handleBooking(String hostelId) async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please log in to book!')));
      return;
    }
    try {
      await Supabase.instance.client.from('bookings').insert({
        'student_id': user.id,
        'hostel_id': hostelId,
        'status': 'pending',
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking request sent successfully!'), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to book. Try again.'), backgroundColor: Colors.red));
    }
  }

  void _scrollToSelection() {
    Scrollable.ensureVisible(_hostelListKey.currentContext!, duration: const Duration(milliseconds: 800), curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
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
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0), borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0), borderSide: const BorderSide(color: Color(0xFF8A2BE2), width: 2.0)),
        ),
      ),
    );
  }

  Widget _buildHostelList() {
    if (_isHostelLoading) return const Center(child: CircularProgressIndicator(color: Colors.white));
    if (_hostels.isEmpty) return const Padding(padding: EdgeInsets.all(20.0), child: Text("No hostels found.", style: TextStyle(color: Colors.grey)));

    return Column(
      key: _hostelListKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0), child: Text('Recommended for You', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _textColor))),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _hostels.length,
          itemBuilder: (context, index) {
            final hostel = _hostels[index];
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.white.withOpacity(0.1))),
              child: Row(
                children: [
                  ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(hostel['image_url'] ?? '', width: 80, height: 80, fit: BoxFit.cover, errorBuilder: (c,e,s) => Container(width: 80, height: 80, color: Colors.grey))),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(hostel['name'] ?? 'Hostel', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(hostel['address'] ?? '', style: const TextStyle(color: Colors.grey, fontSize: 14)),
                        const SizedBox(height: 5),
                        Text("₹${hostel['price_per_m']}/mo", style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  IconButton(icon: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16), onPressed: () => _showHostelDetails(hostel))
                ],
              ),
            );
          },
        ),
      ],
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
        leading: IconButton(icon: const Icon(Icons.menu, color: _textColor, size: 30), onPressed: () => _scaffoldKey.currentState!.openDrawer()),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Padding(padding: EdgeInsets.fromLTRB(20.0, 0, 20.0, 0), child: Text('Discover the World the Wilde Way', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: _textColor))),
            const SizedBox(height: 20.0),
            _searchBar(),
            const SizedBox(height: 20.0),
            _buildHostelList(),
            const SizedBox(height: 20.0),
            SizedBox(
              height: 250,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _carouselImages.length,
                itemBuilder: (context, index) => Padding(padding: const EdgeInsets.symmetric(horizontal: 20.0), child: ClipRRect(borderRadius: BorderRadius.circular(15.0), child: Image.asset(_carouselImages[index], fit: BoxFit.cover))),
              ),
            ),
            const SizedBox(height: 20.0),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: const BoxDecoration(color: _darkGreenColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(30.0), topRight: Radius.circular(30.0))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(icon: const Icon(Icons.arrow_forward, color: _iconColor), onPressed: () => _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn)),
                  Text(_carouselContent[_currentPage]['title']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _textColor)),
                  const SizedBox(height: 10.0),
                  Text(_carouselContent[_currentPage]['description']!, style: const TextStyle(fontSize: 16, color: _lightTextColor, height: 1.5)),
                  const SizedBox(height: 20.0),
                  ElevatedButton.icon(
                    onPressed: _scrollToSelection,
                    icon: const Icon(Icons.call, color: _darkGreenColor),
                    label: const Text('Book Now', style: TextStyle(color: _darkGreenColor, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(backgroundColor: _textColor, padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0)),
                  ),
                  const SizedBox(height: 30.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('0${_currentPage + 1} / 0${_carouselImages.length}', style: const TextStyle(color: _textColor, fontSize: 16)),
                      IconButton(icon: const Icon(Icons.arrow_back, color: _iconColor), onPressed: () => _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn)),
                    ],
                  ),
                ],
              ),
            ),
            _exploreMoreSection(), // Features grid now fully functional
          ],
        ),
      ),
    );
  }
}