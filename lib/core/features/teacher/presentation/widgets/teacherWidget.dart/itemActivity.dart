import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class ItemActivity extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color backgroundColor;
  const ItemActivity({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25.r,
        backgroundColor: AppColors.primay,
        // backgroundImage: const AssetImage('assets/images/avatar.png'),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: AppFonts.medium,
          fontWeight: FontWeight.w500,
          color: AppColors.black,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: AppFonts.small,
          fontWeight: FontWeight.w500,
          color: AppColors.secondary,
        ),
      ),
      trailing: CircleAvatar(
        radius: 25.r,
        backgroundColor: backgroundColor,
        child: Icon(icon,)),
    );
  }
}
