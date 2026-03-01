import 'package:flutter/material.dart';
import 'package:mizan_app/core/routes/app_routes.dart';
import 'package:mizan_app/features/home/ui/screen/home_screen.dart';
import 'package:mizan_app/features/installments/ui/screens/installments_screen.dart';
import 'package:mizan_app/features/login/ui/screen/login_screen.dart';
import 'package:mizan_app/features/organization/ui/screens/organization_screen.dart';
import 'package:mizan_app/features/profile/ui/screens/profile_screen.dart' show ProfileScreen;
import 'package:mizan_app/features/splash/splash_screen.dart';
import 'package:mizan_app/features/transaction/ui/screen/transaction_screen.dart';

class AppRouter {
  Map<String, Widget Function(BuildContext)> appRouter = {
    AppRoutes.splash.name: (BuildContext context) => SplashScreen(),
    AppRoutes.login.name: (BuildContext context) => LoginScreen(),
    AppRoutes.home.name: (BuildContext context) => HomeScreen(),
    ///////////
    AppRoutes.transaction.name: (BuildContext context) => TransactionScreen(),
    AppRoutes.profile.name: (BuildContext context) => ProfileScreen(),
    AppRoutes.installment.name: (BuildContext context) => InstallmentsScreen(),
    AppRoutes.organization.name: (BuildContext context) => OrganizationScreen(),
    };
}
