import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/core/core.dart';

class StudentInfoPage extends StatefulWidget {
  const StudentInfoPage({super.key});

  @override
  State<StudentInfoPage> createState() => _StudentInfoPageState();
}

class _StudentInfoPageState extends State<StudentInfoPage> {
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
            title: const Text("Info Siswa"),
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
                                  padding: const EdgeInsets.all(20.0),
                                  child: Image(
                                    image: AssetImage('assets/images/hana.png'),
                                    width: 128.0,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.symmetric(vertical: 20.0, horizontal: 25.0),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      '''
Nama: Hana
Nomor Absen: 1
NIS : 2122889923021
Alamat: CIbiru Beueut
Telepon: 087768721334
Nama Ortu/Wali: Ibu Hana
Telp. Ortu/Wali: 0877623213342
                                        ''',
                                      style: TextStyle(
                                        fontFamily: 'roboto',
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.w900,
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