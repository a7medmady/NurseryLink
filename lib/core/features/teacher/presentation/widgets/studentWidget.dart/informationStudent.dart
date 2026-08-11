import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class StudentInformation extends StatelessWidget {
  final String name;
  final String className;
  const StudentInformation({
    super.key,
    required this.name,
    required this.className,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 250.h,
          width: double.infinity,
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    alignment: Alignment.center,
                    width: 100.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(15.r),
                      border: Border.all(color: AppColors.primay, width: 1.5),
                    ),

                    child: Icon(
                      Icons.person,
                      color: AppColors.primay,
                      size: 70.sp,
                    ),
                  ),

                  Positioned(
                    right: -10.w,
                    bottom: -10.h,
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.green.shade700,
                      size: 30.sp,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: EdgeInsets.all(10.w),
                child: Text(
                  name,
                  style: TextStyle(
                    fontSize: AppFonts.medium,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
              ),

              Container(
                width: 120.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 235, 218, 103),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10.w),
                  child: Text(
                    className,
                    style: TextStyle(
                      fontSize: AppFonts.small,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        Positioned(
          right: -20.w,
          top: -20.h,
          child: Icon(
            Icons.tag_faces_sharp,
            color: AppColors.secondary,
            size: 70.sp,
          ),
        ),
      ],
    );
  }
}
