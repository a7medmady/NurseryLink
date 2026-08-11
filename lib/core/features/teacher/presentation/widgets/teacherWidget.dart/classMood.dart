import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class ClassMood extends StatelessWidget {
  const ClassMood({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        color: const Color.fromARGB(210, 240, 244, 202),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Class Mood',
                  style: TextStyle(
                    fontSize: AppFonts.medium,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),

            CircleAvatar(
              radius: 60.r,
              backgroundColor: const Color.fromARGB(210, 228, 233, 145),
              child: Icon(
                Icons.star,
                color: const Color.fromARGB(210, 188, 180, 75),
                size: 40.sp,
              ),
            ),

            Text(
              'Great Job!',
              style: TextStyle(
                fontSize: AppFonts.medium,
                fontWeight: FontWeight.w500,
                color: const Color.fromARGB(210, 188, 180, 75),
              ),
            ),

            Text(
              'The class mood is wonderful today! ❤️',
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
