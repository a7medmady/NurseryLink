import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Event extends StatelessWidget {
  const Event({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.secondary.withValues(alpha: 0.1),
      ),

      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              'Upcoming Events',
              style: TextStyle(
                fontSize: AppFonts.medium,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),

            ItemEvent(
              title: 'Teddy Bear Picnic',
              subtitle: 'Bring a favorite toy!',
              month: 'SEP',
              date: 14,
            ),

            ItemEvent(
              title: 'Parent-Teacher Meet',
              subtitle: 'Virtual or In-person',
              month: 'SEP',
              date: 18,
            ),
          ],
        ),
      ),
    );
  }
}

class ItemEvent extends StatelessWidget {
  final String title;
  final String subtitle;
  final String month;
  final int date;
  const ItemEvent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.month,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        height: 50.h,
        width: 50.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          color: AppColors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              month,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w400,
                color: AppColors.black,
              ),
            ),
            Text(
              date.toString(),
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),

      title: Text(
        title,
        style: TextStyle(
          fontSize: AppFonts.small,
          fontWeight: FontWeight.w400,
          color: AppColors.black,
        ),
      ),

      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: AppFonts.small,
          fontWeight: FontWeight.w300,
          color: AppColors.black,
        ),
      ),
    );
  }
}
