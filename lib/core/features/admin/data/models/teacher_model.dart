import 'package:nurserylink/core/features/admin/domain/entities/teacher.dart';

class TeacherModel extends Teacher {
  TeacherModel({
    required super.teacherName,
    required super.subject,
    required super.className,
    required super.age,
    required super.status,
    required super.icon,
  });

  factory TeacherModel.fromJson(Map<String, dynamic> json) {
    return TeacherModel(
      teacherName: json['teacherName'],
      subject: json['subject'],
      className: json['className'],
      age: json['age'],
      status: json['status'],
      icon: json['icon'],
    );
  }
}
