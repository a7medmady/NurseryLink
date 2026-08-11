import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/studentWidget.dart/informationStudent.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/studentWidget.dart/recentLog.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/studentWidget.dart/summary.dart';

class StudentProfile extends StatefulWidget {
  final int index;
  final List<Map<String, dynamic>> students;
  const StudentProfile({
    super.key,
    required this.students,
    required this.index,
  });

  @override
  State<StudentProfile> createState() => _StudentProfileState();
}

class _StudentProfileState extends State<StudentProfile> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.white,
          title: const Text('Student Profile'),
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: AppColors.primay, size: 30.sp),
            onPressed: () {
              Navigator.pop(context);
            },
          ),

          actions: [
            IconButton(
              icon: Icon(
                Icons.notifications_on_outlined,
                color: AppColors.black,
                size: 30.sp,
              ),
              onPressed: () {
                // -----------------------
              },
            ),
          ],
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(18.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // card student
                StudentInformation(
                  name: widget.students[widget.index]['name'],
                  className: widget.students[widget.index]['class'],
                ),

                // today's summary
                SizedBox(height: 20.h),
                Text(
                  'Today\'s Summary',
                  style: TextStyle(
                    fontSize: AppFonts.medium,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 20.h),

                // summary card
                Summary(),

                SizedBox(height: 20.h),

                // recent logs
                Row(
                  children: [
                    Text(
                      'Recent Logs',
                      style: TextStyle(
                        fontSize: AppFonts.medium,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'View all logs',
                      style: TextStyle(
                        fontSize: AppFonts.small,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primay,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),
                // recent logs
                RecentLog(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
