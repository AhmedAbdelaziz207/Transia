import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:transia/models/service_data.dart';
import 'package:transia/screens/about_screen.dart';
import 'package:transia/screens/landing_screen.dart';
import 'package:transia/screens/service_details.dart';
import 'package:transia/screens/translations_service.dart';
import '../utils/pref_manager.dart';
import 'contact_screen.dart';

class ServiceItem {
  final String svgAsset;
  final String title;
  final int? id;
  final Color backgroundColor;
  final Color textColor;
  final Color buttonColor;

  ServiceItem({
    this.id,
    required this.svgAsset,
    required this.title,
    required this.backgroundColor,
    required this.textColor,
    required this.buttonColor,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List of service items based on the provided image
    final List<ServiceItem> services = [
      ServiceItem(
        id: 0,
        svgAsset: 'assets/images/trans.png',
        title: 'certifiedTranslation'.tr(),
        backgroundColor: const Color(0xFFE0E0E0),
        textColor: Colors.white,
        buttonColor: Colors.red,
      ),
      ServiceItem(
        id: 1,
        svgAsset: 'assets/images/ad.png',
        title: 'advertising'.tr(),
        backgroundColor: const Color(0xFFE0E0E0),
        textColor: Colors.white,
        buttonColor: Colors.black,
      ),
      ServiceItem(
        id: 4,
        svgAsset: 'assets/images/elec.png',
        title: 'electronicServices'.tr(),
        backgroundColor: const Color(0xFFE0E0E0),
        textColor: Colors.white,
        buttonColor: Colors.black,
      ),

      ServiceItem(
        id: 3,
        svgAsset: 'assets/images/marketing.png',
        title: 'digitalMarketing'.tr(),
        backgroundColor: const Color(0xFFE0E0E0),
        textColor: Colors.white,
        buttonColor: Colors.red,
      ),
      ServiceItem(
        id: 2,
        svgAsset: 'assets/images/serv4.png',
        title: 'informationTechnology'.tr(),
        backgroundColor: const Color(0xFFE0E0E0),
        textColor: Colors.white,
        buttonColor: Colors.red,
      ),
      ServiceItem(
        id: 6,
        svgAsset: 'assets/images/student.png',
        title: 'studentServices'.tr(),
        backgroundColor: const Color(0xFFE0E0E0),
        textColor: Colors.white,
        buttonColor: Colors.black,
      ),
      ServiceItem(
        id: 7,
        svgAsset: 'assets/images/screen1.png',
        title: 'screensAndBoards'.tr(),
        backgroundColor: const Color(0xFFE0E0E0),
        textColor: Colors.white,
        buttonColor: Colors.black,
      ),
      ServiceItem(
        id: 8,
        svgAsset: 'assets/images/engg.png',
        title: 'engineeringPlans'.tr(),
        backgroundColor: const Color(0xFFE0E0E0),
        textColor: Colors.white,
        buttonColor: Colors.red,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "welcome".tr(),
              style: GoogleFonts.cairo(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
        backgroundColor: Colors.white,
        title: Image.asset(
          "assets/images/app_logo.png",
          width: 120,
          height: 60,
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.red),
              child: Text(
                'menu'.tr(),
                style: GoogleFonts.cairo(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ContactUsScreen()),
                );
              },
              leading: Icon(Icons.support_agent, color: Colors.black),
              title: Text(
                'customerService'.tr(),
                style: GoogleFonts.cairo(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutScreen()),
                );
              },
              leading: const Icon(Icons.info_outline, color: Colors.black),
              title: Text(
                'aboutTransia'.tr(),
                style: GoogleFonts.cairo(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Language Toggle
            ListTile(
              leading: Icon(Icons.language, color: Colors.black),
              title: Text(
                'language'.tr(),
                style: GoogleFonts.cairo(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Switch(
                value: context.locale.languageCode == 'ar',
                onChanged: (value) {
                  context.setLocale(Locale(value ? 'ar' : 'en'));
                },
                activeColor: Colors.red,
                activeTrackColor: Colors.red.shade200,
              ),
            ),
            ListTile(
              onTap: () {
                PrefManager.clear();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LandingScreen()),
                );
              },
              leading: const Icon(Icons.logout, color: Colors.black),
              title: Text(
                'logout'.tr(),
                style: GoogleFonts.cairo(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 30.0,
            ),
            child: Column(
              children: [
                // Header Section
                Text(
                  'ourServices'.tr(),
                  style: GoogleFonts.cairo(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFF44336),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'servicesDescription'.tr(),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cairo(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 40),

                // Services Grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Using 2 columns for mobile layout
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        if (services[index].id == 0) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TranslationScreen(),
                            ),
                          );
                          return;
                        }
                        final service = getServicesData().firstWhere(
                          (service) => service.id == services[index].id,
                          orElse: () => throw Exception('Service not found'),
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                    ServiceDetailsScreen(service: service),
                          ),
                        );
                      },
                      child: ServiceCard(item: services[index]),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget for each service card in the grid
class ServiceCard extends StatelessWidget {
  final ServiceItem item;

  const ServiceCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: item.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // SVG Icon
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              // NOTE: You need to have the SVG files in your assets/icons/ folder.
              // I'm using a placeholder here.
              child: Image.asset(item.svgAsset),
            ),
          ),
          // Title Button
          SizedBox(height: 10),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(
                color: item.buttonColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  item.title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cairo(
                    color: item.textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
