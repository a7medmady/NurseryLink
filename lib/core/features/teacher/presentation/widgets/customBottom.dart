import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class CustomBottom extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTapped;
  const CustomBottom({
    super.key,
    required this.currentIndex,
    required this.onTapped,
  });

  final List<Map<String, dynamic>> items = const [
    {'icon': Icons.home, 'label': 'Home'},
    {'icon': Icons.face, 'label': 'Students'},
    {'icon': Icons.edit_calendar, 'label': 'Logs'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 15.w, right: 15.w, bottom: 15.h),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          return InkWell(
            onTap: () => onTapped(index),
            child: Container(
              padding: EdgeInsets.all(8.sp),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                color: currentIndex == index
                    ? AppColors.primay
                    : Colors.transparent,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    items[index]['icon'],
                    color: currentIndex == index
                        ? AppColors.white
                        : AppColors.primay,
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    items[index]['label'],
                    style: TextStyle(
                      fontSize: AppFonts.small,
                      color: currentIndex == index
                          ? AppColors.white
                          : AppColors.primay,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
