import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/core/assets/assets.gen.dart';
import 'package:flutter_absensi_app/core/components/components.dart';
import 'package:url_launcher/url_launcher.dart';

class AppInfoPage extends StatefulWidget {
  const AppInfoPage({super.key});

  @override
  State<AppInfoPage> createState() => _AppInfoPageState();
}

class _AppInfoPageState extends State<AppInfoPage> {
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
            title: const Text("Info Aplikasi"),
            backgroundColor: Colors.transparent
          ),
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(60.0,10.0,60.0,20.0),
                  child: Image(
                    image: AssetImage('assets/images/Frame.png'),
                    ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(60.0,10.0,60.0,20.0),
                  child: Text(
                    '''
Deskripsi Aplikasi FathSchool

FathSchool adalah sistem informasi terintegrasi untuk manajemen sekolah yang efisien dan efektif.

Fitur Utama

1. Manajemen Siswa: Pendaftaran online, database siswa, dan pencatatan kehadiran dengan notifikasi otomatis.
2. Manajemen Guru dan Staf: Penyimpanan data, jadwal mengajar real-time, dan evaluasi kinerja.
3. Manajemen Akademik: Pengelolaan kurikulum, penilaian online, dan platform e-learning.
4. Manajemen Keuangan: Sistem pembayaran terintegrasi, pembukuan otomatis, dan manajemen dana bantuan.
5. Komunikasi dan Informasi: Portal orang tua, notifikasi, dan forum diskusi.
6. Fasilitas Pendukung: Perpustakaan digital, manajemen asrama, dan pengelolaan ekstrakurikuler.

Keunggulan FathSchool - Terintegrasi dan mudah diakses - Keamanan data yang ketat - Antarmuka user-friendly - Dukungan teknis responsif

Kesimpulan

FathSchool adalah solusi manajemen sekolah yang meningkatkan efisiensi operasional, komunikasi, dan pengalaman belajar siswa.
                  ''',
                    style: TextStyle(
                    fontFamily: 'roboto',
                    fontSize: 12.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.black
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30.0),
                        border: Border.all()
                      ),
                      child: IconButton(
                        onPressed: () async {
                          await launchUrl(Uri.parse('https://wa.me/6285161721727'));
                        }, 
                        icon: Assets.icons.menu.call.svg()
                        ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30.0),
                        border: Border.all()
                      ),
                      child: IconButton(
                        onPressed: () async {
                          await launchUrl(Uri.parse('https://fathforce.com/'));
                        }, 
                        icon: Assets.icons.menu.web.svg()
                        ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30.0),
                        border: Border.all()
                      ),
                      child: IconButton(
                        onPressed: () async {
                          await launchUrl(Uri.parse('mailto:hi@fathforce.com'));
                        }, 
                        icon: Assets.icons.email.svg(
                          color: Colors.black,
                          width: 32.0,
                          height: 32.0
                        )
                        ),
                    ),
                  ],
                ),
                SpaceHeight(10.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image(
                      image: AssetImage('assets/images/logo-round-plan-blue.png'),
                      width: 120.0,
                      height: 120.0,
                      ),
                      Image(
                      image: AssetImage('assets/images/Logo-SMKN-1-Kawali.png'),
                      width: 95.0,
                      height: 95.0,
                      ),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}