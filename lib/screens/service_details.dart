import 'dart:io';
import 'dart:ui' as ui;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:easy_localization/easy_localization.dart';
import '../models/category_data.dart';
import '../models/service_data.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final ServiceData service;
  final GlobalKey _formKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();

  ServiceDetailsScreen({super.key, required this.service});

  void _scrollToForm() {
    Scrollable.ensureVisible(
      _formKey.currentContext!,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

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

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            service.title,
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
                    service.image,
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
                  service.description,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              if (service.servicesNames != null &&
                  service.servicesNames!.isNotEmpty) ...[
                const SizedBox(height: 21),
                _animatedItem(
                  index: 2,
                  child: Text(
                    'ourServicesInThisField'.tr(),
                    style: GoogleFonts.cairo(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ...List.generate(service.servicesNames!.length, (i) {
                  return _animatedItem(
                    index: 3 + i,
                    child: BulletPoint(text: service.servicesNames![i]),
                  );
                }),
              ],
              const SizedBox(height: 16),
              _animatedItem(
                index: 5,
                child: GridView.builder(
                  itemCount: service.categories.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final item = service.categories[index];
                    return _animatedItem(
                      index: 6 + index,
                      child: ServiceGridItem(
                        service: item,
                        scrollToForm: _scrollToForm,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              _animatedItem(
                index: 10,
                child: Container(
                  key: _formKey,
                  child:
                      service.id == 8
                          ? PrintingServiceForm()
                          : ApplyServiceScreen(
                            services:
                                service.categories.map((e) => e.title).toList(),
                          ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class BulletPoint extends StatelessWidget {
  final String text;

  const BulletPoint({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check, size: 20, color: Colors.red),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: GoogleFonts.cairo())),
        ],
      ),
    );
  }
}

class ServiceGridItem extends StatelessWidget {
  final CategoryData service;
  final Function()? scrollToForm;

  const ServiceGridItem({super.key, required this.service, this.scrollToForm});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                service.image,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) => const Icon(
                      Icons.image_not_supported,
                      size: 40,
                      color: Colors.grey,
                    ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              service.title,
              style: GoogleFonts.cairo(
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              service.description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: GoogleFonts.cairo(fontSize: 12),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: scrollToForm,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(
                'requestYourServiceNow'.tr(),
                style: GoogleFonts.cairo(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ApplyServiceScreen extends StatefulWidget {
  final List<String> services;

  const ApplyServiceScreen({super.key, required this.services});

  @override
  State<ApplyServiceScreen> createState() => _ApplyServiceScreenState();
}

class _ApplyServiceScreenState extends State<ApplyServiceScreen> {
  String? selectedService;
  final TextEditingController notesController = TextEditingController();
  File? attachment;

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.single.path != null) {
      setState(() => attachment = File(result.files.single.path!));
    }
  }

  void sendToWhatsApp() {
    if (selectedService == null || notesController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('pleaseSelectServiceAndWriteNotes'.tr())),
      );
      return;
    }

    String text = '''
✅ ${'newServiceRequest'.tr()}
🔧 ${'service'.tr()} $selectedService
📝 ${'additionalNotesLabel'.tr()} ${notesController.text}
📎 ${'attachment'.tr()} ${attachment != null ? attachment!.path.split('/').last : 'noAttachment'.tr()}
''';

    final url = Uri.parse(
      "https://wa.me/966544214748?text=${Uri.encodeComponent(text)}",
    );

    // Uncomment to launch
    launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        elevation: 4,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'applyForService'.tr(),
                  style: GoogleFonts.cairo(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal[700],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              /// Service Dropdown
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: DropdownButtonFormField<String>(
                  value: selectedService,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.build, color: Colors.blueAccent),
                    labelText: 'chooseService'.tr(),
                    labelStyle: GoogleFonts.cairo(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(12),
                  isExpanded: true,
                  icon: const Icon(
                    Icons.arrow_drop_down_rounded,
                    color: Colors.blueAccent,
                  ),
                  items:
                      widget.services
                          .map(
                            (service) => DropdownMenuItem(
                              value: service,
                              child: Text(
                                service,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          )
                          .toList(),
                  onChanged: (value) => setState(() => selectedService = value),
                ),
              ),
              const SizedBox(height: 20),

              /// Notes Input
              TextFormField(
                controller: notesController,
                maxLines: 5,
                decoration: InputDecoration(
                  labelText: 'additionalNotes'.tr(),
                  hintText: 'enterAnyNotesOrImportantDetails'.tr(),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignLabelWithHint: true,
                  prefixIcon: const Icon(Icons.note_alt),
                ),
              ),
              const SizedBox(height: 16),

              /// File attachment
              Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: pickFile,
                    icon: const Icon(Icons.attach_file),
                    label: Text(
                      'attachFile'.tr(),
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  if (attachment != null)
                    Expanded(
                      child: Text(
                        attachment!.path.split('/').last,
                        style: const TextStyle(color: Colors.grey),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 32),

              /// WhatsApp Send Button
              Center(
                child: ElevatedButton.icon(
                  onPressed: sendToWhatsApp,
                  icon: const Icon(Icons.send_rounded, color: Colors.white),
                  label: Text(
                    'send'.tr(),
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 24,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PrintingServiceForm extends StatefulWidget {
  const PrintingServiceForm({super.key});

  @override
  State<PrintingServiceForm> createState() => _PrintingServiceFormState();
}

class _PrintingServiceFormState extends State<PrintingServiceForm> {
  String? _selectedPaperSize;
  String? _selectedPaperColor;
  String? _selectedBindingOption;
  final TextEditingController _designFileController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  File? attachment;

  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        attachment = File(result.files.single.path!);
        _designFileController.text = result.files.single.name;
      });
    }
  }

  Future<void> sendToWhatsApp() async {
    if (_selectedPaperSize == null ||
        _selectedPaperColor == null ||
        _selectedBindingOption == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('pleaseSelectAllRequiredOptions'.tr())),
      );
      return;
    }

    final String message = '''
✅ ${'newPrintingRequest'.tr()}
📋 ${'size'.tr()}: $_selectedPaperSize
🎨 ${'color'.tr()}: $_selectedPaperColor
🔗 ${'bindingType'.tr()}: $_selectedBindingOption
📝 ${'notes'.tr()}: ${notesController.text.isEmpty ? 'noNotes'.tr() : notesController.text}
''';

    try {
      if (attachment != null) {
        await Share.shareXFiles([XFile(attachment!.path)], text: message);
      } else {
        await Share.share(message);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${'errorDuringSending'.tr()}: $e')),
      );
    }
  }

  @override
  void dispose() {
    _designFileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          // Align labels to the right
          children: [
            // --- Paper Size Section ---
            _buildSectionTitle('paperSize'.tr(), isRequired: true),
            const SizedBox(height: 8),
            _buildPaperSizeSelection(),
            const SizedBox(height: 20),

            // --- Paper Color Section ---
            _buildSectionTitle('paperColor'.tr(), isRequired: true),
            const SizedBox(height: 8),
            _buildPaperColorSelection(),
            const SizedBox(height: 20),

            // --- Binding Section ---
            _buildSectionTitle('binding'.tr(), isRequired: true),
            const SizedBox(height: 8),
            _buildBindingOptions(),
            const SizedBox(height: 20),

            // --- Design File Upload Section ---
            _buildSectionTitle(
              'uploadDesignFileOptional'.tr(),
              isRequired: false,
            ),
            const SizedBox(height: 8),
            _buildDesignFileUploadField(),
            const SizedBox(height: 20),

            // --- Execute Request Button ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  sendToWhatsApp();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red, // Red background
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  ' ${'send'.tr()}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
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

  Widget _buildSectionTitle(String title, {bool isRequired = false}) {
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
      ],
    );
  }

  Widget _buildPaperSizeSelection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end, // Align items to the right
      children: [
        _buildSelectableButton('A2', _selectedPaperSize, (value) {
          setState(() {
            _selectedPaperSize = value;
          });
        }),
        const SizedBox(width: 10),
        _buildSelectableButton('A1', _selectedPaperSize, (value) {
          setState(() {
            _selectedPaperSize = value;
          });
        }),
        const SizedBox(width: 10),
        _buildSelectableButton('A0', _selectedPaperSize, (value) {
          setState(() {
            _selectedPaperSize = value;
          });
        }),
      ],
    );
  }

  Widget _buildPaperColorSelection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end, // Align items to the right
      children: [
        _buildSelectableButton('colored'.tr(), _selectedPaperColor, (value) {
          setState(() {
            _selectedPaperColor = value;
          });
        }),
        const SizedBox(width: 10),
        _buildSelectableButton('black'.tr(), _selectedPaperColor, (value) {
          setState(() {
            _selectedPaperColor = value;
          });
        }),
      ],
    );
  }

  Widget _buildSelectableButton(
    String text,
    String? selectedValue,
    ValueChanged<String> onChanged,
  ) {
    bool isSelected = selectedValue == text;
    return GestureDetector(
      onTap: () => onChanged(text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.red : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.red : Colors.grey.shade300,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildBindingOptions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end, // Align items to the right
      children: [
        Expanded(
          child: _buildBindingOptionCard(
            title: 'transparentBinding'.tr(), // Transparent Binding
            imagePath: 'assets/images/cover2.png', // Placeholder
            description: 'toPaperCount'.tr(), // To Paper Count: 50
            value: 'transparent',
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _buildBindingOptionCard(
            title: 'withoutBinding'.tr(), // Without Binding
            imagePath: 'assets/images/cover3.png', // Placeholder
            description: 'unlimitedPaperCount'.tr(), // Unlimited: Paper Count
            value: 'none',
          ),
        ),
      ],
    );
  }

  Widget _buildBindingOptionCard({
    required String title,
    required String imagePath,
    required String description,
    required String value,
  }) {
    bool isSelected = _selectedBindingOption == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedBindingOption = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.red : Colors.grey.shade300,
            width: 2, // Thicker border for selected
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Image.asset(
              imagePath,
              width: 100, // Adjust size as needed
              height: 100,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.broken_image,
                  size: 100,
                  color: Colors.grey,
                ); // Fallback
              },
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesignFileUploadField() {
    return GestureDetector(
      onTap: () {
        _showFilePickerBottomSheet(context);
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
            Expanded(
              // Allow text to take up space
              child: Text(
                _designFileController.text.isEmpty
                    ? 'chooseFileNoFileChosen'
                        .tr() // Default text
                    : _designFileController.text, // Display selected file name
                style: TextStyle(
                  color:
                      _designFileController.text.isEmpty
                          ? Colors.grey[600]
                          : Colors.black,
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis, // Handle long file names
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.upload_file, color: Colors.grey), // Upload icon
          ],
        ),
      ),
    );
  }

  void _showFilePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: Text('pickFromGallery'.tr()),
                onTap: () {
                  _designFileController.text =
                      'my_design_image.png'; // Simulate file selection
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: Text('takePhoto'.tr()),
                onTap: () {
                  _designFileController.text =
                      'new_photo.jpg'; // Simulate file selection
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.upload_file),
                title: Text('pickOtherFile'.tr()),
                onTap: () {
                  _designFileController.text =
                      'document.pdf'; // Simulate file selection
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _executeRequest() {
    // Basic validation
    if (_selectedPaperSize == null ||
        _selectedPaperColor == null ||
        _selectedBindingOption == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('pleaseSelectAllRequiredOptions'.tr())),
      );
      return;
    }

    sendPaperServiceToWhatsApp(
      context: context,
      designFileController: _designFileController,
      selectedPaperSize: _selectedPaperSize,
      selectedPaperColor: _selectedPaperColor,
      selectedBindingOption: _selectedBindingOption,
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('requestExecutedSuccessfully'.tr())));

    // In a real app, you would send this data to a backend.
  }

  void sendPaperServiceToWhatsApp({
    required BuildContext context,
    required String? selectedPaperSize,
    required String? selectedPaperColor,
    required String? selectedBindingOption,
    required TextEditingController designFileController,
  }) async {
    // 1. Validate required fields
    if (selectedPaperSize == null ||
        selectedPaperColor == null ||
        selectedBindingOption == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('pleaseSelectAllRequiredOptions'.tr())),
      );
      return;
    }

    // 2. Construct the WhatsApp message text
    String message = '''
✅ ${'newPrintingRequest'.tr()}:
*${'size'.tr()}*: $selectedPaperSize
*${'color'.tr()}*: $selectedPaperColor
*${'bindingType'.tr()}*: ${selectedBindingOption == 'none' ? 'withoutBindingType'.tr() : 'transparentBindingType'.tr()}
*${'designFileAttached'.tr()}*: ${designFileController.text.isNotEmpty ? designFileController.text : 'noNotes'.tr()}
''';

    // 3. Encode the message for the URL
    final String encodedMessage = Uri.encodeComponent(message);

    // 4. Construct the WhatsApp URL
    final String whatsappUrl = "https://wa.me/?text=$encodedMessage";

    // 5. Launch the URL
    try {
      if (await canLaunchUrl(Uri.parse(whatsappUrl))) {
        await launchUrl(
          Uri.parse(whatsappUrl),
          mode: LaunchMode.externalApplication,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'couldNotOpenWhatsAppPleaseMakeSureItIsInstalled'.tr(),
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${'errorOpeningWhatsApp'.tr()}: $e')),
      );
      print('Error launching WhatsApp: $e');
    }
  }
}
