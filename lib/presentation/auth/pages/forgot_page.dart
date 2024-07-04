import 'package:flutter/material.dart';
import 'package:flutter_absensi_app/presentation/auth/pages/login_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/core.dart';
import '../../home/pages/main_page.dart';

class ForgotPage extends StatefulWidget {
  const ForgotPage({super.key});

  @override
  State<ForgotPage> createState() => _ForgotPageState();
}

class _ForgotPageState extends State<ForgotPage> {
  late final TextEditingController emailController;

  @override
  void initState() {
    emailController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SpaceHeight(150),
              Image.asset(
                Assets.images.logoWhite.path,
                width: MediaQuery.of(context).size.width,
                height: 150,
              ),
              const SpaceHeight(77),
              CustomTextField(
                controller: emailController,
                label: 'Email Address',
                showLabel: false,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(
                    Assets.icons.email.path,
                    height: 20,
                    width: 20,
                  ),
                ),
              ),
              const SpaceHeight(20),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  child: Text('Sudah Punya Akun?'),
                  onPressed: () {
                    context.push(const LoginPage());
                  },
                ),
              ),
              const SpaceHeight(54),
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
              Button.filled(
                        onPressed: () {
                          // context.pushReplacement(const MainPage());
                          // context.read<LoginBloc>().add(
                          //       LoginEvent.login(
                          //         emailController.text,
                          //         passwordController.text,
                          //       ),
                          //     );
                        },
                        label: 'Send Verification',
                      ),
              const SpaceHeight(136),
              Align(
                alignment: Alignment.bottomCenter,
                child: Assets.images.logoCodeWithBahri.image(
                  height: 70
                  )
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
