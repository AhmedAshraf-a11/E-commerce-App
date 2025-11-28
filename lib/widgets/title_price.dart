import 'package:ecommerce_app/styling/app_styles.dart';
import 'package:flutter/material.dart';

class TitlePrice extends StatelessWidget {
  final String title;
  final String price;
  const TitlePrice({super.key, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: AppStyles.subtitleStyle),
        const Spacer(),
        Text(price, style: AppStyles.darkBlue15BoldStyle),
      ],
    );
  }
}

class TotalPrice extends StatelessWidget {
  final String title;
  final String price;
  const TotalPrice({super.key, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: AppStyles.darkBlue15BoldStyle),
        const Spacer(),
        Text(price, style: AppStyles.subtitleStyle),
      ],
    );
  }
}
