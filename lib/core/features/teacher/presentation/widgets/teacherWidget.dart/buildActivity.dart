import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class BuildActivity extends StatelessWidget {
  final String title;
  final String value;
  final double progress;
  final Color color;
  final Color colorBackground;
  final IconData icon;
  const BuildActivity({
    super.key,
    required this.title,
    required this.value,
    required this.progress,
    required this.color,
    required this.colorBackground,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: colorBackground,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: color, size: 23.sp),
            ),

            SizedBox(width: 15.h),

            // Title
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: AppFonts.medium,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            // Value
            Text(
              value,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        SizedBox(height: 10.h),

        // Progress Bar
        ClipRRect(
          borderRadius: BorderRadius.circular(20.r),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 5,
            backgroundColor: const Color(0xffE9EAEC),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
