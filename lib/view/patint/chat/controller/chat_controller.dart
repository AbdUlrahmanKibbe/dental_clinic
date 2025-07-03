import 'package:get/get.dart';

class ChatMessage {
  final String text;
  final bool isMe;
  final DateTime time;
  ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
  });
}

class ChatController extends GetxController {
  late final String doctorName;
  late final String imagePath;

  final messages = <ChatMessage>[].obs;
  final input = ''.obs;

@override
void onInit() {
  super.onInit();
  final args = Get.arguments as Map<String, String>;
  doctorName = args['doctorName']!;
  imagePath  = args['imagePath']!;

  final now = DateTime.now();
  messages.addAll([
    ChatMessage(
      text: 'Hi Doctor, I am cardio patient. I need your help immediately.',
      isMe: true,
      time: now.subtract(const Duration(minutes: 5)),
    ),
    ChatMessage(
      text: 'Hi, don’t worry! I am here. Let me know your situation now.',
      isMe: false,
      time: now.subtract(const Duration(minutes: 5)),
    ),
    ChatMessage(
      text: 'Hi Doctor, I am cardio patient. I need your help immediately.',
      isMe: true,
      time: now.subtract(const Duration(minutes: 3)),
    ),
    ChatMessage(
      text: 'Hi, don’t worry! I am here. Let me know your situation now.',
      isMe: false,
      time: now.subtract(const Duration(minutes: 3)),
    ),
    ChatMessage(
      text: 'Hi Doctor, I am cardio patient. I need your help immediately.',
      isMe: true,
      time: now.subtract(const Duration(minutes: 1)),
    ),
  ]);
}


  void sendMessage() {
    final txt = input.value.trim();
    if (txt.isEmpty) return;
    messages.add(ChatMessage(
      text: txt,
      isMe: true,
      time: DateTime.now(),
    ));
    input.value = '';
  }
}
