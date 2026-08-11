import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class InfoForAdmin extends StatelessWidget {
  const InfoForAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            BoxInfo(
              icon: Icons.admin_panel_settings_rounded,
              title: 'Total Admins',
              color: const Color.fromARGB(210, 223, 109, 21),
              backgroundColor: const Color.fromARGB(210, 233, 207, 168),
              number: 5,
            ),
            BoxInfo(
              icon: Icons.group,
              title: 'total Teachers',
              color: Colors.green,
              backgroundColor: const Color.fromARGB(255, 172, 212, 173),
              number: 18,
            ),
          ],
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            BoxInfo(
              icon: Icons.school_rounded,
              title: 'Total Students',
              color: AppColors.primay,
              backgroundColor: const Color.fromARGB(210, 202, 168, 233),
              number: 124,
            ),
            BoxInfo(
              icon: Icons.family_restroom_rounded,
              title: 'total Parents',
              color: const Color.fromARGB(255, 35, 188, 230),
              backgroundColor: const Color.fromARGB(255, 172, 209, 212),
              number: 50,
            ),
          ],
        ),
      ],
    );
  }
}

class BoxInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final Color backgroundColor;
  final int number;
  const BoxInfo({
    super.key,
    required this.icon,
    required this.title,
    required this.backgroundColor,
    required this.color,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.w),
      margin: EdgeInsets.all(8.w),
      height: 200.h,
      width: 160.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.white,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70.w,
            alignment: Alignment.center,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: backgroundColor,
            ),
            child: Icon(icon, color: color, size: 40.sp),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: AppFonts.small,
              fontWeight: FontWeight.w400,
              color: AppColors.black,
            ),
          ),
          Text(
            number.toString(),
            style: TextStyle(
              fontSize: AppFonts.large,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
