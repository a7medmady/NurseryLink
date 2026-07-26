import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/teacherWidget.dart/itemActivity.dart';

class RecentActivity extends StatelessWidget {
  const RecentActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      margin: const EdgeInsets.all(10.0),
      width: double.infinity,
      height: 500.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            color: Colors.grey.withValues(alpha: 0.5),
            offset: const Offset(0, 8),
            spreadRadius: 2,
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Activity',
                  style: TextStyle(
                    fontSize: AppFonts.medium,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                InkWell(
                  onTap: () {
                    // --------------------------------
                  },
                  child: Text(
                    'View all',
                    style: TextStyle(
                      fontSize: AppFonts.small,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primay,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return ItemActivity(
                    title: 'Mariam ate all her lunch',
                    subtitle: '12:30 PM • Meal Log',
                    icon: Icons.check_circle,
                    backgroundColor: Colors.green,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
