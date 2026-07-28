import 'package:flutter/material.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/teacher/presentation/screens/dailyLogs.dart';
import 'package:nurserylink/core/features/teacher/presentation/screens/students.dart';
import 'package:nurserylink/core/features/teacher/presentation/screens/teacher_home.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/customBottom.dart';

String routename = 'teacher display';

class TeacherDisplay extends StatefulWidget {
  const TeacherDisplay({super.key});

  @override
  State<TeacherDisplay> createState() => _TeacherDisplayState();
}

class _TeacherDisplayState extends State<TeacherDisplay> {
  int currntIndex = 0;
  final List pages = [TeacherHome(), Students(), DailyLogs()];
  final List pageNames = ['NurseryLink', 'Sunshine Class', 'Daily Logs'];

  // bottom navigation bar
  final List<Map<String, dynamic>> items = const [
    {'icon': Icons.home, 'label': 'Home'},
    {'icon': Icons.face, 'label': 'Students'},
    {'icon': Icons.edit_calendar, 'label': 'Logs'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            pageNames[currntIndex],
            style: TextStyle(
              fontSize: AppFonts.large,
              fontWeight: FontWeight.bold,
              color: AppColors.primay,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {
                // -----------------------
              },
              icon: Icon(Icons.notifications_on_outlined),
            ),
          ],
          backgroundColor: AppColors.white,
        ),

        drawer: Drawer(),

        body: pages[currntIndex],

        bottomNavigationBar: CustomBottom(
          items: items,
          currentIndex: currntIndex,
          onTapped: (index) {
            setState(() {
              currntIndex = index;
            });
          },
        ),
      ),
    );
  }
}
