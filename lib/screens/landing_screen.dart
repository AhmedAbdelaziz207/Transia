import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:transia/screens/home_screen.dart';
import 'package:transia/screens/login_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  Future<void> _launchWhatsApp() async {
    String phone = "966544214748"; // WhatsApp number
    String message =
        "مرحبا، أريد الاستفسار عن خدماتكم"; // Default message in Arabic

    final Uri whatsappUri = Uri.parse(
      "https://wa.me/$phone?text=${Uri.encodeComponent(message)}",
    );

    await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    if (await canLaunchUrl(whatsappUri)) {
    } else {
      // Handle error - could not launch WhatsApp
      print("Could not launch WhatsApp");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Red header with background image and centered logo
          Stack(
            children: [
              // Red header with background image
              Container(
                height: 270,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                  child: Image.asset(
                    'assets/images/info-elec.png',
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),

              // Skip button at the top-right corner
              Positioned(
                top: 70,
                right: 8,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    ); // or another route
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    'skip'.tr(),
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Image.asset('assets/images/app_logo.png', height: 180, width: 180),
          Spacer(),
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
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: EdgeInsets.all(16),
              minimumSize: Size(200, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              "login".tr(),
              style: GoogleFonts.cairo(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 16),
          // ElevatedButton(
          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(builder: (context) => RegisterScreen()),
          //     );
          //   },
          //
          //   style: ElevatedButton.styleFrom(
          //     backgroundColor: Colors.red,
          //     minimumSize: Size(200, 50),
          //     padding: EdgeInsets.all(16),
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(30),
          //     ),
          //   ),
          //
          //   child: Text(
          //     "تسجيل حساب جديد",
          //     style: GoogleFonts.cairo(
          //       color: Colors.white,
          //       fontSize: 16,
          //       fontWeight: FontWeight.bold,
          //     ),
          //   ),
          // ),
          SizedBox(height: 80),
          Text(
            "doYouNeedHelp".tr(),
            style: GoogleFonts.cairo(fontSize: 16, color: Colors.grey),
          ),
          SizedBox(height: 16),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _launchWhatsApp,
        isExtended: true,
        backgroundColor: Colors.green,
        child: SvgPicture.asset('assets/images/whatsapp.svg'),
      ),
    );
  }
}
