import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class RecentLog extends StatefulWidget {
  const RecentLog({super.key});

  @override
  State<RecentLog> createState() => _RecentLogState();
}

class _RecentLogState extends State<RecentLog> {
  final List<Map<String, dynamic>> logs = [
    {
      'title': 'Ate all her lunch',
      'subtitle': '12:30 PM • Meal Log',
      'icon_leading': Icons.fastfood_sharp,
      'color': Colors.green.shade700,
      'backgroundColor': Color.fromARGB(255, 226, 248, 215),
      'icon_trailing': Icons.check,
    },
    {
      'title': 'Toilet visit recorded',
      'subtitle': '11:45 AM • Toilet Visit',
      'icon_leading': Icons.wash,
      'color': const Color(0xff6236E8),
      'backgroundColor': const Color.fromARGB(255, 203, 218, 243),
      'icon_trailing': Icons.visibility,
    },
    {
      'title': 'Temperature Check: 36.6°C',
      'subtitle': '10:30 AM • Daily Checkup',
      'icon_leading': Icons.health_and_safety_outlined,
      'color': Colors.red.shade700,
      'backgroundColor': const Color(0xffFCE8E8),
      'icon_trailing': Icons.check_circle_outline,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: logs.length,
      itemBuilder: (context, index) {
        final log = logs[index];
        return Container(
          margin: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.r),
            color: AppColors.white,
          ),
          child: ListTile(
            leading: Icon(
              log['icon_leading'],
              color: log['color'],
              size: 30.sp,
            ),
            title: Text(
              log['title'],
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w300,
                color: AppColors.black,
              ),
            ),
            subtitle: Text(
              log['subtitle'],
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
            ),
            trailing: Padding(
              padding: EdgeInsets.all(8.w),
              child: Icon(
                log['icon_trailing'],
                color: log['color'],
                size: 30.sp,
              ),
            ),
          ),
        );
      },
    );
  }
}
