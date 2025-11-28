import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:ecommerce_app/cubit/auth_cubit.dart';
import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:ecommerce_app/styling/app_colors.dart';
import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:ecommerce_app/utils/animated_dialog.dart';
import 'package:ecommerce_app/utils/service_locator.dart';
import 'package:ecommerce_app/utils/storage_helper.dart';
import 'package:ecommerce_app/widgets/custom_text_field.dart';
import 'package:ecommerce_app/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController username;
  late TextEditingController password;
  final formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    username = TextEditingController();
    password = TextEditingController();
    sl<StorageHelper>().getToken().then((value) {
      if (value != null && value.isNotEmpty) {
        context.pushNamed(AppRoutes.mainScreen);
      } else {}
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is ErrorAuthState) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.error,
              );
            } else if (state is SuccessAuthState) {
              showAnimatedSnackDialog(
                context,
                message: state.message,
                type: AnimatedSnackBarType.success,
              );
            }
          },
          builder: (context, state) {
            if (state is LoadingAuthState) {
              return Center(child: CircularProgressIndicator());
            } else {
              return Padding(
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
                          'Login To your Account',
                          style: AppStyles.primaryHeadLineStyle,
                        ),
                      ),
                      SizedBox(
                        width: 250.w,
                        child: Text(
                          'It’s great to see you again.',
                          style: AppStyles.subtitleStyle,
                        ),
                      ),
                      SizedBox(height: 28.h),
                      CustomTextField(
                        hintText: 'Enter your username',
                        controller: username,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Enter your username';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15.h),
                      CustomTextField(
                        hintText: 'Enter your Password',
                        isPassword: false,
                        suffixIcon: Icon(Icons.remove_red_eye),
                        controller: password,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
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
                            context.read<AuthCubit>().Login(
                              username: username.text,
                              password: password.text,
                            );
                            GoRouter.of(
                              context,
                            ).pushNamed(AppRoutes.mainScreen);
                          }
                        },
                        buttonText: 'Sign In',
                      ),
                      SizedBox(height: 30.h),
                      const Spacer(),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: "Don't have an account? ",
                            style: AppStyles.black16w500Style.copyWith(
                              color: AppColors.primaryColor,
                            ),
                            children: [
                              TextSpan(
                                text: 'Join',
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
              );
            }
          },
        ),
      ),
    );
  }
}
