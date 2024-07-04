import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/onboarding_2_page.dart';


import '../../../core/core.dart';

class OnBoarding1Page extends StatefulWidget {
  const OnBoarding1Page({super.key});

  @override
  State<OnBoarding1Page> createState() => _OnBoarding1PageState();
}

class _OnBoarding1PageState extends State<OnBoarding1Page> {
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
            const SpaceHeight(70.0),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image(
                image: AssetImage('assets/images/1on.png') 
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(50.0),
              child: Text(
                '''
Banyak Aplikasi Sekolah Tapi Tidak Terintegrasi ?
              ''',
                style: TextStyle(
                  fontFamily: 'roboto',
                  fontWeight: FontWeight.bold,
                  fontSize: 35.0
                ),
              ),
            ),
            const SpaceHeight(20.0),
            GestureDetector(
              onTap: () {
                context.push(const OnBoarding2Page());
              },
              child: Image(
                image:AssetImage('assets/images/next.png') 
              ),
            ),
          ],
        ),
      ),
    );
  }
}
