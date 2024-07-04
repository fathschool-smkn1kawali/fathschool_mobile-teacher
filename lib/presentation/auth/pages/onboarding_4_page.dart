import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/login_page.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/onboarding_2_page.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/onboarding_3_page.dart';


import '../../../core/core.dart';

class OnBoarding4Page extends StatefulWidget {
  const OnBoarding4Page({super.key});

  @override
  State<OnBoarding4Page> createState() => _OnBoarding4PageState();
}

class _OnBoarding4PageState extends State<OnBoarding4Page> {
  @override
  void initState() {
    super.initState();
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
            const SpaceHeight(10.0),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image(
                image: AssetImage('assets/images/4on.png') 
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0,vertical: 10.0),
              child: Text(
                '''
Digunakan Oleh
SMKN 1 Kota Bengkulu 
SMK Nurul Islam Cianjur 
SMKS Muhammadiyah 3 Bandung  
                ''',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'roboto',
                  fontWeight: FontWeight.bold,
                  fontSize: 25.0
                ),
              ),
            ),
            SpaceHeight(20.0),
            Padding(
              padding: const EdgeInsets.all(40.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.push(const OnBoarding3Page());
                    },
                    child: Image(
                      image:AssetImage('assets/images/back.png') 
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                        context.push(const LoginPage());
                    },
                    child: Image(
                      image:AssetImage('assets/images/toLogin.png') 
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
