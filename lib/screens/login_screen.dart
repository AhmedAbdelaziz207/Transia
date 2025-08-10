import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:transia/utils/pref_manager.dart';

import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();

  bool _isLoading = false;

  void _login() async {
    final password = _passwordController.text.trim();
    final mobile = _mobileController.text.trim();

    if (password.isEmpty || mobile.isEmpty || mobile.length < 10) {
      _showSnackBar("حاول مره اخرى");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );

    // PrefManager.saveUserName(password);
    PrefManager.saveMobile(mobile);
    _showSnackBar("تم التسجيل بنجاح");
    // Navigate or handle post-login logic here
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.white,
        content: Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0,horizontal: 20),
            child: Text(
              message,
              style: GoogleFonts.cairo(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 12),
                        Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  "loginAndGetOffer".tr(),
                                  style: GoogleFonts.cairo(
                                    color: Colors.black,
                                    fontSize: 18,

                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  " %50 ",
                                  style: GoogleFonts.cairo(
                                    color: Colors.red,
                                    fontSize: 32,

                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 50),
                        // Logo
                        Image.asset(
                          'assets/images/app_logo.png',
                          width: 120,
                          height: 120,
                        ),
                        const SizedBox(height: 40),

                        // // Username input
                        // _buildInputField(
                        //   controller: _usernameController,
                        //   icon: Icons.phone_android_outlined,
                        //   hintText: "Phone Number",
                        //   keyboardType: TextInputType.text,
                        // ),
                        IntlPhoneField(
                          controller: _mobileController,
                          initialCountryCode: "SA",

                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(30),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(30),
                              ),
                              borderSide: BorderSide(
                                color: Colors.black,
                                width: 2,
                              ),
                            ),
                          ),
                        ),

                        // Mobile input
                        _buildInputField(
                          controller: _passwordController,
                          icon: Icons.lock,
                          hintText: "Password",
                          isPassword: true,
                          keyboardType: TextInputType.phone,
                        ),

                        const SizedBox(height: 30),

                        _isLoading
                            ? const CircularProgressIndicator(
                              color: Colors.black,
                            )
                            : ElevatedButton(
                              onPressed: _login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                minimumSize: const Size(200, 50),
                              ),
                              child:  Text(
                                "login".tr(),
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            //
            //   // WhatsApp floating button
            //   Positioned(
            //     bottom: 30,
            //     left: 20,
            //     child: GestureDetector(
            //       onTap: () {
            //         // launch WhatsApp here
            //       },
            //       child: SvgPicture.asset(
            //         'assets/images/whatsapp.svg',
            //         width: 60,
            //         height: 60,
            //       ),
            //     ),
            //   ),
            // ],
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required IconData icon,
    required String hintText,
    isPassword = false,
    required TextInputType keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 1),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                obscureText: isPassword,
                controller: controller,
                keyboardType: keyboardType,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: const TextStyle(color: Colors.grey),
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
