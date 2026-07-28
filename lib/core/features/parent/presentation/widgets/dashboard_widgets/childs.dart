import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Childs extends StatelessWidget {
  final List<String> names;
  final Function(int index) onTap;
  final int selectedIndex;
  const Childs({
    super.key,
    required this.names,
    required this.onTap,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.white,
      ),

      child: Wrap(
        spacing: 8.w,
        runSpacing: 8.h,
        children: List.generate(
          names.length,
          (index) => GestureDetector(
            onTap: () => onTap(index),
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                color: selectedIndex == index
                    ? AppColors.primay
                    : AppColors.white,
              ),
              child: Text(
                names[index],
                style: TextStyle(
                  fontSize: AppFonts.small,
                  fontWeight: FontWeight.w400,
                  color: selectedIndex == index
                      ? AppColors.white
                      : AppColors.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
