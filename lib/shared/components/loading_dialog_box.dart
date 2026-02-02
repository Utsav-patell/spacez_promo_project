import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

Future<void> loadingDialogBox({
  required BuildContext context,
  bool barrierDismissible = false,
  String? message,
  Color? backgroundColor,
  Color? loaderColor,
}) {
  Size size = MediaQuery.of(context).size;
  return showGeneralDialog(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: 'Loading',
    barrierColor: Colors.black54, // Slight background dim
    transitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (context, anim1, anim2) {
      return const SizedBox.shrink();
    },
    transitionBuilder: (context, anim1, anim2, child) {
      return Material(
        color: Colors.transparent,
        child: FadeTransition(
          opacity: CurvedAnimation(parent: anim1, curve: Curves.easeOut),
          child: Center(
            child: Container(
              width: size.width * 0.3, // responsive width
              padding: EdgeInsets.all(20.sp),
              decoration: BoxDecoration(
                color: backgroundColor ?? Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10.r,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(
                    color: loaderColor ?? ColorConstant.primaryColor,
                    strokeWidth: 3,
                  ),
                  if (message != null) ...[
                    SizedBox(height: 16.h),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: "Poppins",
                        height: 1.5,
                        fontSize: 16.sp,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
