import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fath_school/core/core.dart';
import 'package:fath_school/data/datasources/auth_local_datasource.dart';
import 'package:fath_school/presentation/auth/bloc/logout/logout_bloc.dart';
import 'package:fath_school/presentation/auth/pages/login_page.dart';
import 'package:fath_school/presentation/home/pages/app_info_page.dart';
import 'package:fath_school/presentation/home/pages/change_password_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  File? _avatarFile;
  bool _showButtons = false;

  Future<void> _changeAvatar() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      // Add validation logic here
      bool isValid = true; // Replace with actual validation
      if (isValid) {
        setState(() {
          _avatarFile = File(pickedFile.path);
          _showButtons = true; // Show buttons after selecting an image
        });
      } else {
        // Show validation error message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid image selected.'),
            backgroundColor: AppColors.red,
          ),
        );
      }
    }
  }

  void _showChangeAvatarDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Ganti Foto Profile'),
          content: Text('Apakah Anda yakin ingin mengubah gambar profil Anda?'),
          actions: <Widget>[
            TextButton(
              child: Text('Batal'),
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
            ),
            TextButton(
              child: Text('Iya'),
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                _changeAvatar(); // Call function to pick image
              },
            ),
          ],
        );
      },
    );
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
            ),
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            height: 650.0,
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Assets.images.bgSecond.provider(),
                alignment: Alignment.topCenter,
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: BlocConsumer<LogoutBloc, LogoutState>(
                listener: (context, state) {
                  state.maybeMap(
                    orElse: () {},
                    success: (_) {
                      context.pushReplacement(const LoginPage());
                    },
                    error: (value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(value.error),
                          backgroundColor: AppColors.red,
                        ),
                      );
                    },
                  );
                },
                builder: (context, state) {
                  return state.maybeWhen(
                    orElse: () {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 100.0),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (_avatarFile == null) {
                                  _showChangeAvatarDialog(); // Show confirmation dialog
                                } else {
                                  setState(() {
                                    _showButtons = true; // Show buttons on double-tap
                                  });
                                }
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(50.0),
                                    child: _avatarFile != null
                                        ? Image.file(
                                            _avatarFile!,
                                            width: 96.0,
                                            height: 96.0,
                                            fit: BoxFit.cover,
                                          )
                                        : Image.network(
                                            'https://i.pinimg.com/originals/1b/14/53/1b14536a5f7e70664550df4ccaa5b231.jpg',
                                            width: 96.0,
                                            height: 96.0,
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                  Visibility(
                                    visible: _showButtons,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {
                                            setState(() {
                                              _avatarFile = null; // Clear selected image
                                              _showButtons = false; // Hide buttons
                                            });
                                          },
                                          child: const Text('Cancel'),
                                        ),
                                        const SizedBox(width: 10.0),
                                        ElevatedButton(
                                          onPressed: () {
                                            // Add your confirmation logic here
                                          },
                                          child: const Text('Confirm'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (_avatarFile != null && !_showButtons) const SizedBox(height: 20.0),
                            FutureBuilder(
                              future: AuthLocalDatasource().getAuthData(),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Text('Loading...');
                                } else {
                                  final user = snapshot.data?.user;
                                  return Column(
                                    children: [
                                      Text(
                                        user?.name ?? 'Chopper Sensei',
                                        style: const TextStyle(
                                          fontSize: 25.0,
                                          color: AppColors.white,
                                          fontWeight: FontWeight.w900,
                                        ),
                                        maxLines: 2,
                                      ),
                                      Text(
                                        user?.department ?? 'Cashier',
                                        style: const TextStyle(
                                          fontSize: 18.0,
                                          color: AppColors.white,
                                        ),
                                        maxLines: 2,
                                      ),
                                      Text(
                                        'SMKN 1 KAWALI',  // user?.role ?? 'Cashier',
                                        style: const TextStyle(
                                          fontSize: 20.0,
                                          color: Color.fromARGB(255, 238, 255, 0),
                                          fontWeight: FontWeight.w900,
                                        ),
                                        maxLines: 2,
                                      ),
                                    ],
                                  );
                                }
                              },
                            ),
                            const SizedBox(height: 20.0),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0.0),
                              child: Button.filled(
                                onPressed: () {
                                  context.push(const ChangePasswordPage());
                                },
                                label: 'Ganti Password',
                                color: AppColors.white,
                                textColor: AppColors.primary,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0.0),
                              child: Button.filled(
                                onPressed: () {
                                  context.push(const AppInfoPage());
                                },
                                label: 'Info Aplikasi',
                                color: AppColors.white,
                                textColor: AppColors.primary,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0.0),
                              child: Button.filled(
                                onPressed: () {
                                  context.read<LogoutBloc>().add(const LogoutEvent.logout());
                                },
                                label: 'Logout',
                                color: AppColors.white,
                                textColor: AppColors.red,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    loading: () {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
