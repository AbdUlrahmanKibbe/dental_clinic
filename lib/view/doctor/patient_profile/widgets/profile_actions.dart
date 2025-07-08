// lib/doctor/patient_profile/widgets/profile_actions.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class ProfileActions extends StatelessWidget {
  final String phoneNumber;
  const ProfileActions({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _ActionButton(
          icon: Icons.call,
          label: 'Ara',
          onTap: () {
            _makePhoneCall(phoneNumber);
          },
        ),
        _ActionButton(
          icon: Icons.notifications,
          label: 'Bildirim',
          onTap: () {
            _showNotificationDialog(context);
          },
        ),
        _ActionButton(
          icon: Icons.message,
          label: 'SMS',
          onTap: () {
            _showSmsDialog(context, phoneNumber);
          },
        ),
      ],
    );
  }

  Future<void> _makePhoneCall(String number) async {
    final callUrl = 'tel:$number';
    try {
      await launchUrlString(callUrl);
    } catch (e) {
      Get.snackbar('Hata', 'Telefon yapılamıyor');
    }
  }

  void _showNotificationDialog(BuildContext context) {
    final titleController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 24,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Bildirim Gönder',
                      style: AppTextStyles.header.copyWith(fontSize: 20),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: AppColors.textPrimary),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  onTapOutside: (side) {
                    FocusManager.instance.primaryFocus!.unfocus();
                  },
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: 'Başlık',
                    filled: true,
                    fillColor: AppColors.inputBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  onTapOutside: (side) {
                    FocusManager.instance.primaryFocus!.unfocus();
                  },
                  controller: descController,
                  decoration: InputDecoration(
                    labelText: 'Açıklama',
                    filled: true,
                    fillColor: AppColors.inputBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  maxLines: 4,
                  textAlignVertical: TextAlignVertical.top,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    final title = titleController.text.trim();
                    final desc = descController.text.trim();
                    if (title.isNotEmpty && desc.isNotEmpty) {
                      // TODO: Send notification logic
                      Navigator.of(ctx).pop();
                    }
                  },
                  child: Text('Gönder', style: AppTextStyles.button),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSmsDialog(BuildContext context, String number) {
    final smsController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 24,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'SMS Gönder',
                      style: AppTextStyles.header.copyWith(fontSize: 20),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: AppColors.textPrimary),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  onTapOutside: (side) {
                    FocusManager.instance.primaryFocus!.unfocus();
                  },
                  controller: smsController,
                  decoration: InputDecoration(
                    hintText: 'Mesajınızı yazın',
                    filled: true,
                    fillColor: AppColors.inputBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  maxLines: 4,
                  textAlignVertical: TextAlignVertical.top,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () async {
                    final message = smsController.text.trim();
                    if (message.isNotEmpty) {
                      final uri = 'sms:$number?body=$message';
                      try {
                        await launchUrlString(uri);
                      } catch (e) {
                        Get.snackbar('Hata', 'SMS gönderilemiyor');
                      }
                      Navigator.of(ctx).pop();
                    }
                  },
                  child: Text('Gönder', style: AppTextStyles.button),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 102,
        height: 33,
        decoration: const ShapeDecoration(
          color: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: Colors.white),
            const SizedBox(width: 4),
            Text(
              label,
              style: AppTextStyles.body.copyWith(
                color: Colors.white,
                fontSize: 12,
                height: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
