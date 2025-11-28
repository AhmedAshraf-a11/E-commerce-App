import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/features/cart/cubit/cart_cubit.dart';
import 'package:ecommerce_app/models/products_model.dart';
import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:ecommerce_app/utils/animated_dialog.dart';
import 'package:ecommerce_app/utils/image_utils.dart';
import 'package:ecommerce_app/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProductScreen extends StatelessWidget {
  final ProductsModel product;
  const ProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Details"),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            GoRouter.of(context).pop();
          },
        ),
      ),
      body: Column(
        children: [
          // Main scrollable content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),
                    // Responsive image container
                    Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                        maxHeight: 368.h,
                        minHeight: 200.h,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Hero(
                          tag: "product${product.title}",
                          child: CachedNetworkImage(
                            imageUrl: ImageUtils.getValidImageUrl(
                              product.image,
                            ),
                            fit: BoxFit.fill,
                            placeholder: (context, url) => Container(
                              height: 200.h,
                              color: Colors.grey[300],
                              child: Center(child: CircularProgressIndicator()),
                            ),
                            errorWidget: (context, url, error) => Container(
                              height: 200.h,
                              color: Colors.grey[300],
                              child: Icon(
                                Icons.image_not_supported,
                                size: 50,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      product.title ?? "",
                      style: AppStyles.darkBlue15BoldStyle,
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.yellow),
                        SizedBox(width: 4.w),
                        RichText(
                          text: TextSpan(
                            text: "${product.rating!.rate}",
                            style: AppStyles.darkBlue15BoldStyle,
                            children: [
                              TextSpan(
                                text: " (${product.rating!.count} reviews)",
                                style: AppStyles.subtitleStyle,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      "${product.description}",
                      style: AppStyles.subtitleStyle,
                    ),
                    // Add bottom padding to ensure content doesn't get hidden behind the fixed bottom bar
                    SizedBox(height: 100.h),
                  ],
                ),
              ),
            ),
          ),
          // Fixed bottom price and button section
          Container(
            width: double.infinity,
            color: Colors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Divider(height: 1),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 16.h,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Price",
                              style: AppStyles.subtitleStyle.copyWith(
                                fontSize: 16.sp,
                              ),
                            ),
                            Text(
                              "\$ ${product.price}",
                              style: AppStyles.darkBlue15BoldStyle.copyWith(
                                fontSize: 24.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 20.w),
                      Expanded(
                        flex: 2,
                        child: BlocConsumer<CartCubit, CartState>(
                          listener: (context, state) {
                            if (state is SuccessAddingCart) {
                              showAnimatedSnackDialog(
                                context,
                                type: AnimatedSnackBarType.success,
                                message: "Item Added Successfully",
                              );
                            }
                          },
                          builder: (context, state) {
                            if (state is AddingToCart) {
                              return PrimaryButton(
                                height: 54.h,
                                isLoading: true,
                                onPress: () {
                                  context.read<CartCubit>().addCarts(
                                    product,
                                    1,
                                  );
                                },
                                buttonText: "Add To cart",
                              );
                            } else {
                              return PrimaryButton(
                                height: 54.h,
                                onPress: () {},
                                buttonText: "Add To cart",
                                icon: Icon(
                                  Icons.card_travel,
                                  color: Colors.white,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                // Add safe area padding for devices with bottom navigation
                SizedBox(height: MediaQuery.of(context).padding.bottom),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
