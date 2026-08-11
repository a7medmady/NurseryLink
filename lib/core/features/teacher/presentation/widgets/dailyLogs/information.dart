import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Information extends StatelessWidget {
  final String title;
  final String info;
  const Information({super.key, required this.title, required this.info});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.h,
      width: 150.w,
      margin: EdgeInsets.all(10.w),
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.primay,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: AppFonts.medium,
              fontWeight: FontWeight.w300,
              color: AppColors.white,
            ),
          ),

          Text(
            info,
            style: TextStyle(
              fontSize: AppFonts.large,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
