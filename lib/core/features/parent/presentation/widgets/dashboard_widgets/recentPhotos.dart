import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/parent/presentation/widgets/dashboard_widgets/logPhoto.dart';

class RecentPhotos extends StatelessWidget {
  const RecentPhotos({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> photos = [
      {
        'title': 'Morning Activity',
        'description':
            'The children enjoyed a fun morning activity where they played with different toys, explored their surroundings, and practiced sharing and interacting with their classmates.',
      },
      {
        'title': 'Outdoor Play',
        'description':
            'The children spent some time outdoors enjoying physical activities and playing together. They had a great time running, exploring, and developing their social skills through group play.',
      },
      {
        'title': 'Art & Creativity',
        'description':
            'The children participated in a creative art activity using colors and different materials. They enjoyed expressing their creativity while improving their focus and fine motor skills.',
      },
      {
        'title': 'Story Time',
        'description':
            'The children gathered together for an engaging story time session. They listened carefully to the story, interacted with the teacher, and enjoyed discussing the different characters and events.',
      },
      {
        'title': 'Learning Activity',
        'description':
            'The children participated in an educational activity designed to improve their learning and problem-solving skills through fun and interactive exercises suitable for their age group.',
      },
      {
        'title': 'Music & Movement',
        'description':
            'The children enjoyed a fun music and movement session where they danced, sang along to songs, and participated in different activities that encouraged movement and self-expression.',
      },
    ];
    return Padding(
      padding: EdgeInsets.only(top: 10.h, bottom: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Photos',
            style: TextStyle(
              fontSize: AppFonts.medium,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),

          // photos
          SizedBox(
            height: 350.h,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: photos.length,
              itemBuilder: (context, index) {
                final photo = photos[index];
                return Padding(
                  padding: EdgeInsets.only(top: 10.h, right: 10.w),
                  child: LogPhoto(
                    title: photo['title'],
                    description: photo['description'],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
