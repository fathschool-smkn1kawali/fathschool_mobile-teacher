import 'dart:async';

import 'package:fath_school/core/constants/variables.dart';
import 'package:fath_school/presentation/home/bloc/is_qredin/is_qredin_bloc.dart';
import 'package:fath_school/presentation/home/pages/info_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:fath_school/core/helper/radius_calculate.dart';
import 'package:fath_school/data/datasources/auth_local_datasource.dart';
import 'package:fath_school/presentation/home/bloc/get_school/get_school_bloc.dart';
import 'package:fath_school/presentation/home/bloc/is_checkedin/is_checkedin_bloc.dart';
import 'package:fath_school/presentation/home/pages/attendance_checkin_page.dart';
import 'package:fath_school/presentation/home/pages/attendance_checkout_page.dart';
import 'package:fath_school/presentation/home/pages/class_info_page.dart';
import 'package:fath_school/presentation/home/pages/history_page.dart';
import 'package:fath_school/presentation/home/pages/journal_list_page.dart';
import 'package:fath_school/presentation/home/pages/journal_page.dart';
import 'package:fath_school/presentation/home/pages/permission_list_page.dart';
import 'package:fath_school/presentation/home/pages/permission_page.dart';
import 'package:fath_school/presentation/home/pages/qr_in_page.dart';
import 'package:fath_school/presentation/home/pages/qr_out_page.dart';
import 'package:fath_school/presentation/home/pages/register_face_attendance_page.dart';
import 'package:fath_school/presentation/home/pages/setting_page.dart';
import 'package:fath_school/presentation/home/pages/student_history_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:location/location.dart';
import 'package:intl/intl.dart';

