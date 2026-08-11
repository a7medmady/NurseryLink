import 'package:flutter/material.dart';

class Teacher {
  final String teacherName;
  final String subject;
  final String className;
  final String age;
  final String status;
  final IconData icon;
  Teacher({
    required this.teacherName,
    required this.subject,
    required this.className,
    required this.age,
    required this.status,
    required this.icon,
  });
}