import 'package:ecommerce_app/features/home_screen/cubit/categories_cubit.dart';
import 'package:ecommerce_app/features/home_screen/cubit/products_cubit.dart';
import 'package:ecommerce_app/models/products_model.dart';
import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:ecommerce_app/styling/app_colors.dart';
import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:ecommerce_app/widgets/custom_category_item.dart';
import 'package:ecommerce_app/widgets/custom_text_field.dart';
import 'package:ecommerce_app/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCat = "All";
  @override
  void initState() {
    context.read<ProductsCubit>().fetchProducts();
    context.read<CategoriesCubit>().fetchCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          SizedBox(
            width: 335.w,
            child: Text('Discover', style: AppStyles.primaryHeadLineStyle),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              CustomTextField(hintText: "Search for clothes", width: 281.w),
              SizedBox(width: 8.w),
              Container(
                width: 52.w,
                height: 52.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.filter_alt, color: Colors.white),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 20),
            child: SizedBox(
              height: 40.h,
              child: BlocBuilder<CategoriesCubit, CategoriesState>(
                builder: (context, state) {
                  if (state is CategoriesLoaded) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      child: Row(
                        children: state.categories.map((cat) {
                          return CustomCategoryItem(
                            title: cat,
                            ontap: () {
                              setState(() {
                                selectedCat = cat;
                                if (selectedCat == "All") {
                                  context.read<ProductsCubit>().fetchProducts();
                                } else {
                                  context
                                      .read<ProductsCubit>()
                                      .fetchCategoryProducts(cat);
                                }
                              });
                            },
                            isSelected: selectedCat == cat,
                          );
                        }).toList(),
                      ),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),
            ),
          ),
          SizedBox(height: 16.h),
          BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) {
              if (state is ProductsLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is ProductsLoaded) {
                final List<ProductsModel> products = state.products;
                return Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primaryColor,
                    backgroundColor: Colors.white,
                    onRefresh: () async {
                      context.read<ProductsCubit>().fetchProducts();
                      selectedCat = "All";
                      setState(() {});
                    },
                    child: AnimationLimiter(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.sp,
                          mainAxisSpacing: 10.sp,
                          childAspectRatio: 0.65,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return AnimationConfiguration.staggeredList(
                            position: index,
                            duration: const Duration(milliseconds: 600),
                            child: SlideAnimation(
                              verticalOffset: 200.0,
                              child: FadeInAnimation(
                                child: ProductItem(
                                  title: products[index].title ?? "",
                                  price: products[index].price.toString(),
                                  image: products[index].image ?? "",
                                  onTap: () {
                                    context.pushNamed(
                                      AppRoutes.productDetails,
                                      extra: products[index],
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              } else {
                return Text("There is an error");
              }
            },
          ),
        ],
      ),
    );
  }
}
