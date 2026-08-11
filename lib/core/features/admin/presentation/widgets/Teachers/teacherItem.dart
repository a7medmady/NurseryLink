import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class TeacherItem extends StatefulWidget {
  final String teacherName;
  final String subject;
  final String className;
  final String age;
  final String status;
  final IconData icon;
  const TeacherItem({
    super.key,
    required this.teacherName,
    required this.subject,
    required this.className,
    required this.age,
    required this.status,
    required this.icon,
  });

  @override
  State<TeacherItem> createState() => _TeacherItemState();
}

class _TeacherItemState extends State<TeacherItem> {
  late bool isActive;

  @override
  void initState() {
    isActive = widget.status == 'Active' ? true : false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(15.w),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25.r),
            color: AppColors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(10.w),
                    margin: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: AppColors.primay,
                    ),
                    child: Icon(
                      Icons.person,
                      color: AppColors.white,
                      size: 30.sp,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.teacherName,
                          style: TextStyle(
                            fontSize: AppFonts.medium,
                            fontWeight: FontWeight.w700,
                            color: AppColors.black,
                          ),
                        ),
                        Text(
                          widget.subject,
                          style: TextStyle(
                            fontSize: AppFonts.small,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primay,
                          ),
                        ),
                        Text(
                          'Class: ${widget.className} (Age ${widget.age})',
                          style: TextStyle(
                            fontSize: AppFonts.small,
                            fontWeight: FontWeight.w300,
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const Divider(
                color: Colors.grey,
                thickness: 1,
                indent: 20,
                endIndent: 20,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 5.r,
                        backgroundColor: isActive ? Colors.green : Colors.grey,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        isActive ? 'Active' : 'Inactive',
                        style: TextStyle(
                          fontSize: AppFonts.small,
                          fontWeight: FontWeight.w400,
                          color: isActive ? Colors.green : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),

                  Switch(
                    value: isActive,
                    onChanged: (value) {
                      setState(() {
                        isActive = value;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),

        Positioned(
          top: 10.h,
          right: 10.w,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(widget.icon, color: AppColors.secondary, size: 30.sp),
          ),
        ),
      ],
    );
  }
}
