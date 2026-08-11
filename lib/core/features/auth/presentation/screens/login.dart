import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/auth/presentation/cubit/cubit.dart';
import 'package:nurserylink/core/features/auth/presentation/cubit/state.dart';
import 'package:nurserylink/core/features/auth/presentation/widgets/contact.dart';
import 'package:nurserylink/core/features/auth/presentation/widgets/loginForm.dart';

String routename = 'login';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.pushNamed(context, 'teacher display');
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 2),
              ),
              );
        }
      },
      builder: (context, state) {
        var cubit = AuthCubit.get(context);
        return SafeArea(
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: Center(
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // logo
                      Container(
                        height: 70.h,
                        width: 70.w,
                        decoration: BoxDecoration(
                          color: AppColors.primay,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(child: Lottie.asset('assets/child.json')),
                      ),

                      // title
                      Padding(
                        padding: EdgeInsets.all(10.w),
                        child: Text(
                          'NurseryLink',
                          style: TextStyle(
                            fontSize: AppFonts.large,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primay,
                          ),
                        ),
                      ),

                      // login form
                      Container(
                        height: 500.h,
                        width: 350.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25.r),
                          border: Border.all(color: AppColors.black, width: 1),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: LoginForm(
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                // --------------------------------
                                cubit.login(
                                  email: emailController.text,
                                  password: passwordController.text,
                                );
                              }
                            },
                            emailController: emailController,
                            passwordController: passwordController,
                            child: 
                            state is AuthLoading ?
                            const CircularProgressIndicator() :
                            Text(
                              'Sign In',
                              style: TextStyle(
                                fontSize: AppFonts.medium,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // dont have account
                      Contact(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
