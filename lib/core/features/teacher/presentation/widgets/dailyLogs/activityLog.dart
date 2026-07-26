import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Activity extends StatelessWidget {
  final String name;
  final String title;
  final String subtitle;
  final String logType;
  final Color color;
  final String date;
  const Activity({
    super.key,
    required this.title,
    required this.subtitle,
    required this.name,
    required this.logType,
    required this.date,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Container(
          height: 50.h,
          width: 50.w,
          decoration: BoxDecoration(
            color: AppColors.primay,
            borderRadius: BorderRadius.circular(10.r),
            // image
          ),
        ),

        title: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),

            Text(
              title,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w300,
                color: AppColors.black,
              ),
            ),
          ],
        ),

        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: AppFonts.small,
            fontWeight: FontWeight.w400,
            color: AppColors.secondary,
          ),
        ),

        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 30.h,
              width: 60.w,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Center(
                child: Text(
                  logType,
                  style: TextStyle(
                    fontSize: AppFonts.small,
                    fontWeight: FontWeight.w500,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              date,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w300,
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
