import 'package:fath_school/data/datasources/auth_local_datasource.dart';
import 'package:flutter/material.dart';
import 'package:fath_school/core/core.dart';
import 'package:fath_school/presentation/home/pages/notification_detail_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fath_school/presentation/home/bloc/get_mobile_notification/get_mobile_notification_bloc.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {

  //init state
  @override
  void initState() {
    // get mobile notification
    context.read<GetMobileNotificationBloc>().add(const GetMobileNotificationEvent.getMobileNotification());
    super.initState();
  }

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
            title: const Text("Notifikasi"),
            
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
                          context.push(const NotificationDetailPage());
                        },
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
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
                                padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Masuk Kelas XI PPLG 3",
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
                  BlocBuilder<GetMobileNotificationBloc, GetMobileNotificationState>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        orElse: (){
                          return const SizedBox.shrink();
                        },
                        loading: () {
                          return const Center(child: CircularProgressIndicator());
                        },
                        error: (message) {
                          return Center(child: Text(message));
                        },
                        loaded: (data) {
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: data.length,
                            itemBuilder: (context, index) {
                              return Padding(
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
                                      context.push(const NotificationDetailPage());
                                    },
                                    child: Column(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Padding(
                                            padding: EdgeInsetsDirectional.symmetric(vertical: 0.0, horizontal: 15.0),
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                data[index].time ?? "",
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
                                                data[index].message ?? "",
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
                                  ));
                            },
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
        ),
      ],
    );
  }
}