import 'package:dental_clinic/view/patint/chat/controller/chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class MessageInputField extends StatelessWidget {
  const MessageInputField({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<ChatController>();
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 13),
        height: 52,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus!.unfocus();
                },
                onChanged: (v) => ctrl.input.value = v,
                controller: TextEditingController(text: ctrl.input.value)
                  ..selection = TextSelection.collapsed(
                    offset: ctrl.input.value.length,
                  ),
                style: const TextStyle(
                  color: AppColors.whiteFFFFFF,
                  fontSize: 16,
                ),
                decoration: const InputDecoration(
                  hintText: 'Type a message',
                  hintStyle: TextStyle(
                    color: AppColors.whiteFFFFFF,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                'assets/icons/ic_attach_file.svg',
                color: AppColors.whiteFFFFFF,
                width: 24,
                height: 24,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                'assets/icons/ic_send.svg',
                color: AppColors.whiteFFFFFF,
                width: 24,
                height: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
