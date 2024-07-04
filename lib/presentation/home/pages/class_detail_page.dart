import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/core/core.dart';
import 'package:flutter_absensi_app/presentation/home/pages/journal_detail_page.dart';
import 'package:flutter_absensi_app/presentation/home/pages/journal_page.dart';
import 'package:flutter_absensi_app/presentation/home/pages/student_info_page.dart';

class ClassDetailPage extends StatefulWidget {
  const ClassDetailPage({super.key});

  @override
  State<ClassDetailPage> createState() => _ClassDetailPageState();
}

class _ClassDetailPageState extends State<ClassDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/bg_color.png"),
              fit: BoxFit.fill,
            ),
          ),
        ),
        Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: const Text("Info Siswa"),
          ),
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7.0, horizontal: 10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.25),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    width: double.infinity,
                    height: 200.0,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "XI PPLG 3",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 56.0,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "Total 36 Siswa",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 16.0,
                                fontWeight: FontWeight.normal,
                                color: Color(0xff6A7D94),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7.0, horizontal: 10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.25),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    width: double.infinity,
                    height: 100.0,
                    child: InkWell(
                      onTap: () {
                        context.push(const StudentInfoPage());
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "HANA",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 25.0,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "Nomor Absen 1",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 16.0,
                                fontWeight: FontWeight.normal,
                                color: Color(0xff6A7D94),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7.0, horizontal: 10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.25),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    width: double.infinity,
                    height: 100.0,
                    child: InkWell(
                      onTap: () {
                        context.push(const StudentInfoPage());
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "HANI",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 25.0,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "Nomor Absen 2",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 16.0,
                                fontWeight: FontWeight.normal,
                                color: Color(0xff6A7D94),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7.0, horizontal: 10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.25),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    width: double.infinity,
                    height: 100.0,
                    child: InkWell(
                      onTap: () {
                        context.push(const StudentInfoPage());
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "HANU",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 25.0,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "Nomor Absen 3",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 16.0,
                                fontWeight: FontWeight.normal,
                                color: Color(0xff6A7D94),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7.0, horizontal: 10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.25),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    width: double.infinity,
                    height: 100.0,
                    child: InkWell(
                      onTap: () {
                        context.push(const StudentInfoPage());
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "HANE",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 25.0,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                            child: Text(
                              "Nomor Absen 4",
                              style: TextStyle(
                                fontFamily: 'roboto',
                                fontSize: 16.0,
                                fontWeight: FontWeight.normal,
                                color: Color(0xff6A7D94),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
