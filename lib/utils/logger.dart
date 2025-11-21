class AppLogger {
  static void apiRequest(String method, String url, {dynamic data}) {}

  static void apiResponse(int statusCode, String url, {dynamic data}) {}

  static void apiError(String method, String url, dynamic error) {}
}
