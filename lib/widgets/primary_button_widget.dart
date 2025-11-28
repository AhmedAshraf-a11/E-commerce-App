import 'package:ecommerce_app/styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryButton extends StatelessWidget {
  final String? buttonText;
  final Color? buttonColor;
  final Color? textColor;
  final void Function()? onPress;
  final double? width;
  final double? height;
  final double? borderRadius;
  final double? fontSize;
  final Widget? icon;
  final Widget? traillingIcon;
  final bool isLoading;
  const PrimaryButton({
    super.key,
    this.buttonText,
    this.buttonColor,
    this.borderRadius,
    this.height,
    this.width,
    this.textColor,
    this.onPress,
    this.fontSize,
    this.icon,
    this.traillingIcon,
    this.isLoading = false,
  });
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPress,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor ?? AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
        ),
        fixedSize: Size(width ?? 331.w, height ?? 56.h),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon != null ? icon! : SizedBox.shrink(),
          icon != null ? SizedBox(width: 8.w) : SizedBox.shrink(),
          isLoading
              ? SizedBox(
                  width: 30.sp,
                  height: 30.sp,
                  child: const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                )
              : Text(
                  buttonText ?? "",
                  style: TextStyle(
                    color: textColor ?? Colors.white,
                    fontSize: fontSize ?? 15.sp,
                  ),
                ),
          traillingIcon != null ? traillingIcon! : SizedBox.shrink(),
          traillingIcon != null ? SizedBox(width: 8.w) : SizedBox.shrink(),
        ],
      ),
    );
  }
}
