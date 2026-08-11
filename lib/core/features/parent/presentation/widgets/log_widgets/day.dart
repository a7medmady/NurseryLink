import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as DatePicker;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Day extends StatefulWidget {
  const Day({super.key});

  @override
  State<Day> createState() => _DayState();
}

class _DayState extends State<Day> {
  DateTime selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    final bool isToday =
        selectedDate.year == DateTime.now().year &&
        selectedDate.month == DateTime.now().month &&
        selectedDate.day == DateTime.now().day;
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.secondary.withValues(alpha: 0.4),
      ),

      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () async {
                final date = await DatePicker.showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2025),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  setState(() {
                    selectedDate = date;
                  });
                }
              },
              icon: Icon(
                Icons.calendar_month,
                color: AppColors.primay,
                size: 30.sp,
              ),
            ),
          ),
          isToday
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Today',
                    style: TextStyle(
                      fontSize: AppFonts.medium,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                  ),
                )
              : SizedBox(width: 50.w),
          Text(
            DateFormat('dd MMM yyyy').format(selectedDate),
            style: TextStyle(
              fontSize: AppFonts.medium,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
