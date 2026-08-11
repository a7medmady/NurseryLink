import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Filter extends StatelessWidget {
  final Function() onTapAll;
  final Function() onTapIcon;
  const Filter({super.key, required this.onTapAll, required this.onTapIcon});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: InkWell(
            onTap: onTapAll,
            child: Container(
              height: 50.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                color: AppColors.white,
                border: Border.all(color: AppColors.secondary, width: 1),
              ),
              child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.filter_list, color: AppColors.secondary, size: 28.sp),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'All Students',
                style: TextStyle(
                  fontSize: AppFonts.medium,
                  fontWeight: FontWeight.w300,
                  color: AppColors.black,
                ),
              ),
            ),
          ],
        ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        // -----------------------------------
        InkWell(
          onTap: onTapIcon,
          child: Container(
            padding: EdgeInsets.all(10.w),
            margin: EdgeInsets.all(10.w),
            height: 50.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: AppColors.white,
              border: Border.all(color: AppColors.secondary, width: 1),
            ),
            child: Icon(
              Icons.format_align_center_rounded,
              color: AppColors.black,
              size: 25.sp,
            ),
          ),
        ),
      ],
    );
  }
}
