import 'package:dental_clinic/view/doctor/add_coupon/doctor_add_coupon_page.dart';
import 'package:dental_clinic/view/doctor/appointments_create/appointment_create_page.dart';
import 'package:dental_clinic/view/doctor/appointmentss/doctor_appointments_page.dart';
import 'package:dental_clinic/view/doctor/asistan_add/add_asistan_page.dart';
import 'package:dental_clinic/view/doctor/assistants/assistants_page.dart';
import 'package:dental_clinic/view/doctor/coupons/doctor_coupons_page.dart';
import 'package:dental_clinic/view/doctor/home/doctor_home_page.dart';
import 'package:dental_clinic/view/doctor/navigation/doctor_main_navigation_page.dart';
import 'package:dental_clinic/view/doctor/notification_detail/doctor_notification_detail_page.dart';
import 'package:dental_clinic/view/doctor/patient_profile/patient_profile_page.dart';
import 'package:dental_clinic/view/doctor/patients/patients_page.dart';
import 'package:dental_clinic/view/doctor/patients_add/add_patient_page.dart';
import 'package:dental_clinic/view/doctor/reports/reports_page.dart';
import 'package:dental_clinic/view/doctor/reports_detail/reports_detail_page.dart';
import 'package:dental_clinic/view/doctor/tasks/tasks_page.dart';
import 'package:dental_clinic/view/doctor/tasks_add/add_task_page.dart';
import 'package:dental_clinic/view/patint/auth_welcome/auth_welcome_page.dart';
import 'package:dental_clinic/view/patint/chat/chat_page.dart';
import 'package:dental_clinic/view/patint/coupons/coupons_page.dart';
import 'package:dental_clinic/view/patint/doctor/doctor_page.dart';
import 'package:dental_clinic/view/patint/edit_profile/edit_profile_page.dart';
import 'package:dental_clinic/view/patint/forgot_password/forgot_password_page.dart';
import 'package:dental_clinic/view/patint/login/login_page.dart';
import 'package:dental_clinic/view/patint/navigation/main_navigation_page.dart';
import 'package:dental_clinic/view/patint/notification_detail/notification_detail_page.dart';
import 'package:dental_clinic/view/patint/oral_diagnosis/oral_diagnosis_page.dart';
import 'package:dental_clinic/view/patint/otp/otp_page.dart';
import 'package:dental_clinic/view/patint/password_reset/password_reset_page.dart';
import 'package:dental_clinic/view/patint/payments/payments_page.dart';
import 'package:dental_clinic/view/patint/privacy_policy/privacy_policy_page.dart';
import 'package:dental_clinic/view/patint/register/register_page.dart';
import 'package:dental_clinic/view/patint/supports/supports_page.dart';
import 'package:get/get.dart';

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
    GetPage(
    name: AppRoutes.oralDiagnosis,
    page: () {
    final args = Get.arguments as Map<String, dynamic>?; 
    final editable = args != null && args['editable'] == true;
    return OralDiagnosisPage(editable: editable);
    },
    ),
    GetPage(name: AppRoutes.coupon,page: () => const CouponsPage(),),
    GetPage(name: AppRoutes.privacypolicy,page: () =>  PrivacySecurityPage(),),

    GetPage(name: AppRoutes.doctorhome,page: () => DoctorHomePage(),),
    GetPage(name: AppRoutes.doctorappointments,page: () => const DoctorAppointmentsPage(),),
    GetPage(name: AppRoutes.appointmentCreate,page: () => const AppointmentCreatePage(),),
    GetPage(name: AppRoutes.patients,page: () => const PatientsPage(),),
    GetPage(name: AppRoutes.patientProfile,page: () => const PatientProfilePage(),),
    GetPage(name: AppRoutes.reports,page: () =>  ReportsPage(),),
    GetPage(name: AppRoutes.tasks,page: () => const TasksPage(),),
    GetPage(name: AppRoutes.add_tasks,page: () => const AddTaskPage(),),
    GetPage(name: AppRoutes.assistants,page: () => const AssistantsPage(),),

    GetPage(name: AppRoutes.doctor_main_navigation, page: () => DoctorMainNavigationPage()),
    GetPage(name: AppRoutes.reportdetail, page: () => ReportDetailPage()),
    GetPage(name: AppRoutes.add_asistan, page: () => AddAsistanPage()),
    GetPage(name: AppRoutes.add_patient, page: () => AddPatientPage()),
    GetPage(name: AppRoutes.doctor_coupons, page: () => DoctorCouponsPage()),
    GetPage(name: AppRoutes.doctor_add_coupon, page: () => DoctorAddCouponPage()),
    GetPage(name: AppRoutes.notification_detail,page: () =>  NotificationDetailPage()),
    GetPage(name: AppRoutes.doctor_notification_detail,page: () =>  DoctorNotificationDetailPage()),
    
  ];
}
