import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class AddDialog extends StatelessWidget {
  final Function() onTap;
  const AddDialog({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            height: 50.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: AppColors.white,
            ),
            child: Text(
              'Add',
              style: TextStyle(
                fontSize: AppFonts.large,
                fontWeight: FontWeight.w900,
                color: AppColors.primay,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            height: 50.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: AppColors.white,
            ),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontSize: AppFonts.large,
                fontWeight: FontWeight.w900,
                color: AppColors.primay,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
