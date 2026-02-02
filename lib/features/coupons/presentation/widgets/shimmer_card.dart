import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

class ShimmerCard extends StatelessWidget {
  const ShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: ColorConstant.cardBackgroundColor,
      highlightColor: ColorConstant.priceBackgroundColor.withValues(alpha: 0.3),
      child: Container(
        height: 150.h,
        decoration: BoxDecoration(color: ColorConstant.cardBackgroundColor),
      ),
    );
  }
}
