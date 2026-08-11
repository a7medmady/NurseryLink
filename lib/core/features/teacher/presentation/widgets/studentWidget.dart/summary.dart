import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/studentWidget.dart/summaryCard.dart';

class Summary extends StatelessWidget {
  const Summary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StudentCard(
              title: 'Ate all',
              subtitle: 'Morning Snack • Lunch',
              log: 'MEALS',
              color: Colors.green.shade700,
              backgroundColor:  Color.fromARGB(255, 226, 248, 215),
              icon: Icons.fastfood_sharp,
            ),
            SizedBox(height: 30.h),

            StudentCard(
              title: '1 time',
              subtitle: 'Last: 11:45 AM',
              log: 'TOILET',
              color: const Color(0xff6236E8),
              backgroundColor:  const Color.fromARGB(255, 203, 218, 243),
              icon: Icons.wc,
            ),
            SizedBox(height: 30.h),


            StudentCard(
              title: '36.6°C',
              subtitle: 'Normal • 10:30 AM',
              log: 'HEALTH',
              color: Colors.red.shade700,
              backgroundColor:  const Color(0xffFCE8E8),
              icon: Icons.thermostat,
            ),
      ],
    );
  }
}