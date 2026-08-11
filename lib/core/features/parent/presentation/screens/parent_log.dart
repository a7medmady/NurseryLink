import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/log_widgets/cardStudent.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/log_widgets/day.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/log_widgets/logInfo.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/log_widgets/timeline.dart';

class ParentLog extends StatelessWidget {
  const ParentLog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(18.w),
          child: Column(
            children: [
              // card
              Padding(
                padding: const EdgeInsets.only(top: 2.0, bottom: 8.0),
                child: CardStudent(name: 'Emily'),
              ),


              // day
              Padding(
                padding: const EdgeInsets.only(top: 2.0, bottom: 8.0),
                child: Day(),
              ),

              // Logs
              Padding(
                padding: const EdgeInsets.only(top: 2.0, bottom: 8.0),
                child: LogInfo(),
              ),

              // timeLine
              Padding(
                padding: const EdgeInsets.only(top: 2.0, bottom: 8.0),
                child: TimeLine(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
