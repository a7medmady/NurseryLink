import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class ClassOverviewBox extends StatelessWidget {
  final String className;
  final String classAge;
  final String classRoom;
  final String classProgress;
  final String classTeacher;
  final double progress;
  final Color color;
  final String roleTeacher;
  const ClassOverviewBox({
    super.key,
    required this.className,
    required this.classAge,
    required this.classRoom,
    required this.classProgress,
    required this.classTeacher,
    required this.progress,
    required this.color,
    required this.roleTeacher,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.h, bottom: 10.h),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.r),
        color: AppColors.white,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // image class and romm
          Stack(
            children: [
              Positioned(
                bottom: 10.h,
                left: 10.w,
                child: Container(
                  margin: EdgeInsets.all(8.w),
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.r),
                    color: color,
                  ),
                  height: 40.h,
                  child: Center(
                    child: Text(
                      classRoom,
                      style: TextStyle(
                        fontSize: AppFonts.medium,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                height: 130.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25.r),
                    topRight: Radius.circular(25.r),
                  ),
                  color: AppColors.primay,
                ),
              ),
            ],
          ),

          // class name
          Padding(
            padding: EdgeInsets.all(15.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // class name
                Text(
                  className,
                  style: TextStyle(
                    fontSize: AppFonts.medium,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),

                // class's age
                Text(
                  'Ages $classAge',
                  style: TextStyle(
                    fontSize: AppFonts.small,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondary,
                  ),
                ),

                Row(
                  children: [
                    // class progress
                    Text(
                      'Occupancy',
                      style: TextStyle(
                        fontSize: AppFonts.small,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      classProgress,
                      style: TextStyle(
                        fontSize: AppFonts.small,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 5.h),

                ClipRect(
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 5,
                    backgroundColor: const Color(0xffE9EAEC),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),

                // class teacher
                Row(
                  children: [
                    Text(
                      classTeacher,
                      style: TextStyle(
                        fontSize: AppFonts.small,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8.0),
                      margin: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15.r),
                        color: AppColors.secondary,
                      ),
                      child: Text(
                        roleTeacher,
                        style: TextStyle(
                          fontSize: AppFonts.small,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
