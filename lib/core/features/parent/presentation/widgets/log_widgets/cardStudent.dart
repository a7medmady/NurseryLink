import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class CardStudent extends StatelessWidget {
  final String name;
  const CardStudent({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 60.h,
            width: 60.w,
            decoration: BoxDecoration(
              color: AppColors.primay,
              borderRadius: BorderRadius.circular(10.r),
              // image
            ),
          ),

          Positioned(
            bottom: -5.h,
            right: -5.w,
            child: Icon(Icons.check_circle, color: Colors.green, size: 25.sp),
          ),
        ],
      ),

      title: Text(
        'Emily\'s Daily Log',
        style: TextStyle(
          fontSize: AppFonts.medium,
          fontWeight: FontWeight.w500,
          color: AppColors.black,
        ),
      ),

      subtitle: Text(
        'Maple Room. Group B',
        style: TextStyle(
          fontSize: AppFonts.small,
          fontWeight: FontWeight.w300,
          color: AppColors.black,
        ),
      ),
    );
  }
}
