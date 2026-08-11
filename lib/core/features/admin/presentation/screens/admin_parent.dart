import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/cubit.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/state.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/adminPage/listAdmins.dart';

class AdminParent extends StatefulWidget {
  const AdminParent({super.key});

  @override
  State<AdminParent> createState() => _AdminParentState();
}

class _AdminParentState extends State<AdminParent> {

  @override
  void initState() {
    AdminCubit.get(context).getParents();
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
                  Padding(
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
              // -------------------------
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
