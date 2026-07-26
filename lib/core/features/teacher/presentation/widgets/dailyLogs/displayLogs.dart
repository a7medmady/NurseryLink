import 'package:flutter/material.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/dailyLogs/activityLog.dart';

class DisplayLogs extends StatefulWidget {
  const DisplayLogs({super.key});

  @override
  State<DisplayLogs> createState() => _DisplayLogsState();
}

class _DisplayLogsState extends State<DisplayLogs> {
  final List<Map<String, dynamic>> activities = [
    {
      'name': 'Mariam Ali',
      'title': 'Ate full lunch',
      'subtitle': 'Chicken & Rice',
      'logType': 'Meals',
      'color': Colors.green.shade100,
      'date': '12:30 PM',
    },
    {
      'name': 'Omar Hassan',
      'title': 'Regular visit',
      'subtitle': 'No issues',
      'logType': 'Toilet',
      'color': Colors.purple.shade100,
      'date': '11:45 AM',
    },
    {
      'name': 'Yousef Mohamed',
      'title': 'Temp Check',
      'subtitle': '36.6°C — Normal',
      'logType': 'Health',
      'color': Colors.red.shade100,
      'date': '10:30 AM',
    },
    {
      'name': 'Lina Ahmed',
      'title': 'Ate half snack',
      'subtitle': 'Morning snack',
      'logType': 'Meals',
      'color': Colors.green.shade100,
      'date': '09:15 AM',
    },
    {
      'name': 'Sara Mostafa',
      'title': 'Regular visit',
      'subtitle': 'No issues',
      'logType': 'Toilet',
      'color': Colors.purple.shade100,
      'date': '08:50 AM',
    },
    {
      'name': 'Mariam Ali',
      'title': 'Temp Check',
      'subtitle': '36.4°C — Normal',
      'logType': 'Health',
      'color': const Color.fromARGB(255, 233, 177, 183),
      'date': '08:20 AM',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: const Divider(
          color: Colors.grey,
          thickness: 1,
          indent: 20,
          endIndent: 20,
        ),
      ),
      itemCount: activities.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final activity = activities[index];
        return Activity(
          title: activity['title'],
          subtitle: activity['subtitle'],
          name: activity['name'],
          logType: activity['logType'],
          date: activity['date'],
          color: activity['color'],
        );
      },
    );
  }
}
