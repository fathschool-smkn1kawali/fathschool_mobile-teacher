import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/core/core.dart';
import 'package:flutter_absensi_app/presentation/home/pages/journal_page.dart';

class JournalDetailPage extends StatefulWidget {
  const JournalDetailPage({super.key});

  @override
  State<JournalDetailPage> createState() => _JournalDetailPageState();
}

class _JournalDetailPageState extends State<JournalDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/bg_color.png"),
              fit: BoxFit.fill,
              )
          ),
        ),
        Scaffold(
          appBar: AppBar(
            // backgroundColor: Colors.transparent,
            title: const Text("Detail Jurnal"),
            backgroundColor: Colors.transparent
          ),
          backgroundColor: Colors.transparent,
          body: Container(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:10.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6.0),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.25),
                              spreadRadius: 2,
                              blurRadius: 4,
                              offset: Offset(0, 4)
                            )
                          ]
                        ),
                        width: double.infinity,
                        // height: 625.0,
                        child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.symmetric(vertical: 20.0, horizontal: 15.0),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "XI PPLG 3",
                                      style: TextStyle(
                                        fontFamily: 'roboto',
                                        fontSize: 25.0,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.black
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Kamis, 4 Juli 2024",
                                      style: TextStyle(
                                        fontFamily: 'roboto',
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.normal,
                                        color: Color(0xff6A7D94)
                                      ),
                                    ),
                                  ),
                                ),
                                const SpaceHeight(15),
                                 Padding(
                                  padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "10:00 WIB",
                                      style: TextStyle(
                                        fontFamily: 'roboto',
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.normal,
                                        color: Color(0xff6A7D94)
                                      ),
                                    ),
                                  ),
                                ),
                                const SpaceHeight(15),
                                Padding(
                                  padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Pada hari ini, Murid XI PPLG 3 mendapatkan tugas dari saya berupa dasar dasar javascript.",
                                      style: TextStyle(
                                        fontFamily: 'roboto',
                                        fontSize: 18.0,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.black
                                      ),
                                    ),
                                  ),
                                ),
                              const SpaceHeight(50),
                              Image(
                                    image: AssetImage('assets/images/hana.png'),
                                    width: 128.0,
                                    fit: BoxFit.cover,
                                  ),
                            const SpaceHeight(130),
                                Padding(
                                  padding: EdgeInsetsDirectional.symmetric(vertical: 20.0, horizontal: 15.0),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Security Code: 534724",
                                      style: TextStyle(
                                        fontFamily: 'roboto',
                                        fontSize: 25.0,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ),
                        ),
                  ],
                ),
              ),
          ),
        ),
      ],
    );
  }
}