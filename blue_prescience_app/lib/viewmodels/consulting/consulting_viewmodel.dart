import 'package:flutter/material.dart';
import '../../data/services/ai_consulting_service.dart';
import '../../data/models/chat_message.dart';

class ConsultingViewModel extends ChangeNotifier {
  final AIConsultingService service;

  List<ChatMessage> messages = [];

  ConsultingViewModel(this.service);

  Future<void> sendMessage(String text) async {
    messages.add(ChatMessage(
      id: DateTime.now().toString(),
      message: text,
      isUser: true,
      timestamp: DateTime.now(),
    ));

    final response = await service.askQuestion(text);

    messages.add(ChatMessage(
      id: DateTime.now().toString(),
      message: response,
      isUser: false,
      timestamp: DateTime.now(),
    ));

    notifyListeners();
  }
}
