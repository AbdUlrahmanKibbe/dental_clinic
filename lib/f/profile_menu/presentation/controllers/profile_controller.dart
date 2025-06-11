import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/menu_option_model.dart';

class ProfileController extends GetxController {
  final RxString userAvatarPath = 'assets/images/avatar.png'.obs;
  final RxString userName       = 'Kawsar Ahmed'.obs;
  final RxString userHandle     = '@ami_kawsar'.obs;
  final RxList<MenuOptionModel> options = <MenuOptionModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    options.assignAll([
      MenuOptionModel(
        iconPath: 'assets/icons/ic_premium.svg',
        title: 'Become a premium member',
        onTap: () {},
      ),
      MenuOptionModel(
        iconPath: 'assets/icons/ic_notification.svg',
        title: 'Notification',
        trailing: Obx(() => Switch(
          value: false,
          onChanged: (v) {},
        )),
      ),
      MenuOptionModel(
        iconPath: 'assets/icons/ic_language.svg',
        title: 'Language',
        subtitle: 'English',
        onTap: () {},
      ),
      MenuOptionModel(
        iconPath: 'assets/icons/ic_invite.svg',
        title: 'Invite a friend',
        onTap: () {},
      ),
      MenuOptionModel(
        iconPath: 'assets/icons/ic_favorite.svg',
        title: 'Favourite doctors',
        onTap: () {},
      ),
      MenuOptionModel(
        iconPath: 'assets/icons/ic_faq.svg',
        title: 'FAQs',
        onTap: () {},
      ),
      MenuOptionModel(
        iconPath: 'assets/icons/ic_help.svg',
        title: 'Help',
        onTap: () {},
      ),
    ]);
  }
}
