import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/onboarding_2_page.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/onboarding_4_page.dart';


import '../../../core/core.dart';

class OnBoarding3Page extends StatefulWidget {
  const OnBoarding3Page({super.key});

  @override
  State<OnBoarding3Page> createState() => _OnBoarding3PageState();
}

class _OnBoarding3PageState extends State<OnBoarding3Page> {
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
                image: AssetImage('assets/images/3on.png') 
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0,vertical: 10.0),
              child: Text(
                '''
Build With ❤︎
Dikembangkan oleh PT. Fath Synergy Group & SMKN 1 Kawali
                ''',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'roboto',
                  fontWeight: FontWeight.bold,
                  fontSize: 30.0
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
                      context.push(const OnBoarding2Page());
                    },
                    child: Image(
                      image:AssetImage('assets/images/back.png') 
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                        context.push(const OnBoarding4Page());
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
