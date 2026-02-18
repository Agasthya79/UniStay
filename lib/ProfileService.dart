import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService {
  final _supabase = Supabase.instance.client;

  // Fetch data from the 'profiles' table
  Future<Map<String, dynamic>?> getUserProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    final data = await _supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();
    return data;
  }

  // Save or update data in the 'profiles' table
  Future<void> updateProfile(Map<String, String> data) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return;

    await _supabase.from('profiles').upsert({
      'id': user.id, //
      'first_name': data['firstName'],
      'last_name': data['lastName'],
      'phone': data['phoneNumber'],
      'university': data['university'],
      'major': data['major'],
      'student_status': data['studentStatus'],
      'bio': data['bio'],
    });
  }
}