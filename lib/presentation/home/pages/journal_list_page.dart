import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/core/core.dart';
import 'package:flutter_absensi_app/presentation/home/pages/journal_detail_page.dart';
import 'package:flutter_absensi_app/presentation/home/pages/journal_page.dart';

class JournalListPage extends StatefulWidget {
  const JournalListPage({super.key});

  @override
  State<JournalListPage> createState() => _JournalListPageState();
}

class _JournalListPageState extends State<JournalListPage> {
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
            backgroundColor: Colors.transparent,
            title: const Text("List Jurnal"),
            
          ),
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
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
                      height: 100.0,
                      child: InkWell(
                        onTap: () {
                          context.push(const JournalDetailPage());
                        },
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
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
                            ],
                          ),
                      ),
                      )
                    ),
                ],
              ),
            ),
        ),
      ],
    );
  }
}