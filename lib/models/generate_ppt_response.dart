/// Response model for MagicSlides API POST /ppt_from_topic
class GeneratePptResponse {
  final bool success;
  final String? url;
  final String? message;

  GeneratePptResponse({required this.success, this.url, this.message});

  factory GeneratePptResponse.fromJson(Map<String, dynamic> json) {
    return GeneratePptResponse(
      success: json['success'] == true,
      url: json['data']?['url'] as String?,
      message: json['message'] as String?,
    );
  }
}
