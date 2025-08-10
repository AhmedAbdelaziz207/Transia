import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_localization/easy_localization.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.red,
        title: Text(
          "aboutTransiaTitle".tr(),
          style: GoogleFonts.cairo(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SlideFadeIn(
              delay: 0,
              child: Image.asset('assets/images/about.png', width: 200),
            ),
            const SizedBox(height: 16),

            SlideFadeIn(
              delay: 100,
              child: Text(
                'transia'.tr(),
                style: GoogleFonts.cairo(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
            const SizedBox(height: 8),

            SlideFadeIn(
              delay: 200,
              child: Text(
                'aboutDescription'.tr(),
                style: GoogleFonts.cairo(height: 1.6),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 24),

            SlideFadeIn(
              delay: 300,
              child: Text(
                'officialWebsite'.tr(),
                style: GoogleFonts.cairo(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 12),

            SlideFadeIn(
              delay: 400,
              child: BulletList(
                items: [
                  'certifiedTranslationService'.tr(),
                  'contentWriting'.tr(),
                  'webDesign'.tr(),
                  'digitalAdvertising'.tr(),
                  'dataAnalysis'.tr(),
                  'businessRegistration'.tr(),
                  'governmentProcedures'.tr(),
                  'legalServices'.tr(),
                  'academicServices'.tr(),
                  'professionalCustomerService'.tr(),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SlideFadeIn(
              delay: 500,
              child: Text(
                'whyTransia'.tr(),
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 12),
            SlideFadeIn(
              delay: 700,
              child: Image.asset('assets/images/ques.png', width: 200),
            ),

            const SizedBox(height: 24),
            SlideFadeIn(
              delay: 600,
              child: Text(
                'translationDescription'.tr(),
                textAlign: TextAlign.center,
                style: GoogleFonts.cairo(height: 1.5),
              ),
            ),

            const SizedBox(height: 24),

            SlideFadeIn(
              delay: 800,
              child: Text(
                'ourPartners'.tr(),
                style: GoogleFonts.cairo(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            SlideFadeIn(
              delay: 900,
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 20,
                children: [
                  Image.asset('assets/images/banner1.png', width: 60),
                  Image.asset('assets/images/banner2.png', width: 60),
                  Image.asset('assets/images/banner3.png', width: 60),
                  Image.asset('assets/images/banner4.png', width: 60),
                  Image.asset('assets/images/banner5.png', width: 60),
                  Image.asset('assets/images/banner6.png', width: 60),
                  Image.asset('assets/images/banner7.png', width: 60),
                  Image.asset('assets/images/banner8.png', width: 60),
                  Image.asset('assets/images/banner9.png', width: 60),
                  Image.asset('assets/images/banner10.png', width: 60),
                  Image.asset('assets/images/banner11.png', width: 60),
                  Image.asset('assets/images/banner12.png', width: 60),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// Reusable Slide + Fade animation
class SlideFadeIn extends StatelessWidget {
  final Widget child;
  final int delay;

  const SlideFadeIn({super.key, required this.child, required this.delay});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween(begin: const Offset(0, 0.1), end: Offset.zero),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
      builder: (context, offset, _) {
        return Transform.translate(
          offset: offset * 100,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity: offset == Offset.zero ? 1 : 0,
            child: child,
          ),
        );
      },
    );
  }
}

// Bullet list with Cairo font
class BulletList extends StatelessWidget {
  final List<String> items;

  const BulletList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children:
          items.map((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("• ", style: GoogleFonts.cairo(fontSize: 18)),
                  Expanded(
                    child: Text(item, style: GoogleFonts.cairo(height: 1.4)),
                  ),
                ],
              ),
            );
          }).toList(),
    );
  }
}
