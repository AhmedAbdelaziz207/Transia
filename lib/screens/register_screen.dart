import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:transia/screens/home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  void _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });

      await Future.delayed(const Duration(seconds: 2)); // Simulate API call

      setState(() {
        isLoading = false;
      });

      // You can now navigate or show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registration Successful")),
      );
      Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: SafeArea(
        child: Stack(
          children: [
            Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/app_logo.png',
                    width: 200,
                    height: 200,
                  ),
                  const SizedBox(height: 30),

                  // Username
                  _buildInputField(
                    controller: usernameController,
                    icon: Icons.person,
                    hint: "Username",
                    validator: (value) =>
                    value!.isEmpty ? "Enter username" : null,
                  ),

                  // Mobile
                  _buildInputField(
                    controller: mobileController,
                    icon: Icons.phone,
                    hint: "Mobile",
                    inputType: TextInputType.phone,
                    validator: (value) =>
                    value!.isEmpty ? "Enter mobile number" : null,
                  ),

                  // Password
                  _buildInputField(
                    controller: passwordController,
                    icon: Icons.lock,
                    hint: "Password",
                    isPassword: true,
                    validator: (value) =>
                    value!.length < 6 ? "Minimum 6 characters" : null,
                  ),

                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: isLoading ? null : _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      minimumSize: const Size(200, 50),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(
                      color: Colors.black,
                    )
                        : const Text(
                      "Register",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // WhatsApp Floating Button
            Positioned(
              bottom: 30,
              left: 20,
              child: GestureDetector(
                onTap: () {
                  // Handle WhatsApp contact here
                },
                child: SvgPicture.asset(
                  'assets/images/whatsapp.svg',
                  width: 60,
                  height: 60,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    TextInputType inputType = TextInputType.text,
    String? Function(String?)? validator,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 2),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                controller: controller,
                obscureText: isPassword,
                style: const TextStyle(color: Colors.white),
                keyboardType: inputType,
                validator: validator,
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: const TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
