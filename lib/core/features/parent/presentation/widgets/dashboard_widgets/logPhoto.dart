import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class LogPhoto extends StatelessWidget {
  final String title;
  final String description;
  const LogPhoto({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250.h,
      width: 250.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.white,
        border: Border.all(color: AppColors.secondary, width: .5),
      ),

      child: Column(
        children: [
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Container(
                  height: 150.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    color: AppColors.primay,
                  ),
                ),
              ),

              Positioned(
                top: 5.h,
                right: 5.w,
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  margin: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    color: AppColors.secondary,
                  ),
                  child: Text(
                    title,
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

          // description
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              description,
              maxLines: 7,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w300,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
