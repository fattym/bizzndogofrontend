import 'package:flutter/material.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;
import './login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Controllers for data capture
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  // --- REGISTRATION LOGIC ---
  Future<void> _handleRegister() async {
    // Basic validation
    if (_nameController.text.isEmpty || _emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showSnackBar("Please fill in all fields", Colors.orange);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        
        Uri.parse('http://localhost:3000/api/auth/register'), // Use 10.0.2.2 for Android Emulator


        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "full_name": _nameController.text.trim(),
          "email": _emailController.text.trim(),
          "password": _passwordController.text,
        }),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 201) {
        _showSnackBar("Account created! Please check your email.", Colors.green);
        // Navigate back to login
        if (!mounted) return;
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pop(context); 
        });
      } else {
        _showSnackBar(responseData['error'] ?? 'Registration failed', Colors.redAccent);
      }
    } catch (e) {
      _showSnackBar("Connection error. Is the server running?", Colors.redAccent);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, iconTheme: const IconThemeData(color: Colors.black)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Create Account", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const Text("Start your premium shopping experience", style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 30),

              // Full Name
              _inputField(controller: _nameController, label: "Full Name", icon: Icons.person_outline),
              const SizedBox(height: 20),

              // Email
              _inputField(controller: _emailController, label: "Email Address", icon: Icons.email_outlined, type: TextInputType.emailAddress),
              const SizedBox(height: 20),

              // Password
              _inputField(
                controller: _passwordController,
                label: "Password", 
                icon: Icons.lock_outline, 
                isPassword: true,
                isToggleable: true,
              ),
              const SizedBox(height: 40),

              // Register Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _isLoading ? null : _handleRegister,
                  child: _isLoading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Sign Up", style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for clean code
  Widget _inputField({
    required TextEditingController controller, 
    required String label, 
    required IconData icon, 
    bool isPassword = false, 
    bool isToggleable = false,
    TextInputType type = TextInputType.text
  }) {
    return TextField(
      controller: controller,
      keyboardType: type,
      obscureText: isPassword && !_isPasswordVisible,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        suffixIcon: isToggleable 
          ? IconButton(
              icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
              onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
            ) 
          : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}