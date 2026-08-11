import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/teacherWidget.dart/classMood.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/teacherWidget.dart/numbers.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/teacherWidget.dart/overview.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/teacherWidget.dart/recentActivity.dart';

class TeacherHome extends StatefulWidget {
  const TeacherHome({super.key});

  @override
  State<TeacherHome> createState() => _TeacherHomeState();
}

class _TeacherHomeState extends State<TeacherHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Good morning, Teacher Laila! 👋',
                  style: TextStyle(
                    fontSize: AppFonts.large,
                    fontWeight: FontWeight.w900,
                    color: AppColors.black,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Here\'s what\'s happening in your class today.',
                  style: TextStyle(
                    fontSize: AppFonts.small,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black,
                  ),
                ),
              ),

              Padding(padding: const EdgeInsets.all(8.0), child: Numbers()),

              Overview(),

              RecentActivity(),

              ClassMood(),
            ],
          ),
        ),
      ),
    );
  }
}
