import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

class SpacezPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double? width;
  final Color backgroundColor;
  final Color foregroundColor;

  const SpacezPrimaryButton({
    this.backgroundColor = ColorConstant.priceBackgroundColor,
    this.foregroundColor = ColorConstant.whiteColor,
    super.key,
    required this.text,
    required this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 140.w,
      height: 48.h,
      child: ElevatedButton(
        onPressed: onTap,

        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: backgroundColor, width: 1.w),
          ),
          elevation: 0,
        ),
        child: Text(
          text,
          style: GoogleFonts.lexendDeca(
            height: 24 / 16,
            letterSpacing: 0.sp,
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
