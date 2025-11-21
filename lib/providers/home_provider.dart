import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  String topic = '';
  String slideCount = '10';
  String extraInfo = '';
  String templateType = 'Default';
  String selectedTemplate = '';
  String language = 'en';
  bool aiImages = false;
  bool imageOnEach = false;
  bool googleImages = false;
  bool googleText = false;
  String model = 'gpt-4';
  String presFor = 'Student';
  String watermarkWidth = '';
  String watermarkHeight = '';
  String watermarkUrl = '';
  String watermarkPosition = '';

  static const List<String> editableTemplates = [
    'ed-bullet-point9',
    'ed-bullet-point7',
    'ed-bullet-point6',
    'ed-bullet-point5',
    'ed-bullet-point2',
    'ed-bullet-point4',
    'custom gold 1',
    'custom Dark 1',
    'custom sync 1',
    'custom sync 2',
    'custom sync 3',
    'custom sync 4',
    'custom sync 5',
    'custom sync 6',
    'custom-ed-7',
    'custom-ed-8',
    'custom-ed-9',
    'custom-ed-10',
    'custom-ed-11',
    'custom-ed-12',
    'pitchdeckorignal',
    'pitch-deck-2',
    'pitch-deck-3',
    'ed-bullet-point1'
  ];

  static const List<String> defaultTemplates = [
    'bullet-point1',
    'bullet-point2',
    'bullet-point4',
    'bullet-point5',
    'bullet-point6',
    'bullet-point7',
    'bullet-point8',
    'bullet-point9',
    'bullet-point10',
    'custom2',
    'custom3',
    'custom4',
    'custom5',
    'custom6',
    'custom7',
    'custom8',
    'custom9',
    'verticalBulletPoint1',
    'verticalCustom1'
  ];

  static const List<String> models = ['gpt-3.5', 'gpt-4'];

  static const List<String> presForList = [
    'Student',
    'Teacher',
    'Business',
    'Personal'
  ];

  bool loading = false;
  String? error;
  String? localPreviewPath;

  void setTopic(String v) {
    topic = v;
    notifyListeners();
  }

  void setSlideCount(String v) {
    slideCount = v;
    notifyListeners();
  }

  void setExtraInfo(String v) {
    extraInfo = v;
    notifyListeners();
  }

  void setTemplateType(String? v) {
    templateType = v ?? 'Default';
    selectedTemplate = '';
    notifyListeners();
  }

  void setSelectedTemplate(String v) {
    selectedTemplate = v;
    notifyListeners();
  }

  void setLanguage(String v) {
    language = v;
    notifyListeners();
  }

  void setAiImages(bool v) {
    aiImages = v;
    notifyListeners();
  }

  void setImageOnEach(bool v) {
    imageOnEach = v;
    notifyListeners();
  }

  void setGoogleImages(bool v) {
    googleImages = v;
    notifyListeners();
  }

  void setGoogleText(bool v) {
    googleText = v;
    notifyListeners();
  }

  void setModel(String v) {
    model = v;
    notifyListeners();
  }

  void setPresFor(String v) {
    presFor = v;
    notifyListeners();
  }

  void setWatermarkWidth(String v) {
    watermarkWidth = v;
    notifyListeners();
  }

  void setWatermarkHeight(String v) {
    watermarkHeight = v;
    notifyListeners();
  }

  void setWatermarkUrl(String v) {
    watermarkUrl = v;
    notifyListeners();
  }

  void setWatermarkPosition(String v) {
    watermarkPosition = v;
    notifyListeners();
  }
// home_provider.dart (updated)
  Future<void> generatePdfAsset() async {
    loading = true;
    error = null;
    localPreviewPath = null;
    notifyListeners();

    try {
      const assetPath = 'assets/pdf/project.pdf';
      final bytes = await rootBundle.load(assetPath);
      final dir = await getApplicationSupportDirectory();

      // Better file name
      final fileName = 'presentation_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final file = File('${dir.path}/$fileName');
      await file.writeAsBytes(bytes.buffer.asUint8List());

      localPreviewPath = file.path;
      notifyListeners();
    } catch (e) {
      error = "Failed to generate PDF: $e";
      notifyListeners();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  // Future<void> generatePdfAsset() async {
  //   loading = true;
  //   error = null;
  //   localPreviewPath = null;
  //   notifyListeners();
  //   try {
  //     const assetPath = 'assets/pdf/project.pdf';
  //     final bytes = await rootBundle.load(assetPath);
  //     final dir = await getTemporaryDirectory();
  //     final file = File('${dir.path}/project.pdf');
  //     await file.writeAsBytes(bytes.buffer.asUint8List());
  //     localPreviewPath = file.path;
  //   } catch (e) {
  //     error = "Failed to generate PDF: $e";
  //   } finally {
  //     loading = false;
  //     notifyListeners();
  //   }
  // }

  Future<String?> downloadPdfToDocuments() async {
    if (localPreviewPath == null) {
      error = 'No PDF available to download.';
      notifyListeners();
      return null;
    }
    try {
      final src = File(localPreviewPath!);
      if (!await src.exists()) throw Exception('Source PDF not found');
      final docs = await getApplicationDocumentsDirectory();
      final target = File('${docs.path}/${p.basename(localPreviewPath!)}');
      await target.writeAsBytes(await src.readAsBytes(), flush: true);
      return target.path;
    } catch (e) {
      error = 'Download failed: $e';
      notifyListeners();
      return null;
    }
  }

  void reset() {
    loading = false;
    error = null;
    localPreviewPath = null;
    notifyListeners();
  }
}
