import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nurserylink/core/constant/constant.dart';
import 'package:nurserylink/core/features/admin/data/models/admin_model.dart';

class ListAdmins extends StatelessWidget {
  final List<AdminModel> admins;
  const ListAdmins({super.key, required this.admins});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: admins.length,
      separatorBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
        child: const Divider(
          color: Colors.grey,
          thickness: .5,
          indent: 20,
          endIndent: 20,
        ),
      ),
      itemBuilder: (context, index) {
        final admin = admins[index];
        return AdminItem(
          adminName: admin.name,
          adminEmail: admin.email,
          createdAt: admin.createdAt,
        );
      },
    );
  }
}

class AdminItem extends StatelessWidget {
  final String adminName;
  final String adminEmail;
  final String createdAt;
  const AdminItem({
    super.key,
    required this.adminName,
    required this.adminEmail,
    required this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: AppColors.white,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () {
                  // ----------------
                },
                icon: const Icon(Icons.delete, color: Colors.red, size: 20),
              ),
            ],
          ),

          ListTile(
            leading: CircleAvatar(
              radius: 25.r,
              backgroundColor: AppColors.primay,
              // backgroundImage: const AssetImage('assets/images/avatar.png'),
            ),
            title: Text(
              adminName,
              style: TextStyle(
                fontSize: AppFonts.medium,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
            subtitle: Text(
              adminEmail,
              style: TextStyle(
                fontSize: AppFonts.small,
                fontWeight: FontWeight.w300,
                color: AppColors.secondary,
              ),
            ),

            trailing: SizedBox(
              width: 100.w,
              child: Text.rich(
                TextSpan(
                  text: 'Created by ',
                  style: TextStyle(
                    fontSize: AppFonts.small,
                    fontWeight: FontWeight.w400,
                    color: AppColors.secondary,
                  ),
                  children: [
                    TextSpan(
                      text: createdAt.substring(0, 10),
                      style: TextStyle(
                        fontSize: AppFonts.small,
                        fontWeight: FontWeight.w400,
                        color: AppColors.primay,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
