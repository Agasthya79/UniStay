import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

import 'LandingPage.dart';
import 'SignupPage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordVisible = false;

  // Define some custom colors based on the image
  static const Color _cardBackgroundColor = Color(0xFF2A2A2A); // Dark grey for the card
  static const Color _loginButtonColor = Color(0xFF8A2BE2); // Purple
  static const Color _borderColor = Color(0xFF4A4A4A); // Lighter grey for borders

  void _login() {
    if (_formKey.currentState!.validate()) {
      // Perform login logic here
      String email = _emailController.text;
      String password = _passwordController.text;
      print('Email: $email, Password: $password');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Attempted!')));
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LandingPage()), // Navigate to LandingPage
          );
    }
  }

  void _forgotPassword() {
    print('Forgot Password tapped');
    // For now, let's just show a simple pop-up dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Forgot Password?'),
          content: const Text('A password recovery link has been sent to your email.'),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _loginWithGoogle() {
    print('Login with Google tapped');
    // Implement Google login logic
  }

  void _loginWithFacebook() {
    print('Login with Phone Number tapped');
    // Implement Facebook login logic
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background for the entire screen
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: _cardBackgroundColor, // Dark grey background for the card
              borderRadius: BorderRadius.circular(20.0), // Rounded corners
            ),
            constraints: const BoxConstraints(maxWidth: 400), // Max width for larger screens
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min, // Make column only take required space
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.0), // Adjust this value for desired roundness
                    child: Image.asset(
                      'assets/images/Logo.png',
                      width: 250,
                      height: 150,
                      fit: BoxFit.cover, // Ensures the image covers the rounded area
                    ),
                  ),
                  const SizedBox(height: 14.0),
                  const Text(
                    'Welcome back !',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 7.0),
                  // In your login_page.dart file...

                  RichText(
                    text: TextSpan(
                      text: 'Are you a newcomer? ',
                      style: TextStyle(fontSize: 16, color: Colors.grey[400]),
                      children: <TextSpan>[
                        TextSpan(
                          text: 'Sign up here',
                          style: TextStyle(
                            fontSize: 16,
                            color: _loginButtonColor,
                            fontWeight: FontWeight.bold,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // Updated navigation to the new SignupPage
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const SignupPage()),
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25.0),

                  // Email Text Field
                  TextFormField(
                    controller: _emailController,
                    style: const TextStyle(color: Colors.white), // Text color white
                    keyboardType: TextInputType.emailAddress, // Optimized for email input
                    decoration: InputDecoration(
                      hintText: 'Email ID', // Updated placeholder
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.black.withOpacity(0.3), // Slightly transparent black
                      prefixIcon: const Icon(Icons.email, color: Colors.grey), // Updated icon
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide.none, // No border line initially
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: _borderColor, width: 1.0), // Custom border color
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: _loginButtonColor, width: 2.0), // Purple on focus
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email ID';
                      }
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                        return 'Please enter a valid email ID';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15.0),

                  // Password Text Field (remains the same)
                  TextFormField(
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Password',
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.black.withOpacity(0.3),
                      prefixIcon: const Icon(Icons.lock, color: Colors.grey),
                      // --- Suffix Icon for password visibility ---
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible; // Toggle state
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: _borderColor, width: 1.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: BorderSide(color: _loginButtonColor, width: 2.0),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _forgotPassword,
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: _loginButtonColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15.0),

                  // Login Button
                  ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _loginButtonColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text(
                      'LOGIN',
                      style: TextStyle(fontSize: 18.0, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 30.0),

                  // "Or log in with:" section
                  Row(
                    children: <Widget>[
                      const Expanded(child: Divider(color: _borderColor, thickness: 1)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'Or log in with:',
                          style: TextStyle(color: Colors.grey[400]),
                        ),
                      ),
                      const Expanded(child: Divider(color: _borderColor, thickness: 1)),
                    ],
                  ),
                  const SizedBox(height: 20.0),

                  // Google Login Button
                  OutlinedButton.icon(
                    onPressed: _loginWithGoogle,
                    icon: Image.asset(
                      'assets/images/Google1.png', // Ensure this path is correct
                      height: 24.0,
                    ),
                    label: const Text(
                      'Login with Google',
                      style: TextStyle(color: Colors.white, fontSize: 16.0),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14.0),
                      side: const BorderSide(color:Colors.redAccent, width: 1.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                  const SizedBox(height: 16.0),

                  // Facebook Login Button
                  OutlinedButton.icon(
                    onPressed: _loginWithFacebook,
                    icon: Image.asset(
                      'assets/images/Phone.png', // Ensure this path is correct
                      height: 24.0,
                    ),
                    label: const Text(
                      'Login with Phone Number',
                      style: TextStyle(color: Colors.white, fontSize: 16.0),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14.0),
                      side: const BorderSide(color: Colors.blue, width: 1.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

