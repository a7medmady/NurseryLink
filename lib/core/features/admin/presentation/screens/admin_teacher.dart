import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/cubit.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/state.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/Teachers/filterTeacher.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/Teachers/searchForTeacher.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/Teachers/teacherList.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/add.dart';
import 'package:nurserylink/core/features/auth/presentation/widgets/customForm.dart';
import 'package:nurserylink/core/features/auth/presentation/widgets/secretForm.dart';

class AdminTeacher extends StatefulWidget {
  const AdminTeacher({super.key});

  @override
  State<AdminTeacher> createState() => _AdminTeacherState();
}

class _AdminTeacherState extends State<AdminTeacher> {
  TextEditingController controller = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    AdminCubit.get(context).getTeachers();
    super.initState();
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminCubit, AdminState>(
      listener: (context, state) {
        // if (state is )



      },
      builder: (context, state) {
        var cubit = AdminCubit.get(context);
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(18.w),
              child: Column(
                children: [
                  // search
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                    child: SearchForTeacher(controller: controller),
                  ),

                  // filter
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                    child: FilterTeacher(
                      onTap: () {
                        // -------------------------
                      },
                    ),
                  ),

                  // teachers
                  state is GetTeacherLoading ?
                  Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primay,
                    ),
                  ):
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                    child: TeacherList(teachers: cubit.teachers),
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
                        cubit.addTeacher(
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
