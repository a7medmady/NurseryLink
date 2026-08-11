import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';

class Note extends StatelessWidget {
  final String name;
  const Note({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.secondary.withValues(alpha: 0.4),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(
                  Icons.note_outlined,
                  color: AppColors.primay,
                  size: 30.sp,
                ),
              ),
              Text(
                'Note from Emily (Room Lead)',
                style: TextStyle(
                  fontSize: AppFonts.medium,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(8.0),
            margin: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: AppColors.white,
              border: Border(
                left: BorderSide(color: AppColors.primay, width: 4),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    'Hi Sarah, just wanted to let you know $name was particulary helpful during tidy-up time today. He\'s settling in so well with the older group!',
                    style: TextStyle(
                      fontSize: AppFonts.small,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Row(
                      children: [
                        Text(
                          'Sent at 3:45pm',
                          style: TextStyle(
                            fontSize: AppFonts.small,
                            fontWeight: FontWeight.w400,
                            color: AppColors.secondary,
                          ),
                        ),
                        Spacer(),
                        Text(
                          'Reply',
                          style: TextStyle(
                            fontSize: AppFonts.small,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primay,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
