import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class FilterTeacher extends StatelessWidget {
  final Function() onTap;
  const FilterTeacher({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50.h,
        width: double.infinity,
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
                'Filter',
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
    );
  }
}
