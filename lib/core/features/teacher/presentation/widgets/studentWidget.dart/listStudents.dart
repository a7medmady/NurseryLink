import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/screens/studentProfile.dart';

class ListStudents extends StatefulWidget {
  final Function() onTap;
  const ListStudents({super.key, required this.onTap});

  @override
  State<ListStudents> createState() => _ListStudentsState();
}

class _ListStudentsState extends State<ListStudents> {
  final List<Map<String, dynamic>> students = [
    {"name": "John", "class": "Sunshine"},
    {"name": "Thomas", "class": "Sunshine"},
    {"name": "Muller", "class": "Sunshine"},
    {"name": "Harry", "class": "Sunshine"},
    {"name": "Mark", "class": "Sunshine"},
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: students.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final student = students[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    StudentProfile(students: students, index: index),
              ),
            );
          },
          child: Card(
            child: ListTile(
              leading: CircleAvatar(
                radius: 25.r,
                backgroundColor: AppColors.primay,
                // backgroundImage: const AssetImage('assets/images/avatar.png'),
              ),
              title: Text(student['name']),
              subtitle: Text(student['class']),
              trailing: IconButton(
                icon: Icon(Icons.arrow_forward_ios),
                color: AppColors.black,
                iconSize: 20.sp,
                onPressed: widget.onTap,
              ),
            ),
          ),
        );
      },
    );
  }
}
