import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/adminHome/classOverviewBox.dart';

class ClassOverview extends StatelessWidget {
  final Function() onTap;
  final List<Map<String, dynamic>> classOverviewData;
  const ClassOverview({
    super.key,
    required this.onTap,
    required this.classOverviewData,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Class Overview',
                style: TextStyle(
                  fontSize: AppFonts.medium,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: onTap,
                child: Text(
                  'View All Classes →',
                  style: TextStyle(
                    fontSize: AppFonts.small,
                    fontWeight: FontWeight.w400,
                    color: AppColors.primay,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15.h),

          // class overview box
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: classOverviewData.length,
            itemBuilder: (context, index) {
              final classOverview = classOverviewData[index];
              return ClassOverviewBox(
                className: classOverview['className'],
                classAge: classOverview['classAge'],
                classRoom: classOverview['classRoom'],
                classProgress: classOverview['classProgress'],
                classTeacher: classOverview['classTeacher'],
                progress: classOverview['progress'],
                color: classOverview['color'],
                roleTeacher: classOverview['roleTeacher'],
              );
            },
          ),
        ],
      ),
    );
  }
}
