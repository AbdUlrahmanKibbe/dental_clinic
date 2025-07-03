import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart'; 

import 'controller/chat_controller.dart';
import 'widgets/message_bubble.dart';
import 'widgets/message_input_field.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ChatController());

    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: const BackButton(color: AppColors.white),
            title: Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(ctrl.imagePath),
                  radius: 18,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    ctrl.doctorName,
                    style: AppTextStyles.header.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              return ListView.builder(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 25,
                ),
                reverse: false,
                itemCount: ctrl.messages.length,
                itemBuilder: (_, i) {
                  final msg = ctrl.messages[i];
                  final delayMs = 250 + i * 50;
                  return FadeInUpBig(
                    duration: Duration(milliseconds: delayMs),
                    child: MessageBubble(
                      text: msg.text,
                      isMe: !msg.isMe,
                      time: msg.time,
                      imagePath: ctrl.imagePath,
                    ),
                  );
                },
              );
            }),
          ),

          FadeInUp(
            duration: const Duration(
              milliseconds: 250 + 10 * 50,
            ), 
            child: const MessageInputField(),
          ),
        ],
      ),
    );
  }
}
