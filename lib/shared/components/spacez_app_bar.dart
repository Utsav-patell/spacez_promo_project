import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:spacez_promo_project/shared/constant/assets_constant.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

class SpacezAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SpacezAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: ColorConstant.whiteColor,
      toolbarHeight: 80.h,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: ColorConstant.whiteColor,
      iconTheme: const IconThemeData(color: ColorConstant.primaryColor),
      centerTitle: false,

      shape: Border(
        bottom: BorderSide(color: ColorConstant.borderColors, width: 1),
      ),
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(width: 10.w),
          Image.asset(AssetsConstant.spacezLogo, height: 24.sp, width: 24.sp),
          SizedBox(width: 10.w),
          Image.asset(
            AssetsConstant.spacezText,
            fit: BoxFit.contain,
            height: 20.h,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}
