import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/onboarding_1_page.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/onboarding_3_page.dart';


import '../../../core/core.dart';

class OnBoarding2Page extends StatefulWidget {
  const OnBoarding2Page({super.key});

  @override
  State<OnBoarding2Page> createState() => _OnBoarding2PageState();
}

class _OnBoarding2PageState extends State<OnBoarding2Page> {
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
                image: AssetImage('assets/images/2on.png') 
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0,vertical: 10.0),
              child: Text(
                '''
Kenalkan Aplikasi FathSchool
__________________
                ''',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'roboto',
                  fontWeight: FontWeight.bold,
                  fontSize: 40.0
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0,vertical: 0.0),
              child: Text(
                '''
FathSchool adalah sistem informasi sekolah terintegrasi yang menawarkan solusi lengkap untuk manajemen administrasi dan kegiatan akademik.
                ''',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'roboto',
                  fontWeight: FontWeight.normal,
                  fontSize: 20.0
                ),
              ),
            ),
            const SpaceHeight(20.0),
            Padding(
              padding: const EdgeInsets.all(40.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.push(const OnBoarding1Page());
                    },
                    child: Image(
                      image:AssetImage('assets/images/back.png') 
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                        context.push(const OnBoarding3Page());
                    },
                    child: Image(
                      image:AssetImage('assets/images/next.png') 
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
