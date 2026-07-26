import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Filter extends StatelessWidget {
  final Function() onTapAll;
  final Function() onTapIcon;
  const Filter({
    super.key,
    required this.onTapAll,
    required this.onTapIcon,
    });

  @override
  Widget build(BuildContext context) {
    return Row(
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
                  Icon(Icons.filter_list, color: AppColors.black, size: 25.sp),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'All Students',
                      style: TextStyle(
                        fontSize: AppFonts.small,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),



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