import '../../../core/core.dart';
import '../widgets/menu_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? faceEmbedding;
  late StreamSubscription<Position> _positionStreamSubscription;
  double? _latitude;
  double? _longitude;
  String _currentTime = '';
  String? _userName = '';
  String? _profilePhotoPath = '';

  @override
  void initState() {
    super.initState();
    _initializeFaceEmbedding();
    context.read<IsCheckedinBloc>().add(const IsCheckedinEvent.isCheckedIn());
    context.read<GetSchoolBloc>().add(const GetSchoolEvent.getSchool());
    context.read<IsQredinBloc>().add(const IsQredinEvent.isQredin());
    _requestPermission();
  }

  Future<void> _initializeFaceEmbedding() async {
    try {
      final authData = await AuthLocalDatasource().getAuthData();
      setState(() {
        faceEmbedding = authData?.user?.faceEmbedding;
      });
    } catch (e) {
      // Tangani error di sini jika ada masalah dalam mendapatkan authData
      print('Error fetching auth data: $e');
      setState(() {
        faceEmbedding = null; // Atur faceEmbedding ke null jika ada kesalahan
      });
    }
  }

  Future<void> _requestPermission() async {
    final Location location = Location();

    bool _serviceEnabled;
    PermissionStatus _permissionGranted;

    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) {
        print('Location service is disabled.');
        return;
      }
    }

    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        print('Location permission denied.');
        return;
      }
    }

    _startListeningToPositionStream();
    _fetchUserName();
    _updateTime();
  }

  Future<void> _startListeningToPositionStream() async {
    _positionStreamSubscription = Geolocator.getPositionStream().listen(
      (Position position) {
        setState(() {
          _latitude = position.latitude;
          _longitude = position.longitude;
        });
      },
    );
  }

  void _updateTime() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now().toFormattedTime();
      });
    });
  }

  Future<void> _fetchUserName() async {
    final authData = await AuthLocalDatasource().getAuthData();
    setState(() {
      _userName = authData?.user?.name ?? 'Hello, Chopper Sensei';
      _profilePhotoPath =
          authData?.user?.profilePhotoPath ?? 'smkn-kawali-1.png';
    });
  }

  Future<void> _refreshData() async {
    _initializeFaceEmbedding();
    context.read<IsCheckedinBloc>().add(const IsCheckedinEvent.isCheckedIn());
    context.read<GetSchoolBloc>().add(const GetSchoolEvent.getSchool());
    context.read<IsQredinBloc>().add(const IsQredinEvent.isQredin());
    await _startListeningToPositionStream();
    await _fetchUserName();
    await _requestPermission();
  }

  @override
  void dispose() {
    _positionStreamSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
                image: DecorationImage(
              image: AssetImage("assets/images/bg_color.png"),
              fit: BoxFit.cover,
            )),
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: Assets.images.bgSecond.provider(),
                  alignment: Alignment.topCenter,
                ),
              ),
              child: ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(50.0),
                        child: Image.network(
                          '${Variables.baseUrl}/storage/images/${_profilePhotoPath ?? 'smkn-kawali-1.png'}',
                          width: 48.0,
                          height: 48.0,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // Jika terjadi error saat memuat gambar dari jaringan, tampilkan gambar dari asset lokal
                            return Image.asset(
                              'assets/images/Logo-SMKN-1-Kawali.png',
                              width: 48.0,
                              height: 48.0,
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                      const SpaceWidth(12.0),
                      Expanded(
                        child: Text(
                          'Hello, ${_userName ?? 'Hello, Chopper Sensei'}',
                          style: const TextStyle(
                            fontSize: 18.0,
                            color: AppColors.white,
                          ),
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                  const SpaceHeight(24.0),
                  Container(
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _currentTime,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 32.0,
                            color: AppColors.primary,
                          ),
                        ),
                        Text(
                          DateFormat("EEEE, d MMMM yyyy", "id_ID")
                              .format(DateTime.now()),
                          style: const TextStyle(
                            color: AppColors.grey,
                            fontSize: 12.0,
                          ),
                        ),
                        const SpaceHeight(18.0),
                        const Divider(),
                        const SpaceHeight(30.0),
                        Text(
                          DateFormat("EEEE, d MMMM yyyy", "id_ID")
                              .format(DateTime.now()),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.grey,
                          ),
                        ),
                        const SpaceHeight(6.0),
                        BlocBuilder<GetSchoolBloc, GetSchoolState>(
                          builder: (context, state) {
                            final latitudePoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.latitude!),
                            );
                            final longitudePoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.longtitude!),
                            );

                            final radiusPoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.radius!),
                            );

                            final distanceKm =
                                RadiusCalculate.calculateDistance(
                              _latitude ?? 0.0,
                              _longitude ?? 0.0,
                              latitudePoint,
                              longitudePoint,
                            );

                            final formattedDistance =
                                distanceKm.toStringAsFixed(2);

                            if (distanceKm <= radiusPoint) {
                              return const Text(
                                'Kamu berada di jangkauan absensi',
                                style: TextStyle(
                                  color: AppColors.green,
                                  fontSize: 12.0,
                                ),
                              );
                            } else {
                              return Text(
                                'Kamu berada di luar jangkauan absensi sejauh $formattedDistance KM',
                                style: const TextStyle(
                                  color: AppColors.grey,
                                  fontSize: 12.0,
                                ),
                              );
                            }
                          },
                        ),
                        const SpaceHeight(6.0),
                        BlocBuilder<GetSchoolBloc, GetSchoolState>(
                          builder: (context, state) {
                            String? timeInString = state.maybeWhen(
                              orElse: () => "00:00",
                              success: (data) => data.timeIn,
                            );
                            String? timeOutString = state.maybeWhen(
                              orElse: () => "00:00",
                              success: (data) => data.timeOut,
                            );

                            return Text(
                              '${timeInString ?? 'N/A'} - ${timeOutString ?? 'N/A'}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 20.0,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SpaceHeight(80.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: GridView(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 16.0,
                        mainAxisSpacing: 16.0,
                      ),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        BlocBuilder<GetSchoolBloc, GetSchoolState>(
                          builder: (context, state) {
                            final latitudePoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.latitude!),
                            );
                            final longitudePoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.longtitude!),
                            );

                            final radiusPoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.radius!),
                            );
                            return BlocConsumer<IsCheckedinBloc,
                                IsCheckedinState>(
                              listener: (context, state) {
                                //
                              },
                              builder: (context, state) {
                                final isCheckin = state.maybeWhen(
                                  orElse: () => false,
                                  success: (data) => data.isCheckedin,
                                );

                                return MenuButton(
                                  label: 'Datang',
                                  iconPath: Assets.icons.menu.datang.path,
                                  onPressed: () async {
                                    // Deteksi lokasi palsu

                                    // masuk page checkin

                                    final distanceKm =
                                        RadiusCalculate.calculateDistance(
                                            _latitude ?? 0.0,
                                            _longitude ?? 0.0,
                                            latitudePoint,
                                            longitudePoint);

                                    final position =
                                        await Geolocator.getCurrentPosition();

                                    if (position.isMocked) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Anda menggunakan lokasi palsu'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    if (distanceKm > radiusPoint) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Anda diluar jangkauan absen'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    if (isCheckin) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text('Anda sudah checkin'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                    } else {
                                      context
                                          .push(const AttendanceCheckinPage());
                                    }
                                  },
                                );
                              },
                            );
                          },
                        ),
                        BlocBuilder<GetSchoolBloc, GetSchoolState>(
                          builder: (context, state) {
                            final latitudePoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.latitude!),
                            );
                            final longitudePoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.longtitude!),
                            );

                            final radiusPoint = state.maybeWhen(
                              orElse: () => 0.0,
                              success: (data) => double.parse(data.radius!),
                            );
                            return BlocBuilder<IsCheckedinBloc,
                                IsCheckedinState>(
                              builder: (context, state) {
                                final isCheckout = state.maybeWhen(
                                  orElse: () => false,
                                  success: (data) => data.isCheckedout,
                                );
                                final isCheckIn = state.maybeWhen(
                                  orElse: () => false,
                                  success: (data) => data.isCheckedin,
                                );
                                return MenuButton(
                                  label: 'Pulang',
                                  iconPath: Assets.icons.menu.pulang.path,
                                  onPressed: () async {
                                    final distanceKm =
                                        RadiusCalculate.calculateDistance(
                                            _latitude ?? 0.0,
                                            _longitude ?? 0.0,
                                            latitudePoint,
                                            longitudePoint);
                                    final position =
                                        await Geolocator.getCurrentPosition();

                                    if (position.isMocked) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Anda menggunakan lokasi palsu'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    print('jarak radius:  $distanceKm');

                                    if (distanceKm > radiusPoint) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Anda diluar jangkauan absen'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                      return;
                                    }
                                    if (!isCheckIn) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text('Anda belum checkin'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                    } else if (isCheckout) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text('Anda sudah checkout'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                    } else {
                                      context
                                          .push(const AttendanceCheckoutPage());
                                    }
                                  },
                                );
                              },
                            );
                          },
                        ),
                        MenuButton(
                          label: 'Riwayat Guru',
                          iconPath: Assets.icons.menu.riwayat.path,
                          onPressed: () {
                            context.push(const HistoryPage());
                          },
                        ),
                        BlocConsumer<IsQredinBloc, IsQredinState>(
                          listener: (context, state) {},
                          builder: (context, state) {
                            final isCheckin = state.maybeWhen(
                              orElse: () => false,
                              success: (data) => data.isCheckedin,
                            );

                            return MenuButton(
                              label: 'Masuk',
                              iconPath: Assets.icons.menu.masuk.path,
                              onPressed: () {
                                if (isCheckin) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Anda sudah melakukan QR In'),
                                      backgroundColor: AppColors.red,
                                    ),
                                  );
                                } else {
                                  context.push(QRInPage());
                                }
                              },
                            );
                          },
                        ),
                        BlocConsumer<IsQredinBloc, IsQredinState>(
                          listener: (context, state) {},
                          builder: (context, state) {
                            final isCheckin = state.maybeWhen(
                              orElse: () => false,
                              success: (data) => data.isCheckedin,
                            );
                            final isCheckout = state.maybeWhen(
                              orElse: () => false,
                              success: (data) => data.isCheckedout,
                            );

                            return MenuButton(
                              label: 'Keluar',
                              iconPath: Assets.icons.menu.keluar.path,
                              onPressed: () {
                                if (!isCheckin) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Anda belum melakukan QR In'),
                                      backgroundColor: AppColors.red,
                                    ),
                                  );
                                } else if (isCheckout) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Anda sudah melakukan QR Out'),
                                      backgroundColor: AppColors.red,
                                    ),
                                  );
                                } else {
                                  context.push(QROutPage());
                                }
                              },
                            );
                          },
                        ),
                        MenuButton(
                          label: 'Riwayat Siswa',
                          iconPath: Assets.icons.menu.riwayat.path,
                          onPressed: () {
                            context.push(const StudentHistoryPage());
                          },
                        ),
                        MenuButton(
                          label: 'Izin',
                          iconPath: Assets.icons.menu.izin.path,
                          onPressed: () {
                            context.push(const PermissionPage());
                          },
                        ),
                        MenuButton(
                          label: 'List Izin',
                          iconPath: Assets.icons.menu.catatan.path,
                          onPressed: () {
                            context.push(const PermissionListPage());
                          },
                        ),
                        MenuButton(
                          label: 'Jurnal',
                          iconPath: Assets.icons.menu.jurnal.path,
                          onPressed: () {
                            context.push(const JournalPage());
                          },
                        ),
                        MenuButton(
                          label: 'List Jurnal',
                          iconPath: Assets.icons.menu.catatan.path,
                          onPressed: () {
                            context.push(const JournalListPage());
                          },
                        ),
                        MenuButton(
                          label: 'Info Siswa',
                          iconPath: Assets.icons.menu.info.path,
                          onPressed: () {
                            context.push(const ClassInfoPage());
                          },
                        ),
                        MenuButton(
                          label: 'Info',
                          iconPath: Assets.icons.menu.information.path,
                          onPressed: () {
                            context.push(const InfoPage());
                          },
                        ),
                      ],
                    ),
                  ),
                  const SpaceHeight(24.0),
                  faceEmbedding != null
                      ? BlocBuilder<IsCheckedinBloc, IsCheckedinState>(
                          builder: (context, state) {
                            final isCheckout = state.maybeWhen(
                              orElse: () => false,
                              success: (data) => data.isCheckedout,
                            );
                            final isCheckIn = state.maybeWhen(
                              orElse: () => false,
                              success: (data) => data.isCheckedin,
                            );
                            return BlocBuilder<GetSchoolBloc, GetSchoolState>(
                              builder: (context, state) {
                                final latitudePoint = state.maybeWhen(
                                  orElse: () => 0.0,
                                  success: (data) =>
                                      double.parse(data.latitude!),
                                );
                                final longitudePoint = state.maybeWhen(
                                  orElse: () => 0.0,
                                  success: (data) =>
                                      double.parse(data.longtitude!),
                                );

                                final radiusPoint = state.maybeWhen(
                                  orElse: () => 0.0,
                                  success: (data) => double.parse(data.radius!),
                                );
                                return Button.filled(
                                  onPressed: () async {
                                    final distanceKm =
                                        RadiusCalculate.calculateDistance(
                                            _latitude ?? 0.0,
                                            _longitude ?? 0.0,
                                            latitudePoint,
                                            longitudePoint);

                                    final position =
                                        await Geolocator.getCurrentPosition();

                                    if (position.isMocked) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Anda menggunakan lokasi palsu'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    print('jarak radius:  $distanceKm');

                                    if (distanceKm > radiusPoint) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Anda diluar jangkauan absen'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    if (!isCheckIn) {
                                      context
                                          .push(const AttendanceCheckinPage());
                                    } else if (!isCheckout) {
                                      context
                                          .push(const AttendanceCheckoutPage());
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text('Anda sudah checkout'),
                                          backgroundColor: AppColors.red,
                                        ),
                                      );
                                    }

                                    // context.push(const SettingPage());
                                  },
                                  label: 'Attendance Using Face ID',
                                  icon: Assets.icons.attendance.svg(),
                                  color: AppColors.primary,
                                );
                              },
                            );
                          },
                        )
                      : Button.filled(
                          onPressed: () {
                            showBottomSheet(
                              backgroundColor: AppColors.white,
                              context: context,
                              builder: (context) => Container(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const SizedBox(
                                      width: 60.0,
                                      height: 8.0,
                                      child:
                                          Divider(color: AppColors.lightSheet),
                                    ),
                                    const CloseButton(),
                                    const Center(
                                      child: Text(
                                        'Oops !',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 24.0,
                                        ),
                                      ),
                                    ),
                                    const SpaceHeight(4.0),
                                    const Center(
                                      child: Text(
                                        'Aplikasi ingin mengakses Kamera',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15.0,
                                        ),
                                      ),
                                    ),
                                    const SpaceHeight(36.0),
                                    Button.filled(
                                      onPressed: () => context.pop(),
                                      label: 'Tolak',
                                      color: AppColors.secondary,
                                    ),
                                    const SpaceHeight(16.0),
                                    Button.filled(
                                      onPressed: () {
                                        context.pop();
                                        context.push(
                                            const RegisterFaceAttendencePage());
                                      },
                                      label: 'Izinkan',
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          label: 'Attendance Using Face ID',
                          icon: Assets.icons.attendance.svg(),
                          color: AppColors.red,
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


            // BlocBuilder<GetSchoolBloc, GetSchoolState>(
                        //   builder: (context, state) {
                        //     final latitudePoint = state.maybeWhen(
                        //       orElse: () => 0.0,
                        //       success: (data) => double.parse(data.latitude!),
                        //     );
                        //     final longitudePoint = state.maybeWhen(
                        //       orElse: () => 0.0,
                        //       success: (data) => double.parse(data.longtitude!),
                        //     );

                        //     final radiusPoint = state.maybeWhen(
                        //       orElse: () => 0.0,
                        //       success: (data) => double.parse(data.radius!),
                        //     );
                        //     return BlocConsumer<IsCheckedinBloc, IsCheckedinState>(
                        //       listener: (context, state) {
                        //         //
                        //       },
                        //       builder: (context, state) {
                        //         final isCheckin = state.maybeWhen(
                        //           orElse: () => false,
                        //           success: (data) => data.isCheckedin,
                        //         );

                        //         return MenuButton(
                        //           label: 'Masuk',
                        //           iconPath: Assets.icons.menu.masuk.path,
                        //           onPressed: () async {
                        //             // Deteksi lokasi palsu

                        //             // masuk page checkin

                        //             final distanceKm =
                        //                 RadiusCalculate.calculateDistance(
                        //                     _latitude ?? 0.0,
                        //                     _longitude ?? 0.0,
                        //                     latitudePoint,
                        //                     longitudePoint);

                        //             final position =
                        //                 await Geolocator.getCurrentPosition();

                        //             if (position.isMocked) {
                        //               ScaffoldMessenger.of(context).showSnackBar(
                        //                 const SnackBar(
                        //                   content:
                        //                       Text('Anda menggunakan lokasi palsu'),
                        //                   backgroundColor: AppColors.red,
                        //                 ),
                        //               );
                        //               return;
                        //             }

                        //             if (distanceKm > radiusPoint) {
                        //               ScaffoldMessenger.of(context).showSnackBar(
                        //                 const SnackBar(
                        //                   content:
                        //                       Text('Anda diluar jangkauan absen'),
                        //                   backgroundColor: AppColors.red,
                        //                 ),
                        //               );
                        //               return;
                        //             }

                        //             // if (isCheckin) {
                        //             //   ScaffoldMessenger.of(context).showSnackBar(
                        //             //     const SnackBar(
                        //             //       content: Text('Anda sudah checkin'),
                        //             //       backgroundColor: AppColors.red,
                        //             //     ),
                        //             //   );
                        //             // } else {
                        //               context.push(QRInPage());
                        //             // }
                        //           },
                        //         );
                        //       },
                        //     );
                        //   },
                        // ),
                        // BlocBuilder<GetSchoolBloc, GetSchoolState>(
                        //   builder: (context, state) {
                        //     final latitudePoint = state.maybeWhen(
                        //       orElse: () => 0.0,
                        //       success: (data) => double.parse(data.latitude!),
                        //     );
                        //     final longitudePoint = state.maybeWhen(
                        //       orElse: () => 0.0,
                        //       success: (data) => double.parse(data.longtitude!),
                        //     );

                        //     final radiusPoint = state.maybeWhen(
                        //       orElse: () => 0.0,
                        //       success: (data) => double.parse(data.radius!),
                        //     );
                        //     return BlocConsumer<IsCheckedinBloc, IsCheckedinState>(
                        //       listener: (context, state) {
                        //         //
                        //       },
                        //       builder: (context, state) {
                        //         final isCheckin = state.maybeWhen(
                        //           orElse: () => false,
                        //           success: (data) => data.isCheckedin,
                        //         );

                        //         return MenuButton(
                        //           label: 'Keluar',
                        //           iconPath: Assets.icons.menu.keluar.path,
                        //           onPressed: () async {
                        //             // Deteksi lokasi palsu

                        //             // masuk page checkin

                        //             final distanceKm =
                        //                 RadiusCalculate.calculateDistance(
                        //                     _latitude ?? 0.0,
                        //                     _longitude ?? 0.0,
                        //                     latitudePoint,
                        //                     longitudePoint);

                        //             final position =
                        //                 await Geolocator.getCurrentPosition();

                        //             if (position.isMocked) {
                        //               ScaffoldMessenger.of(context).showSnackBar(
                        //                 const SnackBar(
                        //                   content:
                        //                       Text('Anda menggunakan lokasi palsu'),
                        //                   backgroundColor: AppColors.red,
                        //                 ),
                        //               );
                        //               return;
                        //             }

                        //             if (distanceKm > radiusPoint) {
                        //               ScaffoldMessenger.of(context).showSnackBar(
                        //                 const SnackBar(
                        //                   content:
                        //                       Text('Anda diluar jangkauan absen'),
                        //                   backgroundColor: AppColors.red,
                        //                 ),
                        //               );
                        //               return;
                        //             }

                        //             // if (isCheckin) {
                        //             //   ScaffoldMessenger.of(context).showSnackBar(
                        //             //     const SnackBar(
                        //             //       content: Text('Anda sudah checkin'),
                        //             //       backgroundColor: AppColors.red,
                        //             //     ),
                        //             //   );
                        //             // } else {
                        //               context.push(QROutPage());
                        //             // }
                        //           },
                        //         );
                        //       },
                        //     );
                        //   },
                        // ),
