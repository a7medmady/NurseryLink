import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/cubit.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/state.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/add.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/adminPage/listAdmins.dart';
import 'package:nurserylink/core/features/auth/presentation/widgets/customForm.dart';
import 'package:nurserylink/core/features/auth/presentation/widgets/secretForm.dart';

class Admin extends StatefulWidget {
  const Admin({super.key});

  @override
  State<Admin> createState() => _AdminState();
}

class _AdminState extends State<Admin> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    AdminCubit.get(context).getAdmins();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        var cubit = AdminCubit.get(context);
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(18.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Admin Management',
                    style: TextStyle(
                      fontSize: AppFonts.large,
                      fontWeight: FontWeight.w900,
                      color: AppColors.black,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 2.0, bottom: 8.0),
                    child: Text(
                      'Manage all admins accounts in the system.',
                      style: TextStyle(
                        fontSize: AppFonts.small,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                    ),
                  ),

                  // admins
                  state is GetAdminLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primay,
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                          child: ListAdmins(admins: cubit.admins),
                        ),
                ],
              ),
            ),
          ),

          floatingActionButton: FloatingActionButton(
            backgroundColor: AppColors.primay,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.r),
            ),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(
                    'Add Admin',
                    style: TextStyle(
                      fontSize: AppFonts.large,
                      fontWeight: FontWeight.w900,
                      color: AppColors.black,
                    ),
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomForm(
                        title: 'Name',
                        controller: nameController,
                        hint: 'Enter email',
                        icon: Icons.person_outlined,
                      ),
                      CustomForm(
                        title: 'Email',
                        controller: emailController,
                        hint: 'Enter email',
                        icon: Icons.email_outlined,
                      ),
                      SecretForm(
                        title: 'Password',
                        controller: passwordController,
                        hint: 'Enter password',
                      ),
                    ]
                  ),
                  actions: [
                    AddDialog(
                      onTap: () {
                        cubit.addAdmin(
                          name: nameController.text,
                          email: emailController.text,
                          password: passwordController.text,
                        );
                        Navigator.pop(context);
                      }
                      )
                  ],
                )
              );
            },
            child: Icon(
              Icons.person_add_outlined,
              color: Colors.white,
              size: 30.sp,
            ),
          ),
        );
      },
    );
  }
}
