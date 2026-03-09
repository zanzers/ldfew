import 'dart:io';
import 'package:amcen_app/common/common_features/hotline_widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:amcen_app/utils/constant/colors.dart';
import 'package:amcen_app/utils/constant/size.dart';
import 'package:amcen_app/utils/constant/text_string.dart';
import 'package:amcen_app/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class AReport extends StatefulWidget {
  const AReport({super.key});

  @override
  State<AReport> createState() => _AReportState();
}

class _AReportState extends State<AReport> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;

  Future<void> _pickImageFromSource(ImageSource source) async {
    final XFile? image = await _picker.pickImage(source: source);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo, color: AColors.white),
                title: const Text(ATexts.gallery),
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromSource(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text(ATexts.camera),
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromSource(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = AHelperFunctions.isDarkMode(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ATexts.aReport,
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
              ),
      
              const SizedBox(height: 24),
              Text(ATexts.upLoad, style: Theme.of(context).textTheme.titleMedium),
      
              const SizedBox(height: 12),
              GestureDetector(
                onTap: _showImageSourceDialog,
                child: Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade400, width: 1.2),
                  ),
                  child: _selectedImage == null
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.image_outlined, size: 40),
                            SizedBox(height: 8),
                            Text(ATexts.tapUpLoad),
                          ],
                        )
                      : Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.file(
                                _selectedImage!,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedImage = null;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black54,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
      
              const SizedBox(height: 32),
      
              Text(ATexts.info, style: Theme.of(context).textTheme.titleMedium),
      
              const SizedBox(height: ASizes.spaceBtwInputFields),
              report_TextForm(labelName: ATexts.exName, errorName: ATexts.errorName),
              const SizedBox(height: ASizes.spaceBtwInputFields),
              report_TextForm(labelName: ATexts.exNumber, errorName: ATexts.errorNum),
              const SizedBox(height: ASizes.spaceBtwInputFields),
              report_TextForm(labelName: ATexts.exArea, errorName: ATexts.errorArea),
      
             
              const SizedBox(height: 32),
      
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    if (_selectedImage == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text(ATexts.uploadImg)),
                      );
                      return;
                    }
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text(ATexts.success)));
      
                    // Sent Data + image to backend
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(ATexts.submit),
                ),
              ),
      
              const SizedBox(height: 32),
      
              /// 🔹 HOTLINE SECTION
              Text(
                ATexts.hotline,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
              ),
      
              const SizedBox(height: ASizes.spaceBtwInputFields),
      
              HotLine_Container(),
            ],
          ),
        ),
      ),
    );
  }
}



class report_TextForm extends StatelessWidget {
  const report_TextForm({
    super.key,
    required this.labelName,
    required this.errorName,
  });

  final String labelName;
  final String errorName;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: labelName,
        border: const OutlineInputBorder(),
        labelStyle: const TextStyle(fontSize: 10, color: AColors.darkerGrey),

        errorStyle: const TextStyle(fontSize: 10, color: AColors.error),
      ),
      validator: (value) => value!.isEmpty ? errorName : null,
    );
  }
}
