
import 'package:dental_clinic/view/auth_welcome/auth_welcome_page.dart';
import 'package:dental_clinic/view/chat/chat_page.dart';
import 'package:dental_clinic/view/coupons/coupons_page.dart';
import 'package:dental_clinic/view/doctor/doctor_page.dart';
import 'package:dental_clinic/view/edit_profile/edit_profile_page.dart';
import 'package:dental_clinic/view/forgot_password/forgot_password_page.dart';
import 'package:dental_clinic/view/login/login_page.dart';
import 'package:dental_clinic/view/navigation/main_navigation_page.dart';
import 'package:dental_clinic/view/oral_diagnosis/oral_diagnosis_page.dart';
import 'package:dental_clinic/view/otp/otp_page.dart';
import 'package:dental_clinic/view/password_reset/password_reset_page.dart';
import 'package:dental_clinic/view/payments/payments_page.dart';
import 'package:dental_clinic/view/privacy_policy/privacy_policy_page.dart';
import 'package:dental_clinic/view/register/register_page.dart';
import 'package:dental_clinic/view/supports/supports_page.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.authWelcome, page: () => const AuthWelcomePage()),
    GetPage(name: AppRoutes.login, page: () => const LoginPage()),
    GetPage(name: AppRoutes.register, page: () => const RegisterPage()),
    GetPage(name: AppRoutes.navigation, page: () => MainNavigationPage()),
    GetPage(name: AppRoutes.forgotPassword,page: () => const ForgotPasswordPage(),),
    GetPage(name: AppRoutes.opt, page: () => OtpPage()),
    GetPage(name: AppRoutes.passwordReset, page: () => PasswordResetPage()),
    GetPage(name: AppRoutes.Editprofile, page: () => EditProfilePage()),
    GetPage(name: AppRoutes.doctor, page: () => DoctorPage()),
    GetPage(name: AppRoutes.supports,page: () =>  SupportsPage(),),
    GetPage(name: AppRoutes.chat, page: () => const ChatPage()),
    GetPage(name: AppRoutes.payments, page: () => const PaymentsPage()),
    GetPage(name: AppRoutes.oralDiagnosis,page: () =>  OralDiagnosisPage(),),
    GetPage(name: AppRoutes.coupon,page: () => const CouponsPage(),),
    GetPage(name: AppRoutes.privacypolicy,page: () =>  PrivacySecurityPage(),),

  ];
}
