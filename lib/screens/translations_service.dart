import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:easy_localization/easy_localization.dart';

class TranslationScreen extends StatefulWidget {
  const TranslationScreen({super.key});

  @override
  State<TranslationScreen> createState() => _TranslationScreenState();
}

class _TranslationScreenState extends State<TranslationScreen> {
  Widget _animatedItem({required Widget child, required int index}) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + (index * 100)),
      curve: Curves.easeOut,
      builder: (context, value, _) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
    );
  }

  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "certifiedTranslationTitle".tr(),
          style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _animatedItem(
              index: 0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  "assets/images/trans.png",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder:
                      (context, error, stackTrace) => const Icon(
                        Icons.image_not_supported,
                        size: 100,
                        color: Colors.grey,
                      ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _animatedItem(
              index: 1,
              child: Text(
                "translationServiceDescription".tr(),
                style: const TextStyle(fontSize: 16),
              ),
            ),

            SizedBox(height: 20),
            TranslationFormScreen(),
          ],
        ),
      ),
    );
  }
}

class TranslationFormScreen extends StatefulWidget {
  const TranslationFormScreen({super.key});

  @override
  State<TranslationFormScreen> createState() => _TranslationFormScreenState();
}

class _TranslationFormScreenState extends State<TranslationFormScreen> {
  String? _selectedFromLanguage;
  String? _selectedToLanguage;
  String? _selectedFilePath;

  final TextEditingController _fileUploadController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  void sendToWhatsApp() async {
    if (_selectedFromLanguage == null ||
        _selectedToLanguage == null ||
        _selectedFilePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('pleaseSelectLanguagesAndFile'.tr())),
      );
      return;
    }

    String phone = "966544214748"; // WhatsApp number
    final text = '''
✅ ${"translationRequest".tr()}
${"originalLanguage".tr()} $_selectedFromLanguage
${"targetLanguage".tr()} $_selectedToLanguage
${"additionalNotes".tr()} ${_notesController.text.isNotEmpty ? _notesController.text : 'noNotes'.tr()}
''';

    final Uri whatsappUri = Uri.parse(
      "https://wa.me/$phone?text=${Uri.encodeComponent(text)}",
    );

    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('couldNotOpenWhatsApp'.tr())));
    }
  }

  List<String> get _languages {
    return [
      'arabic'.tr(),
      'english'.tr(),
      'french'.tr(),
      'italian'.tr(),
      'spanish'.tr(),
      'portuguese'.tr(),
      'german'.tr(),
      'russian'.tr(),
      'chinese'.tr(),
      'japanese'.tr(),
      'korean'.tr(),
      'hindi'.tr(),
      'turkish'.tr(),
      'persian'.tr(),
      'urdu'.tr(),
      'swahili'.tr(),
      'dutch'.tr(),
      'greek'.tr(),
    ];
  }

  @override
  void dispose() {
    _fileUploadController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // From Language Section
            _buildSectionTitle('from'.tr(), isRequired: true),
            const SizedBox(height: 8),
            _buildLanguageDropdown(
              hintText: 'chooseLanguage'.tr(),
              value: _selectedFromLanguage,
              onChanged: (String? newValue) {
                setState(() {
                  _selectedFromLanguage = newValue;
                });
              },
            ),
            const SizedBox(height: 20),

            // To Language Section
            _buildSectionTitle('to'.tr(), isRequired: true),
            const SizedBox(height: 8),
            _buildLanguageDropdown(
              hintText: 'chooseLanguage'.tr(),
              value: _selectedToLanguage,
              onChanged: (String? newValue) {
                setState(() {
                  _selectedToLanguage = newValue;
                });
              },
            ),
            const SizedBox(height: 20),

            // File Upload Section
            _buildSectionTitle(
              'uploadFile'.tr(),
              isRequired: true,
              icon: Icons.description,
            ),
            const SizedBox(height: 8),
            _buildFileUploadField(),
            const SizedBox(height: 20),

            // Notes (Optional) Section
            _buildSectionTitle(
              'notesOptional'.tr(),
              isRequired: false,
              icon: Icons.description,
            ),
            const SizedBox(height: 8),
            _buildNotesField(),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton.icon(
                onPressed: sendToWhatsApp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(200, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(Icons.send, color: Colors.white),
                label: Text(
                  'sendViaWhatsApp'.tr(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(
    String title, {
    bool isRequired = false,
    IconData? icon,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end, // Align to right for Arabic
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        if (isRequired)
          const Text(
            ' *',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
        if (icon != null) ...[
          const SizedBox(width: 8),
          Icon(icon, color: Colors.red, size: 18),
        ],
      ],
    );
  }

  Widget _buildLanguageDropdown({
    required String hintText,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButtonFormField<String>(
          value: value,
          hint: Text(hintText),
          isExpanded: true,
          decoration: const InputDecoration(
            border: InputBorder.none, // Remove default underline
            contentPadding: EdgeInsets.zero,
          ),
          icon: const Icon(Icons.keyboard_arrow_down),
          items:
              _languages.map((String lang) {
                return DropdownMenuItem<String>(value: lang, child: Text(lang));
              }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  void _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.single.path != null) {
      setState(() {
        _selectedFilePath = result.files.single.path!;
        _fileUploadController.text = result.files.single.name;
      });
    }
  }

  Widget _buildFileUploadField() {
    return GestureDetector(
      onTap: () {
        _pickFile();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 15.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _fileUploadController.text.isEmpty
                  ? 'chooseFile'.tr()
                  : _fileUploadController.text,
              style: TextStyle(
                color:
                    _fileUploadController.text.isEmpty
                        ? Colors.grey[600]
                        : Colors.black,
                fontSize: 16,
              ),
            ),
            Icon(Icons.description, color: Colors.red), // Red document icon
          ],
        ),
      ),
    );
  }

  Widget _buildNotesField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: _notesController,
        maxLines: 5, // Allow multiple lines for notes
        textAlign: TextAlign.right, // Align text to right for Arabic
        decoration: InputDecoration(
          hintText: 'addAdditionalNotesHere'.tr(), // Placeholder text
          hintStyle: TextStyle(color: Colors.grey[600]),
          border: InputBorder.none, // Remove default underline
          contentPadding: const EdgeInsets.symmetric(vertical: 15.0),
        ),
      ),
    );
  }
}
