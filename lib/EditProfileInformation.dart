import 'package:flutter/material.dart';
import 'ProfileService.dart';

class EditProfilePage extends StatefulWidget {
  final Map<String, String> initialData;

  const EditProfilePage({super.key, required this.initialData});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _universityController = TextEditingController();
  final TextEditingController _majorController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  late String _studentStatus;
  bool _isLoading = false; // Added to show saving state

  final List<String> _studentStatuses = [
    'Active Student',
    'Undergraduate',
    'Postgraduate',
    'Visiting Scholar'
  ];

  final ProfileService _profileService = ProfileService();

  @override
  void initState() {
    super.initState();
    _firstNameController.text = widget.initialData['firstName'] ?? '';
    _lastNameController.text = widget.initialData['lastName'] ?? '';
    _emailController.text = widget.initialData['email'] ?? '';
    _phoneController.text = widget.initialData['phoneNumber'] ?? '';
    _universityController.text = widget.initialData['university'] ?? '';
    _majorController.text = widget.initialData['major'] ?? '';
    _bioController.text = widget.initialData['bio'] ?? '';

    String incomingStatus = widget.initialData['studentStatus'] ?? 'Active Student';
    if (_studentStatuses.contains(incomingStatus)) {
      _studentStatus = incomingStatus;
    } else {
      _studentStatus = _studentStatuses[0];
    }
  }

  // --- FIXED: ONE MERGED SAVE FUNCTION ---
  void _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final updatedData = {
        'firstName': _firstNameController.text,
        'lastName': _lastNameController.text,
        'email': _emailController.text,
        'phoneNumber': _phoneController.text,
        'university': _universityController.text,
        'major': _majorController.text,
        'studentStatus': _studentStatus,
        'bio': _bioController.text,
        'profileImageUrl': widget.initialData['profileImageUrl'] ?? '',
      };

      try {
        // 1. Save to Supabase Table via Service
        await _profileService.updateProfile(updatedData);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile saved to database!'), backgroundColor: Colors.green),
          );
          // 2. Return to Profile Page with data
          Navigator.pop(context, updatedData);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Database Error: $e'), backgroundColor: Colors.red),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _universityController.dispose();
    _majorController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: NetworkImage(widget.initialData['profileImageUrl']!),
                    ),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Colors.blueAccent, shape: BoxShape.circle),
                      child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              _buildTextFormField(controller: _firstNameController, label: 'First Name', icon: Icons.person),
              const SizedBox(height: 16),
              _buildTextFormField(controller: _lastNameController, label: 'Last Name', icon: Icons.person),
              const SizedBox(height: 16),
              _buildTextFormField(controller: _emailController, label: 'Email Address', icon: Icons.email, readOnly: true),
              const SizedBox(height: 16),
              _buildTextFormField(controller: _phoneController, label: 'Phone Number', icon: Icons.phone, keyboardType: TextInputType.phone),
              const SizedBox(height: 16),
              _buildTextFormField(controller: _universityController, label: 'University Name', icon: Icons.school),
              const SizedBox(height: 16),
              _buildTextFormField(controller: _majorController, label: 'Major', icon: Icons.book),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: Colors.grey[850], borderRadius: BorderRadius.circular(10.0)),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _studentStatus,
                    isExpanded: true,
                    dropdownColor: Colors.grey[800],
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    items: _studentStatuses.map((String value) => DropdownMenuItem(value: value, child: Text(value))).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) setState(() => _studentStatus = newValue);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildTextFormField(controller: _bioController, label: 'Bio', icon: Icons.notes, maxLines: 4),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8A2BE2),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Update Profile', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({required TextEditingController controller, required String label, required IconData icon, TextInputType keyboardType = TextInputType.text, bool readOnly = false, int? maxLines = 1}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      readOnly: readOnly,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: Colors.grey[850],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0), borderSide: BorderSide.none),
      ),
      validator: (value) => !readOnly && (value == null || value.isEmpty) ? 'Please enter your $label' : null,
    );
  }
}