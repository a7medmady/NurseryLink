import 'package:flutter/material.dart';
import 'package:nurserylink/core/features/teacher/presentation/widgets/teacherWidget.dart/box.dart';

class Numbers extends StatelessWidget {
  const Numbers({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Box(
          text: 'Students',
          icon: Icons.people_rounded,
          color: const Color.fromARGB(210, 195, 144, 243),
          count: 24,
          subtext: 'View all→',
          onPress: () {},
          subColor: const Color.fromARGB(210, 218, 194, 239),
        ),

        Box(
          text: 'Today\'s Logs',
          icon: Icons.edit_calendar_outlined,
          color: const Color.fromARGB(210, 160, 240, 148),
          count: 18,
          subtext: 'View logs→',
          onPress: () {},
          subColor: const Color.fromARGB(210, 212, 240, 208),
        ),
      ],
    );
  }
}
