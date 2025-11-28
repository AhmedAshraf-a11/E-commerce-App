import 'package:ecommerce_app/styling/app_assets.dart';
import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:ecommerce_app/widgets/account_item.dart';
import 'package:ecommerce_app/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Account"),
        centerTitle: true,
        leading: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AccountItem(imagePath: AppAssets.ordersIcon, title: "My Orders"),
            Divider(thickness: 7.sp, color: Colors.grey),
            AccountItem(imagePath: AppAssets.detailsIcon, title: "My Details"),
            Divider(indent: 30.sp, endIndent: 30.sp),
            AccountItem(
              imagePath: AppAssets.addressIcon,
              title: "Address",
              onTap: () {},
            ),
            Divider(indent: 30.sp, endIndent: 30.sp),
            AccountItem(imagePath: AppAssets.faqsIcon, title: "FAQs"),
            Divider(indent: 30.sp, endIndent: 30.sp),
            AccountItem(imagePath: AppAssets.helpIcon, title: "Help Center"),
            Divider(thickness: 5.sp, color: Colors.grey),
            InkWell(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    SizedBox(
                      width: 25.w,
                      height: 25.h,
                      child: Image.asset(AppAssets.logoutIcon),
                    ),
                    SizedBox(width: 16.w),
                    Text("Logout", style: AppStyles.black16w500Style),
                  ],
                ),
              ),
              onTap: () {
                showLogoutDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  showLogoutDialog(BuildContext parentContext) {
    showDialog(
      context: parentContext,
      builder: (context) {
        return SizedBox(
          width: 400.w,
          height: 400.h,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Dialog(
              surfaceTintColor: Colors.red,
              child: Column(
                children: [
                  Icon(Icons.warning_amber, color: Colors.red),
                  SizedBox(height: 12.h),
                  Text("Logout", style: AppStyles.primaryHeadLineStyle),
                  SizedBox(height: 8.h),
                  Text(
                    "Are you sure you want to logout?",
                    style: AppStyles.subtitleStyle,
                  ),
                  SizedBox(height: 15.h),
                  PrimaryButton(
                    buttonText: "Yes, Logout",
                    buttonColor: Colors.red,
                  ),
                  SizedBox(height: 10.h),
                  PrimaryButton(
                    buttonText: "No, Cancel",
                    buttonColor: Colors.transparent,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
