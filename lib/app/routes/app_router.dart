import 'package:flutter/material.dart';
import 'package:gobabi/presentation/views/screens/first_splash_screen.dart';
import 'package:gobabi/presentation/views/screens/location_permission_screen.dart';
import 'package:gobabi/presentation/views/screens/onboarding_screen.dart';

import '../../presentation/views/screens/add_card_screen.dart';
import '../../presentation/views/screens/address_screen.dart';
import '../../presentation/views/screens/addresses_saved_screen.dart';
import '../../presentation/views/screens/card_details_screen.dart';
import '../../presentation/views/screens/card_success_screen.dart';
import '../../presentation/views/screens/create_profil_screen.dart';
import '../../presentation/views/screens/destination_screen.dart';
import '../../presentation/views/screens/home_screen.dart';
import '../../presentation/views/screens/operator_screen.dart';
import '../../presentation/views/screens/otp_screen.dart';
import '../../presentation/views/screens/recharge_detail_screen.dart';
import '../../presentation/views/screens/recharge_screen.dart';
import '../../presentation/views/screens/requested_course_screen.dart';
import '../../presentation/views/screens/second_splash_screen.dart';
import '../../presentation/views/screens/sign_in_screen.dart';
import '../../presentation/views/screens/update_position_screen.dart';

class AppRouter {
  static const String firstSplashScreen = '/firstSplashScreen';
  static const String secondSplashScreen = '/secondSplashScreen';
  static const String onboardingScreen = '/onboardingScreen';
  static const String signInScreen = '/signInScreen';
  static const String otpScreen = '/otpScreen';
  static const String createProfilScreen = '/createProfilScreen';
  static const String locationPermissionScreen = '/locationPermissionScreen';
  static const String homeScreen = '/homeScreen';
  static const String updatePositionScreen = '/updatePositionScreen';
  static const String destinationScreen = '/destinationScreen';
  static const String addressesSavedScreen = '/addressesSavedScreen';
  static const String requestedCourseScreen = '/requestedCourseScreen';
  static const String rechargeScreen = '/rechargeScreen';
  static const String operatorScreen = '/operatorScreen';
  static const String rechargeDetailScreen = '/rechargeDetailScreen';
  static const String addCardScreen = '/addCardScreen';
  static const String cardSuccessScreen = '/cardSuccessScreen';
  static const String cardDetailScreen = '/cardDetailScreen';
  static const String addressScreen = '/addressScreen';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return _createRoute(const FirstSplashScreen());
      case secondSplashScreen:
        return _createRoute(const SecondSplashScreen());
      case onboardingScreen:
        return _createRoute(const OnboardingScreen());
      case signInScreen:
        return _createRoute(const SignInScreen());
      case otpScreen:
        return _createRoute(const OtpScreen());
      case createProfilScreen:
        return _createRoute(const CreateProfilScreen());
      case locationPermissionScreen:
        return _createRoute(const LocationPermissionScreen());
      case updatePositionScreen:
        return _createRoute(const UpdatePositionScreen());
      case destinationScreen:
        return _createRoute(const DestinationScreen());
      case addressesSavedScreen:
        return _createRoute(const AddressesSavedScreen());
      case requestedCourseScreen:
        return _createRoute(const RequestedCourseScreen());
      case rechargeScreen:
        return _createRoute(const RechargeScreen());
      case operatorScreen:
        return _createRoute(OperatorScreen());
      case rechargeDetailScreen:
        final args = settings.arguments as Map<String, dynamic>;
        return _createRoute(RechargeDetailScreen(recharge: args));
      case addCardScreen:
        return _createRoute(AddCardScreen());
      case cardSuccessScreen:
        return _createRoute(CardSuccessScreen());
      case cardDetailScreen:
        return _createRoute(CardDetailScreen());
      case addressScreen:
        return _createRoute(AddressScreen());

      case homeScreen:
        return _createRoute(const HomeScreen());
      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(body: Center(child: Text('Page non trouvée'))),
        );
    }
  }

  static Route _createRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = 0.0;
        const end = 1.0;
        const curve = Curves.easeIn;
        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        var opacityAnimation = animation.drive(tween);
        return FadeTransition(opacity: opacityAnimation, child: child);
      },
    );
  }
}
