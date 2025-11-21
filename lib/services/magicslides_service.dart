class MagicslidesService {
  Future<List<String>> generateSlides(String topic, int numSlides) async {
    // API call to generate slides for a topic (stub)
    await Future.delayed(Duration(seconds: 2));
    return List.generate(
        numSlides, (i) => 'Slide ${i + 1}: Content for $topic');
  }
}
