import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/adminHome/itemRecent.dart';

class RecentActivityAdmin extends StatelessWidget {
  final List<Map<String, dynamic>> activityList;
  const RecentActivityAdmin({super.key, required this.activityList});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      width: double.infinity,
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
            ListView.separated(
              separatorBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                child: const Divider(
                  color: Colors.grey,
                  thickness: .5,
                  indent: 20,
                  endIndent: 20,
                ),
              ),
              shrinkWrap: true,
              itemCount: activityList.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final activity = activityList[index];
                return ItemRecent(
                  title: activity['title'],
                  subtitle: activity['subtitle'],
                  icon: activity['icon'],
                  backgroundColor: activity['backgroundColor'],
                  time: activity['time'],
                  status: activity['status'],
                  color: activity['color'],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
