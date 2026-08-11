import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/cubit.dart';
import 'package:nurserylink/core/features/admin/presentation/cubit/state.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/customButton.dart';

String routename = 'admin display';

class AdminDisplay extends StatelessWidget {
  const AdminDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        var cubit = AdminCubit.get(context);
        return SafeArea(
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.white,
              title: Text(
                'NurseryLink',
                style: TextStyle(
                  fontSize: AppFonts.large,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primay,
                ),
              ),

              actions: [
                IconButton(
                  onPressed: () {
                    // -----------------------
                  },
                  icon: Icon(Icons.notifications_on_outlined),
                ),
              ],
            ),

            drawer: Drawer(),

            body: cubit.screens[cubit.currentIndex],

            bottomNavigationBar: CustomBottom(
              items: cubit.items,
              currentIndex: cubit.currentIndex,
              onTapped: (int index) {
                cubit.changeScreen(index);
              },
            ),
          ),
        );
      },
    );
  }
}
