import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class ActivityHighlight extends StatelessWidget {
  final String title;
  final String subtitle;
  final String comment;
  final String date;
  final Color color;
  final Color backgroundColor;
  final IconData icon;
  const ActivityHighlight({
    super.key,
    required this.title,
    required this.subtitle,
    required this.comment,
    required this.date,
    required this.color,
    required this.backgroundColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.w),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.2),
            spreadRadius: 5,
            blurRadius: 7,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  alignment: Alignment.center,
                  height: 50.h,
                  width: 50.w,
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    color: backgroundColor,
                  ),
                  child: Icon(icon, color: color, size: 25.sp),
                ),

                Text(
                  title,
                  style: TextStyle(
                    fontSize: AppFonts.small,
                    fontWeight: FontWeight.w300,
                    color: AppColors.black,
                  ),
                ),

                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: AppFonts.medium,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    color: backgroundColor,
                  ),
                  child: Text(
                    comment,
                    style: TextStyle(
                      fontSize: AppFonts.small,
                      fontWeight: FontWeight.w300,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),

            Text(
              date,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w700,
                color: AppColors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
