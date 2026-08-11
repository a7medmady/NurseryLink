import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/log_widgets/activityItem.dart';

class TimeLine extends StatelessWidget {
  const TimeLine({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> logs = [
      {
        'typeLog': 'Breakfast',
        'description':
            'Leo had oatmeal with fresh berries today. Ate some but seemed more interested in his water cup than the fruit.',
        'teacher': 'by Ms. Sarah',
        'time': '8:30 AM',
        'color': Colors.deepPurple,
        'backgroundColor': Colors.deepPurple.shade100,
        'icon': Icons.restaurant,
      },
      {
        'typeLog': 'Toilet',
        'description': 'Routine check-in',
        'teacher': 'Pee',
        'time': '10:00 AM',
        'color': const Color(0xFF8A6A00),
        'backgroundColor': Colors.amber.shade100,
        'icon': Icons.wc,
      },
      {
        'typeLog': 'Lunch',
        'description':
            'Roast chicken with mashed sweet potatoes and peas. Ate all of it! He really enjoyed the chicken today.',
        'teacher': 'by Mr. James',
        'time': '12:30 PM',
        'color': Colors.deepPurple,
        'backgroundColor': Colors.deepPurple.shade100,
        'icon': Icons.restaurant,
      },
      {
        'typeLog': 'Nap Time',
        'description':
            'Fell asleep quickly with his favorite bear. Woke up refreshed.',
        'teacher': '1 hour',
        'time': '2:00 PM',
        'color': const Color(0xFF0B7A43),
        'backgroundColor': Colors.green.shade100,
        'icon': Icons.nightlight_round,
      },
    ];
    return ListView.separated(
      separatorBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
        child: Divider(
          thickness: 1,
          color: Colors.grey,
          indent: 50.w,
          endIndent: 20.w,
        ),
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: logs.length,
      itemBuilder: (context, index) {
        final log = logs[index];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TimelineItem(icon: log['icon'], color: log['color']),

            SizedBox(width: 15.w),

            Expanded(
              child: ActivityItem(
                typeLog: log['typeLog'],
                description: log['description'],
                teacher: log['teacher'],
                time: log['time'],
                color: log['color'],
                backgroundColor: log['backgroundColor'],
              ),
            ),
          ],
        );
      },
    );
  }
}

// Timeline Item
class TimelineItem extends StatelessWidget {
  final IconData icon;
  final Color color;

  const TimelineItem({super.key, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 50.w,
      child: CircleAvatar(
        radius: 16.r,
        backgroundColor: color,
        child: Icon(icon, color: Colors.white, size: 18.sp),
      ),
    );
  }
}
