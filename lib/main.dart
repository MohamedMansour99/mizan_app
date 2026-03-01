import 'package:flutter/material.dart';
import 'package:mizan_app/core/const/constants.dart';
import 'package:mizan_app/core/routes/app_rourter.dart';
import 'package:mizan_app/core/routes/app_routes.dart';
import 'package:bingo/bingo.dart';
import 'package:mizan_app/features/login/data/user.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Bingo.setup();
  Bingo.register<User>((json) => User.fromMap(json));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenSize.intial(context);
    return MaterialApp(
      title: 'Mizan App',
      theme: ThemeData(primarySwatch: Colors.blue, scaffoldBackgroundColor: Colors.white),
      routes: AppRouter().appRouter,
      initialRoute: AppRoutes.splash.name,
      debugShowCheckedModeBanner: false,
    );
  }
}
