import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

class ToastUtils {
  static void _showBaseToast({
    required String message,
    Color backgroundColor = Colors.black87,
    Color textColor = Colors.white,
    int durationSeconds = 2,
    ToastGravity gravity = ToastGravity.TOP,
  }) {
    Fluttertoast.cancel();
    Fluttertoast.showToast(
      msg: message,
      toastLength:
          durationSeconds <= 2 ? Toast.LENGTH_SHORT : Toast.LENGTH_LONG,
      gravity: gravity,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: 16.0,
    );
  }

  // Generic toast
  static void showToast({
    required String message,
    Color backgroundColor = Colors.black87,
    Color textColor = Colors.white,
    int durationSeconds = 2,
    bool showAtTop = true,
  }) {
    _showBaseToast(
      message: message,
      backgroundColor: backgroundColor,
      textColor: textColor,
      durationSeconds: durationSeconds,
      gravity: showAtTop ? ToastGravity.TOP : ToastGravity.BOTTOM,
    );
  }

  // Success toast
  static void showSuccessToast({
    required String message,
    int durationSeconds = 2,
    bool showAtTop = true,
  }) {
    _showBaseToast(
      message: message,
      backgroundColor: ColorConstant.priceBackgroundColor,
      textColor: Colors.white,
      durationSeconds: durationSeconds,
      gravity: showAtTop ? ToastGravity.TOP : ToastGravity.BOTTOM,
    );
  }

  // Error toast
  static void showErrorToast({
    required String message,
    int durationSeconds = 2,
    bool showAtTop = true,
  }) {
    _showBaseToast(
      message: message,
      backgroundColor: ColorConstant.discountRedColor,
      textColor: Colors.white,
      durationSeconds: durationSeconds,
      gravity: showAtTop ? ToastGravity.TOP : ToastGravity.BOTTOM,
    );
  }

  // Info toast
  static void showInfoToast({
    required String message,
    int durationSeconds = 2,
    bool showAtTop = true,
  }) {
    _showBaseToast(
      message: message,
      backgroundColor: Colors.blue[600]!,
      textColor: Colors.white,
      durationSeconds: durationSeconds,
      gravity: showAtTop ? ToastGravity.TOP : ToastGravity.BOTTOM,
    );
  }

  // Warning toast
  static void showWarningToast({
    required String message,
    int durationSeconds = 2,
    bool showAtTop = true,
  }) {
    _showBaseToast(
      message: message,
      backgroundColor: Colors.orange[800]!,
      textColor: Colors.white,
      durationSeconds: durationSeconds,
      gravity: showAtTop ? ToastGravity.TOP : ToastGravity.BOTTOM,
    );
  }
}
