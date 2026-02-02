import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_promo_project/shared/constant/assets_constant.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

class PageSpecificAppbar extends SliverPersistentHeaderDelegate {
  final String title;
  PageSpecificAppbar({required this.title});
  static final double _headerHeight = 80.h;

  @override
  double get minExtent => _headerHeight;

  @override
  double get maxExtent => _headerHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      padding: EdgeInsets.only(left: 10.w, top: 10.h),
      height: _headerHeight,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 0.64),
        ),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 2),
            blurRadius: 4,
            spreadRadius: 0,
            color: Color(0xFF4B4E4B).withValues(alpha: 0.09),
          ),
          BoxShadow(
            offset: Offset(0, 7),
            blurRadius: 7,
            spreadRadius: 0,
            color: Color(0xFF4B4E4B).withValues(alpha: 0.05),
          ),
          BoxShadow(
            offset: Offset(0, 17),
            blurRadius: 10,
            spreadRadius: 0,
            color: Color(0xFF4B4E4B).withValues(alpha: 0.01),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: Image.asset(
              AssetsConstant.leftArrow,
              color: ColorConstant.cardTitleColor,
            ),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: GoogleFonts.lexendDeca(
              color: ColorConstant.cardTitleColor,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              height: 28 / 20,
              letterSpacing: -0.25,
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
