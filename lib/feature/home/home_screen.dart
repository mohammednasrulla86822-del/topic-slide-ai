import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:topic_slide_ai/feature/widgets/custom_text_field.dart';
import 'package:topic_slide_ai/feature/widgets/primary_button.dart';
import '../../providers/auth_provider.dart';
import '../../providers/home_provider.dart';
import '../../config/theme/app_colors.dart';
import '../../config/theme/text_styles.dart';
import 'package:path/path.dart' as p;
import '../../providers/theme_provider.dart';
import '../result/pdf_viewer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextEditingController topicController;
  late final TextEditingController extraInfoController;
  late final TextEditingController slideCountController;
  late final TextEditingController watermarkWidthController;
  late final TextEditingController watermarkHeightController;
  late final TextEditingController watermarkUrlController;
  late final TextEditingController watermarkPositionController;

  @override
  void initState() {
    super.initState();
    topicController = TextEditingController();
    extraInfoController = TextEditingController();
    slideCountController = TextEditingController();
    watermarkWidthController = TextEditingController();
    watermarkHeightController = TextEditingController();
    watermarkUrlController = TextEditingController();
    watermarkPositionController = TextEditingController();
  }

  @override
  void dispose() {
    topicController.dispose();
    extraInfoController.dispose();
    slideCountController.dispose();
    watermarkWidthController.dispose();
    watermarkHeightController.dispose();
    watermarkUrlController.dispose();
    watermarkPositionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context, listen: false);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text('Create Presentation',
                style: AppTextStyles.textTheme.headlineMedium),
            actions: [
              Consumer2<ThemeProvider, AuthProvider>(
                builder: (context, themeProvider, authProvider, child) {
                  return PopupMenuButton<String>(
                    offset: Offset(0, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 10,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                        child: Icon(Icons.person, color: Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        enabled: false,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              authProvider?.userEmail ?? "User",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8),
                            Divider(height: 1),
                            SizedBox(height: 8),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(themeProvider.isDarkMode ? "Dark Mode" : "Light Mode"),
                            Switch(
                              value: themeProvider.isDarkMode,
                              onChanged: (val) {
                                themeProvider.toggleTheme();
                                Navigator.pop(context); // close menu
                              },
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        onTap: () => authProvider.logout(context),
                        child: Row(
                          children: [
                            Icon(Icons.logout, color: Colors.red.shade600),
                            SizedBox(width: 12),
                            Text("Logout", style: TextStyle(color: Colors.red.shade600)),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(width: 8),
            ],
          ),
        body: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Topic', style: AppTextStyles.textTheme.titleSmall),
                    SizedBox(height: 8),
                    CustomTextField(
                      controller: topicController,
                      label: 'Enter your topic…',
                      onChanged: (v) {
                        if (v != null) provider.setTopic(v);
                      },
                    ),
                    SizedBox(height: 18),

                    Text('Options', style: AppTextStyles.textTheme.titleSmall),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile<String>(
                            title: Text('Default Template'),
                            value: 'Default',
                            groupValue: provider.templateType,
                            contentPadding: EdgeInsets.zero,
                            onChanged: provider.setTemplateType,
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            title: Text('Editable Template'),
                            value: 'Editable',
                            groupValue: provider.templateType,
                            contentPadding: EdgeInsets.zero,
                            onChanged: provider.setTemplateType,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18),

                    CustomTextField(
                      controller: extraInfoController,
                      label: 'Extra Info / Focus (optional)',
                      onChanged: (v) {
                        if (v != null) provider.setExtraInfo(v);
                      },
                    ),
                    SizedBox(height: 18),

                    DropdownButtonFormField<String>(
                      value: provider.selectedTemplate.isNotEmpty
                          ? provider.selectedTemplate
                          : null,
                      items: (provider.templateType == 'Editable'
                          ? HomeProvider.editableTemplates
                          : HomeProvider.defaultTemplates)
                          .map((e) =>
                          DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) provider.setSelectedTemplate(v);
                      },
                      decoration: InputDecoration(
                          labelText: provider.templateType == 'Editable'
                              ? 'Editable Template'
                              : 'Default Template',
                          filled: true,
                          fillColor: AppColors.white),
                    ),
                    SizedBox(height: 18),

                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: slideCountController,
                            label: 'Slide Count (1-50)',
                            onChanged: (v) {
                              if (v != null) provider.setSlideCount(v);
                            },
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: provider.language,
                            items: ['en', 'fr', 'es']
                                .map((e) =>
                                DropdownMenuItem(value: e, child: Text(e)))
                                .toList(),
                            onChanged: (v) {
                              if (v != null) provider.setLanguage(v);
                            },
                            decoration:
                            InputDecoration(labelText: 'Language'),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 14),

                    SwitchListTile(
                      value: provider.aiImages,
                      onChanged: provider.setAiImages,
                      title: Text('AI Images'),
                    ),
                    SwitchListTile(
                      value: provider.imageOnEach,
                      onChanged: provider.setImageOnEach,
                      title: Text('Image on Each Slide'),
                    ),
                    SwitchListTile(
                      value: provider.googleImages,
                      onChanged: provider.setGoogleImages,
                      title: Text('Google Images'),
                    ),
                    SwitchListTile(
                      value: provider.googleText,
                      onChanged: provider.setGoogleText,
                      title: Text('Google Text'),
                    ),
                    SizedBox(height: 14),

                    DropdownButtonFormField<String>(
                      value: provider.model,
                      items: HomeProvider.models
                          .map((e) =>
                          DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) provider.setModel(v);
                      },
                      decoration: InputDecoration(labelText: 'Model'),
                    ),
                    SizedBox(height: 14),

                    DropdownButtonFormField<String>(
                      value: provider.presFor,
                      items: HomeProvider.presForList
                          .map((e) =>
                          DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) provider.setPresFor(v);
                      },
                      decoration:
                      InputDecoration(labelText: 'Presentation For'),
                    ),
                    SizedBox(height: 14),

                    ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      title: Text('Watermark (optional)',
                          style: AppTextStyles.textTheme.titleSmall),
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: CustomTextField(
                                  controller: watermarkWidthController,
                                  label: 'Width',
                                  onChanged: (v) {
                                    if (v != null) {
                                      provider.setWatermarkWidth(v);
                                    }
                                  },
                                )),
                            SizedBox(width: 12),
                            Expanded(
                                child: CustomTextField(
                                  controller: watermarkHeightController,
                                  label: 'Height',
                                  onChanged: (v) {
                                    if (v != null) {
                                      provider.setWatermarkHeight(v);
                                    }
                                  },
                                )),
                          ],
                        ),
                        SizedBox(height: 8),

                        CustomTextField(
                          controller: watermarkUrlController,
                          label: 'Brand URL',
                          onChanged: (v) {
                            if (v != null) provider.setWatermarkUrl(v);
                          },
                        ),
                        SizedBox(height: 8),

                        CustomTextField(
                          controller: watermarkPositionController,
                          label: 'Position',
                          onChanged: (v) {
                            if (v != null) {
                              provider.setWatermarkPosition(v);
                            }
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 26),

                    ElevatedButton(
                      onPressed: () async {
                        await provider.generatePdfAsset();
                      },
                      child: provider.loading
                          ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('Generate'),
                    ),

                    const SizedBox(height: 28),

                    // Inside HomeScreen build method, replace the preview card with this:
                    if (provider.localPreviewPath != null && provider.localPreviewPath!.isNotEmpty)
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.picture_as_pdf, color: Colors.red.shade600),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      p.basename(provider.localPreviewPath!),
                                      style: AppTextStyles.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  TextButton.icon(
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => PdfViewerScreen(
                                            localPath: provider.localPreviewPath!,
                                            fileName: p.basename(provider.localPreviewPath!),
                                            fileUrl: '',
                                          ),
                                        ),
                                      );
                                    },
                                    icon: Icon(Icons.remove_red_eye, size: 20),
                                    label: Text('Preview PDF'),
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.blue.shade700,
                                    ),
                                  ),
                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      final savedPath = await provider.downloadPdfToDocuments();
                                      if (savedPath != null && context.mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Downloaded: ${p.basename(savedPath)}'),
                                            backgroundColor: Colors.green,
                                            action: SnackBarAction(
                                              label: 'Open',
                                              textColor: Colors.white,
                                              onPressed: () {
                                                // Optional: open file explorer (platform dependent)
                                              },
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    icon: Icon(Icons.download, size: 18),
                                    label: Text('Download'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.shade600,
                                      foregroundColor: Colors.white,
                                      padding: EdgeInsets.symmetric(horizontal: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                    // if (provider.localPreviewPath != null &&
                    //     provider.localPreviewPath!.isNotEmpty)
                    //   Card(
                    //     elevation: 2,
                    //     margin: const EdgeInsets.only(top: 16),
                    //     child: Padding(
                    //       padding: const EdgeInsets.all(18.0),
                    //       child: Column(
                    //         crossAxisAlignment: CrossAxisAlignment.start,
                    //         children: [
                    //           Text(
                    //             'File: ${p.basename(provider.localPreviewPath!)}',
                    //             style: AppTextStyles.textTheme.titleSmall,
                    //           ),
                    //           const SizedBox(height: 10),
                    //           Row(
                    //             children: [
                    //               InkWell(
                    //                 child: Text('Preview PDF',
                    //                     style: TextStyle(
                    //                         color: Colors.blue,
                    //                         decoration:
                    //                         TextDecoration.underline)),
                    //                 onTap: () {
                    //                   Navigator.of(context).push(
                    //                     MaterialPageRoute(
                    //                       builder: (_) => PdfViewerScreen(
                    //                         fileUrl: '',
                    //                         localPath:
                    //                         provider.localPreviewPath!,
                    //                         fileName: p.basename(provider
                    //                             .localPreviewPath!),
                    //                       ),
                    //                     ),
                    //                   );
                    //                 },
                    //               ),
                    //               const SizedBox(width: 30),
                    //               ElevatedButton.icon(
                    //                 icon: const Icon(Icons.download),
                    //                 label: const Text('Download'),
                    //                 onPressed: () async {
                    //                   final savedPath = await provider
                    //                       .downloadPdfToDocuments();
                    //                   if (savedPath != null) {
                    //                     ScaffoldMessenger
                    //                         .of(context)
                    //                         .showSnackBar(
                    //                       SnackBar(
                    //                         content: Text(
                    //                             'PDF downloaded to $savedPath'),
                    //                         backgroundColor: Colors.green,
                    //                       ),
                    //                     );
                    //                   } else {
                    //                     ScaffoldMessenger
                    //                         .of(context)
                    //                         .showSnackBar(
                    //                       SnackBar(
                    //                         content: Text(provider.error ??
                    //                             'Download error.'),
                    //                         backgroundColor: Colors.red,
                    //                       ),
                    //                     );
                    //                   }
                    //                 },
                    //               ),
                    //             ],
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ),

                    if (provider.error != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: Text(
                          provider.error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
