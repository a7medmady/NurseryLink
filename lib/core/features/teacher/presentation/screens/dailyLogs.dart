import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/dailyLogs/displayLogs.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/dailyLogs/information.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/dailyLogs/scroll.dart';

class DailyLogs extends StatefulWidget {
  const DailyLogs({super.key});

  @override
  State<DailyLogs> createState() => _DailyLogsState();
}

class _DailyLogsState extends State<DailyLogs> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(18.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Activity Logs Overview',
                style: TextStyle(
                  fontSize: AppFonts.large,
                  fontWeight: FontWeight.w900,
                  color: AppColors.black,
                ),
              ),

              Text(
                'Track today\'s highlights for Sunshine Class',
                style: TextStyle(
                  fontSize: AppFonts.small,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
              ),

              // information
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Information(title: 'Total Logs', info: '48'),

                  Information(title: 'students', info: '24/28'),
                ],
              ),

              Scroll(),

              // recent activity
              SizedBox(height: 30.h),
              Text(
                'Recent Activity',
                style: TextStyle(
                  fontSize: AppFonts.medium,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: 10.h),

              // display logs
              DisplayLogs(),

              // button
              SizedBox(height: 30.h),
              Container(
                height: 50.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15.r),
                  border: Border.all(color: AppColors.secondary, width: 1),
                ),
                child: Center(
                  child: Text(
                    'Load More Logs',
                    style: TextStyle(
                      fontSize: AppFonts.small,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primay,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // add Log
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primay,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Icon(Icons.add, color: Colors.white, size: 30.sp),
        ),
        onPressed: () {
          // --------------------------------
        },
      ),
    );
  }
}
