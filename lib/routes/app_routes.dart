import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:my_serenata/feature/authentication/binding/sign_in_binding.dart';
import 'package:my_serenata/feature/authentication/binding/signup_binding.dart';
import 'package:my_serenata/feature/authentication/screen/sign_in_screen.dart';
import 'package:my_serenata/feature/authentication/screen/signup_screen.dart';
import 'package:my_serenata/feature/home_screen/binding/home_binding.dart';
import 'package:my_serenata/feature/home_screen/screen/home_screen.dart';
import 'package:my_serenata/feature/splash_screen/splash_screen.dart';


final List<GetPage> routes =[
  GetPage( name: AppRoutes.SPLASHSCREEN, page: ()=>  const SplashScreen()),
  GetPage( name: AppRoutes.SIGNINSCREEN, page: () => LoginScreen(), binding: SignInBinding()),
  GetPage( name: AppRoutes.SIGNUPSCREEN, page: () => SignUpScreen(), binding: SignupBinding()),
  GetPage( name: AppRoutes.HOME, page: () => HomeScreen(), binding: HomeBinding()),
  // GetPage( name: AppRoutes.PROFILESETUP, page: () => ProfileSetupScreen(), binding: ProfileSetupBinding()),
  // GetPage( name: AppRoutes.OTPVERIFICATION, page: () => OtpVerifyScreen(), binding: OtpVerifyBinding()),
  // GetPage( name: AppRoutes.FORGOTSCREEN, page: () => ForgotPasswordScreen(), binding: ForgotPasswordBinding()),
  // GetPage( name: AppRoutes.FORGOTOTPSCREEN, page: () => ResetOtpVerifyScreen(), binding: ResetOtpVerifyBinding()),
  // GetPage( name: AppRoutes.CREATENEWPASSSCREEN, page: () => CreateNewPasswordScreen(), binding: CreateNewPasswordBinding()),
  //
  // GetPage( name: AppRoutes.NOTIFICATIONS, page: () => NotificationsScreen(), binding: NotificationsBinding(),),


];


class AppRoutes {
  AppRoutes._();
  static const String SPLASHSCREEN = "/";
  static const String SIGNINSCREEN = "/SignInScreen";
  static const String SIGNUPSCREEN = "/SignUpScreen";
  static const String HOME = '/home';
  // static const String PROFILESETUP = "/ProfileSetup";
  // static const String OTPVERIFICATION = "/OtpVerify";
  // static const String FORGOTSCREEN = "/ForgotPasswordScreen";
  // static const String FORGOTOTPSCREEN = "/ResetOtpVerify";
  // static const String CREATENEWPASSSCREEN = "/CreateNewPasswordScreen";
  //
  // static const String NOTIFICATIONS = '/notifications';
}
