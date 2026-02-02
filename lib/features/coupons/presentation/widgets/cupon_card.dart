import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_promo_project/features/coupons/data/models/promo_code_model.dart';
import 'package:spacez_promo_project/features/coupons/presentation/utils/helper/dashed_line_painter.dart';
import 'package:spacez_promo_project/shared/constant/assets_constant.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';
import 'package:spacez_promo_project/shared/helper/currency_formatter.dart';

class CuponCard extends StatelessWidget {
  final PromoCodeModel promo;
  final VoidCallback? onApply;

  const CuponCard({super.key, required this.promo, this.onApply});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 345.w,
      margin: EdgeInsets.only(top: 10.h),
      decoration: BoxDecoration(color: ColorConstant.cardBackgroundColor),

      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 68.w,
              decoration: BoxDecoration(
                color: ColorConstant.priceBackgroundColor,
              ),
              alignment: Alignment.center,
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  CurrencyFormatter.formatIndianCurrency(
                    promo.discountAmount.ceil(),
                  ),
                  style: GoogleFonts.lexendDeca(
                    color: ColorConstant.whiteColor,
                    fontSize: 32.sp,
                    height: 44 / 32,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.sp,
                  ),
                ),
              ),
            ),

            CustomPaint(
              size: const Size(1, double.infinity),
              painter: DashedLinePainter(),
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  top: 20.h,
                  right: 16.w,
                  left: 20.w,
                  bottom: 20.h,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          promo.code.toUpperCase(),
                          style: GoogleFonts.lexendDeca(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            height: 24 / 18,
                            letterSpacing: 0,
                            color: ColorConstant.cardTitleColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: onApply,
                          child: Row(
                            children: [
                              Image.asset(
                                AssetsConstant.couponIcon,
                                width: 16.w,
                                height: 16.h,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'Apply',
                                style: GoogleFonts.lexendDeca(
                                  color: ColorConstant.applyButtonColor,
                                  fontSize: 16.sp,
                                  height: 22 / 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      textAlign: TextAlign.left,
                      promo.description,
                      style: GoogleFonts.lexendDeca(
                        fontWeight: FontWeight.w300,
                        fontSize: 14.sp,
                        height: 20 / 14,
                        color: ColorConstant.readMoreButton,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color.fromRGBO(229, 230, 229, 1),
                    ),
                    SizedBox(height: 8.h),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Read more',
                        style: GoogleFonts.lexendDeca(
                          height: 20 / 14,
                          letterSpacing: 0,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[500],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
