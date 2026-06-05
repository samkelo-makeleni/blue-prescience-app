class AIConsultingService {
  Future<String> askQuestion(String prompt) async {
    await Future.delayed(Duration(milliseconds: 400));
    return 'AI response for: $prompt';
  }
}
