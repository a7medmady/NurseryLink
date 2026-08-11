import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/adminHome/classOverview.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/adminHome/info.dart';
import 'package:nurserylink/core/features/admin/presentation/widgets/adminHome/recentDailyLogs.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  // class overview
  final List<Map<String, dynamic>> classOverviewData = [
    {
      "className": "Sunflowers",
      "classAge": "2 - 3 Years",
      "classRoom": "Room A1",
      "classProgress": "16/20",
      "classTeacher": "Ms. Sarah Johnson",
      "progress": 0.80,
      "color": Colors.orange,
      "roleTeacher": "Lead Teacher",
    },
    {
      "className": "Butterflies",
      "classAge": "3 - 4 Years",
      "classRoom": "Room B2",
      "classProgress": "14/20",
      "classTeacher": "Ms. Emily Brown",
      "progress": 0.70,
      "color": Colors.purple,
      "roleTeacher": "Assistant",
    },
    {
      "className": "Rainbows",
      "classAge": "4 - 5 Years",
      "classRoom": "Room C1",
      "classProgress": "20/20",
      "classTeacher": "Mr. Michael Smith",
      "progress": 1.0,
      "color": Colors.green,
      "roleTeacher": "Lead Teacher",
    },
    {
      "className": "Little Stars",
      "classAge": "1 - 2 Years",
      "classRoom": "Room A2",
      "classProgress": "10/20",
      "classTeacher": "Ms. Olivia Davis",
      "progress": 0.50,
      "color": Colors.blue,
      "roleTeacher": "Assistant",
    },
    {
      "className": "Dreamers",
      "classAge": "5 - 6 Years",
      "classRoom": "Room D1",
      "classProgress": "18/20",
      "classTeacher": "Mr. James Wilson",
      "progress": 0.90,
      "color": Colors.red,
      "roleTeacher": "Lead Teacher",
    },
  ];
  // ------------------------------------------------
  // recent activity
  final List<Map<String, dynamic>> recentActivities = [
    {
      "title": "New Student Enrolled",
      "subtitle": "Emma Johnson joined Sunflowers Class",
      "icon": Icons.person_add_alt_1,
      "time": "09:15 AM",
      "status": "New",
      "color": Colors.green,
      "backgroundColor": const Color(0xFFE8F5E9),
    },
    {
      "title": "Attendance Submitted",
      "subtitle": "Butterflies Class attendance completed",
      "icon": Icons.fact_check_outlined,
      "time": "10:00 AM",
      "status": "Done",
      "color": Colors.blue,
      "backgroundColor": const Color(0xFFE3F2FD),
    },
    {
      "title": "Payment Received",
      "subtitle": "Sophia Brown monthly fee confirmed",
      "icon": Icons.payments_outlined,
      "time": "10:45 AM",
      "status": "Paid",
      "color": Colors.orange,
      "backgroundColor": const Color(0xFFFFF3E0),
    },
    {
      "title": "Parent Message",
      "subtitle": "New message from Liam's mother",
      "icon": Icons.chat_bubble_outline,
      "time": "11:20 AM",
      "status": "Unread",
      "color": Colors.purple,
      "backgroundColor": const Color(0xFFF3E5F5),
    },
    {
      "title": "Health Check",
      "subtitle": "Routine health check completed",
      "icon": Icons.favorite_outline,
      "time": "12:30 PM",
      "status": "Completed",
      "color": Colors.red,
      "backgroundColor": const Color(0xFFFFEBEE),
    },
    {
      "title": "Activity Scheduled",
      "subtitle": "Painting session starts at 2:00 PM",
      "icon": Icons.palette_outlined,
      "time": "01:10 PM",
      "status": "Upcoming",
      "color": Colors.teal,
      "backgroundColor": const Color(0xFFE0F2F1),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back, Laila!',
              style: TextStyle(
                fontSize: AppFonts.large,
                fontWeight: FontWeight.w900,
                color: AppColors.black,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2.0, bottom: 8.0),
              child: Text(
                'Here\'s what\'s happening at Littlesteps nursery today.',
                style: TextStyle(
                  fontSize: AppFonts.small,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
              ),
            ),

            // info box
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: InfoForAdmin(),
            ),

            // recent activity
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: RecentActivityAdmin(activityList: recentActivities),
            ),

            // class overview
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: ClassOverview(
                classOverviewData: classOverviewData,
                onTap: () {
                  // --------------------------------------------
                },
              ),
            ),

            // note
            // Padding(
            //   padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
            //   child: Note(name: names[selectedIndex].split(' ')[0]),
            // ),

            // event
            // Padding(
            //   padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
            //   child: Event(),
            // ),
          ],
        ),
      ),
    );
  }
}
