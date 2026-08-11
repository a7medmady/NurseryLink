import 'package:nurserylink/core/features/admin/domain/entities/class.dart';

class ClassModel extends ClassInfo {
  ClassModel({
    required super.classId,
    required super.className,
    required super.teacherId,
    required super.teacherName,
    required super.count,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      classId: json['classId'],
      className: json['className'],
      teacherId: json['teacherId'],
      teacherName: json['teacherName'],
      count: json['studentCount'],
    );
  }
}
