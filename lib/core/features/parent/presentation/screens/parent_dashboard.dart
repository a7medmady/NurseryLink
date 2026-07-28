import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/dashboard_widgets/childs.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/dashboard_widgets/event.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/dashboard_widgets/highlights.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/dashboard_widgets/note.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/dashboard_widgets/recentPhotos.dart';

class ParentDashboard extends StatefulWidget {
  const ParentDashboard({super.key});

  @override
  State<ParentDashboard> createState() => _ParentDashboardState();
}

class _ParentDashboardState extends State<ParentDashboard> {
  static List<String> names = ['Leo Thompson', 'Ahmed Mohamed', 'John Doe'];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, Sarah!',
              style: TextStyle(
                fontSize: AppFonts.large,
                fontWeight: FontWeight.w900,
                color: AppColors.black,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2.0, bottom: 8.0),
              child: Text(
                'Ready for an update on your child\'s progress?',
                style: TextStyle(
                  fontSize: AppFonts.small,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
              ),
            ),

            // childs
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Childs(
                names: names,
                selectedIndex: selectedIndex,
                onTap: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),
            ),

            // today's Highlights
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Highlights(),
            ),

            // recent photos
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: RecentPhotos(),
            ),

            // note
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Note(name: names[selectedIndex].split(' ')[0]),
            ),

            // event
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
              child: Event(),
            ),
          ],
        ),
      ),
    );
  }
}
