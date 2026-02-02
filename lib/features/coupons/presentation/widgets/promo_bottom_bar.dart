import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_promo_project/features/coupons/data/models/payment_summary_model.dart';
import 'package:spacez_promo_project/shared/components/spacez_primary_button.dart';
import 'package:spacez_promo_project/shared/constant/assets_constant.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';
import 'package:spacez_promo_project/shared/helper/currency_formatter.dart';

class PromoBottomBar extends StatelessWidget {
  final PaymentSummaryModel summary;
  final VoidCallback onReserve;

  const PromoBottomBar({
    super.key,
    required this.summary,
    required this.onReserve,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 8.h),
          color: ColorConstant.discountGreenColor,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                AssetsConstant.offerIcon,
                width: 20.w,
                height: 20.h,
                color: Colors.white,
              ),
              SizedBox(width: 6.w),
              Text(
                'Book now & Unlock exclusive rewards!',
                style: GoogleFonts.lexendDeca(
                  height: 20 / 14,
                  color: Colors.white,
                  fontSize: 14.sp,
                  letterSpacing: 0.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          decoration: BoxDecoration(color: Colors.white),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          // Strikethrough Original Price
                          Text(
                            CurrencyFormatter.formatIndianCurrency(
                              summary.totalAmount,
                            ),
                            style: GoogleFonts.figtree(
                              fontSize: 12.sp,
                              height: 18 / 12,
                              letterSpacing: 0,
                              fontWeight: FontWeight.w500,
                              color: ColorConstant.discountRedColor,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: ColorConstant.discountRedColor,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          // Payable Price
                          Text(
                            CurrencyFormatter.formatIndianCurrency(
                              summary.payableAmount,
                            ),
                            style: GoogleFonts.figtree(
                              fontSize: 18.sp,
                              height: 24 / 18,
                              letterSpacing: 0,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF333333),
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'for ${summary.nights} nights',
                            style: GoogleFonts.lexendDeca(
                              fontWeight: FontWeight.w300,
                              fontSize: 14.sp,
                              height: 20 / 14,
                              letterSpacing: 0,
                              color: ColorConstant.readMoreButton,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      // Date and Guests with Edit Icon
                      Row(
                        children: [
                          Text(
                            '${summary.dateRange} | ${summary.guests} guests',
                            style: GoogleFonts.lexendDeca(
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                              height: 18 / 12,
                              letterSpacing: 0,
                              color: ColorConstant.readMoreButton,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Image.asset(
                            AssetsConstant.editIcon,
                            width: 12.w,
                            height: 12.h,
                            color: ColorConstant.readMoreButton,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Right: Reserve Button
                SpacezPrimaryButton(
                  text: 'Reserve',
                  onTap: onReserve,
                  width: 120.w,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
