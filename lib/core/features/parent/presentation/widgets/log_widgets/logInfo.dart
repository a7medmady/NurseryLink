import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class LogInfo extends StatelessWidget {
  const LogInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Info(
              title: 'MEALS',
              subtitle: '2 Recorded',
              color: const Color.fromARGB(255, 46, 18, 94),
              backgroundColor: Colors.deepPurple.shade100,
              icon: Icons.restaurant,
            ),
            Info(
              title: 'SLEEP',
              subtitle: '1h 0m',
              color: const Color.fromARGB(255, 48, 131, 27),
              backgroundColor: Colors.green.shade100,
              icon: Icons.bedtime_outlined,
            ),
          ],
        ),
        Row(
          children: [
            Info(
              title: 'TOILET',
              subtitle: '1 Visit',
              color: const Color.fromARGB(255, 169, 48, 95),
              backgroundColor: const Color.fromARGB(255, 230, 200, 230),
              icon: Icons.wash,
            ),
            Info(
              title: 'TEMP',
              subtitle: '36.6°C',
              color: AppColors.secondary,
              backgroundColor: const Color.fromARGB(240, 221, 219, 219),
              icon: Icons.thermostat,
            ),
          ],
        ),
      ],
    );
  }
}

class Info extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final Color backgroundColor;
  final IconData icon;
  const Info({
    super.key,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.backgroundColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: Container(
        height: 120.h,
        width: 150.w,
        margin: EdgeInsets.all(10.w),
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          color: backgroundColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(icon, color: color, size: 40.sp),
            Text(
              title,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w300,
                color: color,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: AppFonts.medium,
                fontWeight: FontWeight.w300,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
