import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/dailyLogs/logType.dart';

class Scroll extends StatefulWidget {
  const Scroll({super.key});

  @override
  State<Scroll> createState() => _ScrollState();
}

class _ScrollState extends State<Scroll> {
  String logType = 'All';
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h, bottom: 10.h),
      child: Container(
        width: double.infinity,
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          color: AppColors.white,
        ),

        child: Row(
          children: [
            // all
            LogType(
              logType: 'All',
              isSelected: logType == 'All',
              onTap: () => setState(() => logType = 'All'),
            ),

            // meals
            LogType(
              icon: Icons.food_bank_outlined,
              logType: 'Meals',
              isSelected: logType == 'Meals',
              onTap: () => setState(() => logType = 'Meals'),
            ),

            // toilet
            LogType(
              icon: Icons.wc,
              logType: 'Toilet',
              isSelected: logType == 'Toilet',
              onTap: () => setState(() => logType = 'Toilet'),
            ),

            // health
            LogType(
              icon: Icons.health_and_safety_outlined,
              logType: 'Health',
              isSelected: logType == 'Health',
              onTap: () => setState(() => logType = 'Health'),
            ),
          ],
        ),
      ),
    );
  }
}
