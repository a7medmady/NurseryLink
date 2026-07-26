import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/studentWidget.dart/filter.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/studentWidget.dart/listStudents.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/studentWidget.dart/search.dart';

class Students extends StatefulWidget {
  const Students({super.key});

  @override
  State<Students> createState() => _StudentsState();
}

class _StudentsState extends State<Students> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Students',
                style: TextStyle(
                  fontSize: AppFonts.large,
                  fontWeight: FontWeight.w900,
                  color: AppColors.black,
                ),
              ),

              Text(
                'Manage your students and their daily attendance status.',
                style: TextStyle(
                  fontSize: AppFonts.small,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
              ),

              SizedBox(height: 20.h),

              // Search
              Search(),

              SizedBox(height: 10.h),

              // Filter
              Filter(
                onTapAll: () {
                  // --------------------------------
                },
                onTapIcon: () {
                  // --------------------------------
                },
              ),

              // Students
              ListStudents(
                onTap: () {
                  
                },
              ),

              SizedBox(height: 120.h),

              Padding(
                padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width * 0.25,
                ),
                child: Text(
                  'Total: 24 Students in Class',
                  style: TextStyle(
                    fontSize: AppFonts.small,
                    fontWeight: FontWeight.w400,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),


      // add student
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primay,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Icon(Icons.person_add, color: Colors.white, size: 30.sp),
        ),
        onPressed: () {
          // --------------------------------
        },
      ),
    );
  }
}
