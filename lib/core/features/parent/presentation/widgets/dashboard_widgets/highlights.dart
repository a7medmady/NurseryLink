import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/dashboard_widgets/activity.dart';

class Highlights extends StatelessWidget {
  const Highlights({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> activityHighlights = [
      {
        'title': 'Last Meal',
        'subtitle': 'Lunch: Ate all',
        'comment': 'Great appetite!',
        'date': '12:30 PM',
        'color': const Color.fromARGB(255, 27, 98, 30),
        'backgroundColor': Colors.green.shade100,
        'icon': Icons.restaurant,
      },

      {
        'title': 'Last Toilet Visit',
        'subtitle': 'Potty Success',
        'comment': 'Building habits',
        'date': '11:45 AM',
        'color': const Color.fromARGB(255, 46, 18, 94),
        'backgroundColor': Colors.deepPurple.shade100,
        'icon': Icons.wc,
      },

      {
        'title': 'Latest Temp',
        'subtitle': '36.6°C',
        'comment': 'Perfectly healthy',
        'date': '09:15 AM',
        'color': Colors.black,
        'backgroundColor': Colors.amber.shade100,
        'icon': Icons.thermostat,
      },
    ];
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(
              Icons.electric_bolt_sharp,
              color: AppColors.primay,
              size: 30.sp,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Today\'s Highlights',
                style: TextStyle(
                  fontSize: AppFonts.medium,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ),
            ),
          ],
        ),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final activity = activityHighlights[index];
            return ActivityHighlight(
              title: activity['title'],
              subtitle: activity['subtitle'],
              comment: activity['comment'],
              date: activity['date'],
              color: activity['color'],
              backgroundColor: activity['backgroundColor'],
              icon: activity['icon'],
            );
          },
          separatorBuilder: (context, index) => Padding(
            padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
            child: const Divider(
              color: Colors.grey,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
          ),
          itemCount: activityHighlights.length,
        ),
      ],
    );
  }
}
