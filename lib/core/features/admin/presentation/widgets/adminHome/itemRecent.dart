import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class ItemRecent extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String time;
  final String status;
  final Color color;
  final Color backgroundColor;
  const ItemRecent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.backgroundColor,
    required this.time,
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        height: 60.h,
        width: 50.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          color: backgroundColor,
        ),
        child: Padding(
          padding: EdgeInsets.all(8.w),
          child: Icon(icon, color: color, size: 30.sp),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: AppFonts.small,
          fontWeight: FontWeight.w700,
          color: AppColors.black,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: AppFonts.small,
          fontWeight: FontWeight.w300,
          color: AppColors.secondary,
        ),
      ),
      trailing: Column(
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: AppFonts.small,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(5.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: backgroundColor,
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
