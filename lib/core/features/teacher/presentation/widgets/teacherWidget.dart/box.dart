import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Box extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final Color subColor;
  final int count;
  final String subtext;
  final Function() onPress;
  const Box({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
    required this.count,
    required this.subtext,
    required this.onPress,
    required this.subColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 200.h,
        width: 150.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: color,
        ),
        child: Padding(
          padding: EdgeInsets.all(15.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: subColor,
                ),
                child: Icon(icon, color: Colors.black, size: 40.sp),
              ),
              Text(
                text,
                style: TextStyle(
                  fontSize: AppFonts.small,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              Text(
                count.toString(),
                style: TextStyle(
                  fontSize: AppFonts.large,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                subtext,
                style: TextStyle(
                  fontSize: AppFonts.small,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
