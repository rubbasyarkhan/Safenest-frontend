import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:safenest_flutter/providers/auth_provider.dart';
import 'package:safenest_flutter/routes/app_routes.dart';
import 'package:safenest_flutter/screens/auth/login_screen.dart';
import 'package:safenest_flutter/screens/auth/signup_screen.dart';
import 'package:safenest_flutter/screens/home/home_screen.dart';

void main() {
  runApp(const SafeNestApp());
}

class SafeNestApp extends StatelessWidget {
  const SafeNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        title: 'SafeNest',
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.login,
        routes: {
          AppRoutes.login: (_) => const LoginScreen(),
          AppRoutes.signup: (_) => const SignupScreen(),
          AppRoutes.home: (_) => const HomeScreen(),
        },
      ),
    );
  }
}
