import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:ecommerce_app/utils/image_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductItem extends StatelessWidget {
  final String title;
  final String price;
  final String image;
  final Function()? onTap;
  const ProductItem({
    super.key,
    required this.title,
    required this.price,
    this.onTap,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Hero(
                tag: "product$title",
                child: CachedNetworkImage(
                  width: 150.w,
                  height: 190.h,
                  fit: BoxFit.fill,
                  imageUrl: ImageUtils.getValidImageUrl(
                    image,
                    fallbackText: "Product Image",
                  ),
                  placeholder: (context, url) => Container(
                    width: 161.w,
                    height: 150.h,
                    color: Colors.grey[300],
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 161.w,
                    height: 150.h,
                    color: Colors.grey[300],
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              title,
              maxLines: 1,
              style: AppStyles.black16w500Style.copyWith(fontSize: 16.sp),
            ),
            Text(
              "\$ $price",
              style: AppStyles.subtitleStyle.copyWith(fontSize: 12.sp),
            ),
          ],
        ),
      ),
    );
  }
}
