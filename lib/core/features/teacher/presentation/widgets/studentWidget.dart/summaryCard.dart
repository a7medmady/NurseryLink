import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class StudentCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String log;
  final Color color;
  final Color backgroundColor;
  final IconData icon;
  const StudentCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.log,
    required this.color,
    required this.backgroundColor,
    required this.icon,
  });

  @override
  State<StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<StudentCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.white,
      ),
      child: Padding(
        padding: EdgeInsets.all(15.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    color: widget.backgroundColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Icon(widget.icon, color: widget.color, size: 30.sp),
                  ),
                ),

                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: AppFonts.medium,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),

                Text(
                  widget.subtitle,
                  style: TextStyle(
                    fontSize: AppFonts.small,
                    fontWeight: FontWeight.w300,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),

            Text(
              widget.log,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w400,
                color: widget.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
