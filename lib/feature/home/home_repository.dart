import 'package:dio/dio.dart';
import 'package:flutter/rendering.dart';
import '../../config/constants/api_constants.dart';
import '../../models/generate_ppt_response.dart';

/// HomeRepository wraps MagicSlides presentation generation API logic for HomeProvider
class HomeRepository {
  final Dio _dio;

  HomeRepository(this._dio);

  Future<GeneratePptResponse> generatePresentation({
    required String topic,
    required String template,
    required String email,
    required String accessId,
    String? extraInfoSource,
    String language = 'en',
    int slideCount = 10,
    bool aiImages = false,
    bool imageForEachSlide = true,
    bool googleImage = false,
    bool googleText = false,
    String model = 'gpt-4',
    String? presentationFor,
    Map<String, dynamic>? watermark,
  }) async {
    final body = {
      "topic": topic,
      "email": email,
      "accessId": accessId,
      "template": template,
      if (extraInfoSource != null && extraInfoSource.isNotEmpty)
        "extraInfoSource": extraInfoSource,
      "language": language,
      "slideCount": slideCount,
      "aiImages": aiImages,
      "imageForEachSlide": imageForEachSlide,
      "googleImage": googleImage,
      "googleText": googleText,
      "model": model,
      if (presentationFor != null && presentationFor.isNotEmpty)
        "presentationFor": presentationFor,
      if (watermark != null) "watermark": watermark,
    };
    final resp = await _dio.post(
      ApiConstants.baseUrl + ApiConstants.pptFromTopic,
      data: body,
      options: Options(contentType: 'application/json'),
    );
    if (resp.statusCode == 200) {
      debugPrint('resp.data: ${resp.data}');
      return GeneratePptResponse.fromJson(resp.data);
    }
    return GeneratePptResponse.fromJson(resp.data);
  }

  Future<GeneratePptResponse> generatePresentationWithGemini({
    required String prompt,
    required String template,
    required String email,
    required String accessId,
    required String geminiApiKey,
    String language = 'en',
    int slideCount = 10,
    bool aiImages = false,
    bool imageForEachSlide = true,
    bool googleImage = false,
    bool googleText = false,
    String model = 'gpt-4',
    String? presentationFor,
    Map<String, dynamic>? watermark,
  }) async {
    final geminiResp = await Dio().post(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=AIzaSyDYnN8b2w_DdiWzfFqtku2EvpX2NN6aKLI',
      data: {
        "contents": [
          {"parts": [{"text": prompt}]}
        ]
      },
      options: Options(contentType: 'application/json'),
    );
    if (geminiResp.statusCode == 200) {
      final geminiContent = geminiResp
          .data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '';
      // Now pass geminiContent to MagicSlides as your 'topic' or as extraInfoSource
      return await generatePresentation(
        topic: geminiContent.isNotEmpty ? geminiContent : prompt,
        template: template,
        email: email,
        accessId: accessId,
        extraInfoSource: null,
        // or geminiContent if your API wants extraInfo
        language: language,
        slideCount: slideCount,
        aiImages: aiImages,
        imageForEachSlide: imageForEachSlide,
        googleImage: googleImage,
        googleText: googleText,
        model: model,
        presentationFor: presentationFor,
        watermark: watermark,
      );
    } else {
      throw Exception('Gemini AI failed: ${geminiResp.statusMessage}');
    }
  }
}
