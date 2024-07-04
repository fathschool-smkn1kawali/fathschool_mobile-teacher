import 'package:flutter/material.dart';

class ActivityLogsPage extends StatefulWidget {
  const ActivityLogsPage({super.key});

  @override
  State<ActivityLogsPage> createState() => _ActivityLogsPageState();
}

class _ActivityLogsPageState extends State<ActivityLogsPage> {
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
            title: const Text('Aktifitas'),
            backgroundColor: Colors.transparent,
          ),
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:0.0),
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "10:00 WIB",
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
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Mengisi Jurnal",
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
                        )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:0.0),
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "10:00 WIB",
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
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Mengisi Jurnal",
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
                        )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:0.0),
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "10:00 WIB",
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
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Mengisi Jurnal",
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
                        )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:0.0),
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "10:00 WIB",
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
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Mengisi Jurnal",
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
                        )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:0.0),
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "10:00 WIB",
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
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Mengisi Jurnal",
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
                        )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:0.0),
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "10:00 WIB",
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
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Mengisi Jurnal",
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
                        )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:0.0),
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "10:00 WIB",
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
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Mengisi Jurnal",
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
                        )
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical:7.0, horizontal:0.0),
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "10:00 WIB",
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
                              padding: EdgeInsetsDirectional.symmetric(vertical: 10.0, horizontal: 15.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Mengisi Jurnal",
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
                        )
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