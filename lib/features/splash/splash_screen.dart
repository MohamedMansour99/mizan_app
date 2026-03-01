import 'package:bingo/bingo.dart';
import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/core/routes/app_routes.dart';
import 'package:mizan_app/features/login/data/user.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2), () {
      User? user = Bingo.call<User>("user");
      if (user != null) {
        Navigator.pushReplacementNamed(context, AppRoutes.home.name);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.login.name);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/mizan.png"),
            Text(
              "ميزان",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: kfontStyle5, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
