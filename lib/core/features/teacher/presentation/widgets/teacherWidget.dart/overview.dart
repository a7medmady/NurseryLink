import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/teacherWidget.dart/buildActivity.dart';

class Overview extends StatelessWidget {
  const Overview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      margin: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            spreadRadius: 2,
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // today's overview
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  'Today\'s Overview',
                  style: TextStyle(
                    fontSize: AppFonts.medium,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
                Icon(Icons.more_horiz, color: AppColors.secondary, size: 40.sp),
              ],
            ),
            SizedBox(height: 45.h),

            // Activity
            BuildActivity(
              icon: Icons.fastfood_sharp,
              title: "Meals Logged",
              value: "16/24",
              progress: 16 / 24,
              color: Colors.green.shade700,
              colorBackground: const Color.fromARGB(255, 226, 248, 215),
            ),

            SizedBox(height: 30.h),

            BuildActivity(
              icon: Icons.wc,
              title: "Toilet Visits",
              value: "9",
              progress: 9 / 24,
              color: const Color(0xff6236E8),
              colorBackground: const Color.fromARGB(255, 203, 218, 243),
            ),

            SizedBox(height: 30.h),

            // Temp Checks
            BuildActivity(
              icon: Icons.thermostat,
              title: "Temp Checks",
              value: "23/24",
              progress: 23 / 24,
              color: Colors.red.shade700,
              colorBackground: const Color(0xffFCE8E8),
            ),

            SizedBox(height: 30.h),

            const Divider(
              thickness: 1,
              color: AppColors.secondary,
              indent: 20,
              endIndent: 20,
            ),

            SizedBox(height: 20.h),

            // View all
            InkWell(
              onTap: () {
                // -----------------------------
              },
              child: Text(
                'View all activities →',
                style: TextStyle(
                  fontSize: AppFonts.small,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primay,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
