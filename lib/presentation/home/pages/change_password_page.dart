import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/core.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  bool isShowPassword = false;

  @override
  void initState() {
    confirmPasswordController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    confirmPasswordController.dispose();
    passwordController.dispose();
    super.dispose();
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
            title: const Text("Ganti Password"),
            
          ),
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomTextField(
                    controller: passwordController,
                    label: 'Password',
                    showLabel: false,
                    obscureText: !isShowPassword,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        Assets.icons.password.path,
                        height: 20,
                        width: 20,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isShowPassword ? Icons.visibility_off : Icons.visibility,
                        color: AppColors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isShowPassword = !isShowPassword;
                        });
                      },
                    ),
                  ),
                  const SpaceHeight(20),
                  CustomTextField(
                    controller: confirmPasswordController,
                    label: 'Konfirmasi Password',
                    showLabel: false,
                    obscureText: !isShowPassword,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        Assets.icons.password.path,
                        height: 20,
                        width: 20,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isShowPassword ? Icons.visibility_off : Icons.visibility,
                        color: AppColors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          isShowPassword = !isShowPassword;
                        });
                      },
                    ),
                  ),
                  const SpaceHeight(20),
                  Button.filled(
                            onPressed: () {
                            },
                            label: 'Ubah',
                          )
                  // BlocListener<LoginBloc, LoginState>(
                  //   listener: (context, state) {
                  //     state.maybeWhen(
                  //       orElse: () {},
                  //       success: (data) {
                  //         AuthLocalDatasource().saveAuthData(data);
                  //         context.pushReplacement(const MainPage());
                  //       },
                  //       error: (message) {
                  //         ScaffoldMessenger.of(context).showSnackBar(
                  //           SnackBar(
                  //             content: Text(message),
                  //             backgroundColor: AppColors.red,
                  //           ),
                  //         );
                  //       },
                  //     );
                  //   },
                  //   child: BlocBuilder<LoginBloc, LoginState>(
                  //       builder: (context, state) {
                  //     return state.maybeWhen(
                  //       orElse: () {
                  //         return Button.filled(
                  //           onPressed: () {
                  //             // context.pushReplacement(const MainPage());
                  //             context.read<LoginBloc>().add(
                  //                   LoginEvent.login(
                  //                     emailController.text,
                  //                     passwordController.text,
                  //                   ),
                  //                 );
                  //           },
                  //           label: 'Sign In',
                  //         );
                  //       },
                  //       loading: () {
                  //         return const Center(
                  //           child: CircularProgressIndicator(),
                  //         );
                  //       },
                  //     );
                  //   }),
                  // ),
                  // const SpaceHeight(54),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
