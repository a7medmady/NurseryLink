import 'package:flutter/material.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/parent/presentation/screens/parent_dashboard.dart';
import 'package:nurserylink/core/features/parent/presentation/screens/parent_log.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/customBottom.dart';

String routename = 'parent display';

class ParentDisplay extends StatefulWidget {
  const ParentDisplay({super.key});

  @override
  State<ParentDisplay> createState() => _ParentDisplayState();
}

class _ParentDisplayState extends State<ParentDisplay> {
  int currentIndex = 0;
  final List<Widget> screens = [ParentDashboard(), ParentLog()];
  final List<String> title = ['NurseryLink', 'Child\'s Logs'];

  // bottom navigation
  final List<Map<String, dynamic>> items = const [
    {'icon': Icons.dashboard, 'label': 'Dashboard'},
    {'icon': Icons.edit, 'label': 'Logs'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            title[currentIndex],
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

        body: screens[currentIndex],

        bottomNavigationBar: CustomBottom(
          items: items,
          currentIndex: currentIndex,
          onTapped: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}
