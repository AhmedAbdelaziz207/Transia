import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart'; // for WhatsApp
import 'package:easy_localization/easy_localization.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  // Controllers for each field
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendToWhatsApp() async {
    String phone = "+966544214748"; // WhatsApp number
    String name = _nameController.text.trim();
    String phoneInput = _phoneController.text.trim();
    String email = _emailController.text.trim();
    String message = _messageController.text.trim();

    if (name.isEmpty || phoneInput.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("pleaseEnterAllFields".tr())));
      return;
    }

    String fullMessage =
        "${"whatsappName".tr()}$name\n${"whatsappPhone".tr()}$phoneInput\n${"whatsappEmail".tr()}$email\n${"whatsappMessage".tr()}$message";

    final Uri whatsappUri = Uri.parse(
      "https://wa.me/${phone.replaceAll('+', '')}?text=${Uri.encodeComponent(fullMessage)}",
    );

    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("couldNotOpenWhatsApp".tr())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "contactUs".tr(),
          style: GoogleFonts.cairo(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.red,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/contact.png',
                    height: 140,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    "experienceInTranslation".tr(),
                    style: GoogleFonts.cairo(fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),
                _buildSectionTitle("paymentMethod".tr()),
                Text(
                  "bankAccountDetails".tr(),
                  style: GoogleFonts.cairo(fontSize: 14),
                ),
                const SizedBox(height: 6),
                Text(
                  "accountNumber".tr(),
                  style: GoogleFonts.cairo(fontSize: 14, color: Colors.red),
                ),
                Text(
                  "iban".tr(),
                  style: GoogleFonts.cairo(fontSize: 14, color: Colors.red),
                ),
                const SizedBox(height: 12),
                Text(
                  "officesSpread".tr(),
                  style: GoogleFonts.cairo(fontSize: 14),
                ),
                const SizedBox(height: 24),
                _buildSectionTitle("workingHours".tr(), color: Colors.red),
                Text("saturdayToThursday".tr(), style: GoogleFonts.cairo()),
                Text("friday".tr(), style: GoogleFonts.cairo()),
                const SizedBox(height: 8),
                Text("mobileNumbers".tr(), style: GoogleFonts.cairo()),
                const SizedBox(height: 20),
                Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        Center(
                          child: Text(
                            "contactUs".tr(),
                            style: GoogleFonts.cairo(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.red.shade900,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildTextField(
                          "name".tr(),
                          controller: _nameController,
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          "phoneNumber".tr(),
                          controller: _phoneController,
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          "email".tr(),
                          controller: _emailController,
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          "message".tr(),
                          maxLines: 4,
                          isMessage: true,
                          controller: _messageController,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: _sendToWhatsApp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            minimumSize: const Size(200, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            "sendMessage".tr(),
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String hint, {
    int maxLines = 1,
    bool isMessage = false,
    TextEditingController? controller,
  }) {
    return TextFormField(
      maxLines: maxLines,
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xfff3f4f6),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: isMessage ? Colors.red.shade200 : Colors.transparent,
            width: 1.2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        hintStyle: GoogleFonts.cairo(color: Colors.grey),
      ),
    );
  }

  Widget _buildSectionTitle(String title, {Color color = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: GoogleFonts.cairo(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: color,
        ),
      ),
    );
  }
}
