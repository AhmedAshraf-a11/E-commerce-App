import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';

showAnimatedSnackDialog(
  BuildContext context, {
  String? message,
  AnimatedSnackBarType? type,
}) {
  AnimatedSnackBar.material(
    message ?? 'This a snackbar with info type',
    type: type ?? AnimatedSnackBarType.info,
    mobileSnackBarPosition:
        MobileSnackBarPosition.bottom, // Position of snackbar on mobile devices
    desktopSnackBarPosition: DesktopSnackBarPosition
        .topRight, // Position of snackbar on desktop devices
  ).show(context);
}
