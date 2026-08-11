import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class LogType extends StatelessWidget {
  final String logType;
  final IconData? icon;
  final bool isSelected;
  final Function() onTap;
  const LogType({
    super.key,
    required this.logType,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.all(8.0),
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          color: isSelected ? AppColors.primay : AppColors.white,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon != null
                ? Icon(
                    icon,
                    color: isSelected ? AppColors.white : AppColors.black,
                    size: 20.sp,
                  )
                : const SizedBox.shrink(),
            Text(
              logType,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w700,
                color: isSelected ? AppColors.white : AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
