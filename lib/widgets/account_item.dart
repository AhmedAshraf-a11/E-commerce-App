import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountItem extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onTap;
  const AccountItem({
    super.key,
    required this.imagePath,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.sp, vertical: 10.sp),
        child: Row(
          children: [
            SizedBox(width: 25.w, height: 25.h, child: Image.asset(imagePath)),
            SizedBox(width: 16.w),
            Text(title, style: AppStyles.black16w500Style),
            Spacer(),
            IconButton(onPressed: () {}, icon: Icon(Icons.arrow_forward)),
          ],
        ),
      ),
    );
  }
}
