import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:ecommerce_app/styling/app_colors.dart';
import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:ecommerce_app/widgets/custom_text_field.dart';
import 'package:ecommerce_app/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late TextEditingController emailController;
  late TextEditingController password;
  late TextEditingController confirmPassword;

  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    password = TextEditingController();
    confirmPassword = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 28.h),
                SizedBox(
                  width: 335.w,
                  child: Text(
                    'Create an Account',
                    style: AppStyles.primaryHeadLineStyle,
                  ),
                ),
                SizedBox(
                  width: 250.w,
                  child: Text(
                    'Let’s create your account.',
                    style: AppStyles.subtitleStyle,
                  ),
                ),
                SizedBox(height: 28.h),
                CustomTextField(
                  hintText: 'Enter your Email',
                  controller: emailController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Enter your Email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15.h),
                CustomTextField(
                  hintText: 'Enter your Password',
                  isPassword: true,
                  suffixIcon: Icon(Icons.remove_red_eye),
                  controller: password,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Enter your password';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 42.h),
                CustomTextField(
                  hintText: 'Confirm your Password',
                  isPassword: true,
                  suffixIcon: Icon(Icons.remove_red_eye),
                  controller: confirmPassword,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Confirm your password';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Forgot Password ?',
                    style: AppStyles.black16w500Style.copyWith(
                      color: Color(0xff6A707C),
                    ),
                  ),
                ),
                SizedBox(height: 15.h),
                PrimaryButton(
                  onPress: () {
                    if (formKey.currentState!.validate()) {
                      GoRouter.of(context).pushNamed(AppRoutes.mainScreen);
                    }
                  },
                  buttonText: 'Create Account',
                ),
                SizedBox(height: 22.h),
                const Spacer(),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: AppStyles.black16w500Style.copyWith(
                        color: AppColors.primaryColor,
                      ),
                      children: [
                        TextSpan(
                          text: 'Log In',
                          style: AppStyles.darkBlue15BoldStyle.copyWith(
                            color: Color(0xff202955),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 26.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
