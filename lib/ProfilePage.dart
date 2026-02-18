import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'EditProfileInformation.dart';


class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _supabase = Supabase.instance.client;

  late Map<String, String> _userData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  // REPLACE your current _loadUserProfile with this
  Future<void> _loadUserProfile() async {
    final user = _supabase.auth.currentUser;

    if (user != null) {
      try {
        // 1. Fetch the LATEST data from your Supabase table
        final response = await _supabase
            .from('profiles')
            .select()
            .eq('id', user.id)
            .maybeSingle();

        setState(() {
          if (response != null) {
            // 2. Use the database values if they exist
            _userData = {
              'firstName': response['first_name'] ?? '',
              'lastName': response['last_name'] ?? '',
              'email': user.email ?? 'N/A',
              'phoneNumber': response['phone'] ?? '',
              'university': response['university'] ?? '',
              'major': response['major'] ?? '',
              'studentStatus': response['student_status'] ?? 'Active Student',
              'bio': response['bio'] ?? 'UniStay User',
              'profileImageUrl': 'https://placehold.co/120x120/1E3A34/FFFFFF?text=User',
            };
          } else {
            // Fallback to metadata if no database record exists yet
            _userData = {
              'firstName': user.userMetadata?['full_name']?.split(' ').first ?? 'Student',
              'lastName': user.userMetadata?['full_name']?.split(' ').last ?? '',
              'email': user.email ?? 'N/A',
              'phoneNumber': user.userMetadata?['phone'] ?? '',
              'university': user.userMetadata?['university'] ?? '',
              'major': user.userMetadata?['major'] ?? '',
              'studentStatus': 'Active Student',
              'bio': user.userMetadata?['bio'] ?? 'UniStay User',
              'profileImageUrl': 'https://placehold.co/120x120/1E3A34/FFFFFF?text=User',
            };
          }
          _isLoading = false;
        });
      } catch (e) {
        debugPrint("Load Error: $e");
        setState(() => _isLoading = false);
      }
    }
  }

  void _updateProfileData(Map<String, String> updatedData) {
    setState(() {
      _userData = updatedData; // This forces the UI to refresh with new data
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              // 1. PUSH to EditProfilePage and WAIT for the result
              final updatedData = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditProfilePage(initialData: _userData),
                ),
              );

              // 2. CATCH the data returned by Navigator.pop(context, updatedData)
              if (updatedData != null && updatedData is Map<String, String>) {
                _updateProfileData(updatedData);
              }
            },
            child: const Text('Edit', style: TextStyle(color: Color(0xFF8A2BE2))),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(_userData['profileImageUrl']!),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${_userData['firstName']} ${_userData['lastName']}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 4),
            Text(
              _userData['bio']!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            _buildInfoCard(
              title: 'Contact Information',
              children: [
                _buildInfoItem(icon: Icons.email, text: _userData['email']!),
                _buildInfoItem(icon: Icons.phone, text: _userData['phoneNumber']!),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              title: 'Academic Details',
              children: [
                _buildInfoItem(icon: Icons.school, text: _userData['university']!),
                _buildInfoItem(icon: Icons.book, text: _userData['major']!),
                _buildInfoItem(icon: Icons.person_pin, text: _userData['studentStatus']!),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // (Keeping your _buildInfoCard and _buildInfoItem widgets exactly as they were)
  Widget _buildInfoCard({required String title, required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(10.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          const Divider(color: Colors.white24, height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoItem({required IconData icon, required String text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(width: 16),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16, color: Colors.white))),
        ],
      ),
    );
  }
}