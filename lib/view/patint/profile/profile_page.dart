import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'controller/profile_controller.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_menu_item.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // 1️⃣ AppBar يدخل أولاً
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.primary,
            title: Text(
              'Hesap Bilgileri',
              style: AppTextStyles.header.copyWith(color: AppColors.white),
            ),
            centerTitle: true,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            children: [
              // 2️⃣ Header يدخل بعد 250ms
              FadeInUpBig(
                duration: const Duration(milliseconds: 250),
                child: const ProfileHeader(),
              ),

              // 3️⃣ الـ menu items تشتغل بمجموعة أولى ثم ثانية
              Obx(() {
                final items = controller.menuItems;
                final firstGroup = items.sublist(0, 5);
                final secondGroup = items.sublist(5);

                Widget buildAnimatedCard(
                  List<Map<String, String>> list,
                  int delay,
                ) {
                  return FadeInUpBig(
                    duration: Duration(milliseconds: delay),
                    child: Card(
                      color: AppColors.greyF6F6F6,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 1.5,
                      shadowColor: Colors.black12,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: list.length,
                          separatorBuilder:
                              (_, __) => const Divider(
                                height: 1,
                                color: AppColors.grey200,
                              ),
                          itemBuilder: (ctx, i) {
                            final m = list[i];
                            return ProfileMenuItem(
                              title: m['title']!,
                              iconPath: m['icon']!,
                              onTap: () {
                                if (m['title'] == 'Randevularım') {
                                  Get.toNamed(AppRoutes.doctor);
                                } else if (m['title'] == 'Kuponlar') {
                                  Get.toNamed(AppRoutes.coupon);
                                } else if (m['title'] == 'Destek') {
                                  Get.toNamed(AppRoutes.supports);
                                } else if (m['title'] == 'Ödemeler') {
                                  Get.toNamed(AppRoutes.payments);
                                } else if (m['title'] == 'Oral Diagnoz') {
                                  Get.toNamed(AppRoutes.oralDiagnosis);
                                } else if (m['title'] ==
                                    'Güvenlik ve Gizlilik') {
                                  Get.toNamed(AppRoutes.privacypolicy);
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    buildAnimatedCard(firstGroup, 300),
                    buildAnimatedCard(secondGroup, 350),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
