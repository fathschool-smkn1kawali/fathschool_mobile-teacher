import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/data/datasources/auth_local_datasource.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/onboarding_1_page.dart';
import 'package:flutter_absensi_app/presentation/home/pages/main_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/core.dart';
import 'login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateBasedOnAuthStatus();
  }

  void _navigateBasedOnAuthStatus() async {
    bool isAuth = await AuthLocalDatasource().isAuth();
    print('Auth status: $isAuth'); // Debug print

    if (isAuth) {
      Future.delayed(
        const Duration(seconds: 2),
        () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MainPage())),
      );
    } else {
      Future.delayed(
        const Duration(seconds: 2),
        () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const OnBoarding1Page())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/bg_color.png"),
              fit: BoxFit.cover,
              )
          ),
        child: Column(
          children: [
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Assets.images.logoWhite.image(),
            ),
            const Spacer(),
            Assets.images.logoCodeWithBahri.image(height: 70),
            const SpaceHeight(20.0),
          ],
        ),
      ),
    );
  }
}
