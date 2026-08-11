import 'package:flutter/material.dart';
import 'package:nurserylink/core/features/admin/data/models/teacher_model.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/Teachers/teacherItem.dart';

class TeacherList extends StatelessWidget {
  final List<TeacherModel> teachers;
  const TeacherList({super.key, required this.teachers});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: teachers.length,
      itemBuilder: (context, index) {
        final teacher = teachers[index];
        return Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
          child: TeacherItem(
            teacherName: teacher.teacherName,
            subject: teacher.subject,
            className: teacher.className,
            age: teacher.age,
            status: teacher.status,
            icon: teacher.icon,
          ),
        );
      },
    );
  }
}
