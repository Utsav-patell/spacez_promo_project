import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_promo_project/features/coupons/application/coupons_state.dart';
import 'package:spacez_promo_project/features/coupons/presentation/provider/coupon_listener.dart';
import 'package:spacez_promo_project/features/coupons/presentation/provider/coupon_provider.dart';
import 'package:spacez_promo_project/features/coupons/presentation/widgets/offer_list.dart';
import 'package:spacez_promo_project/features/coupons/presentation/widgets/payment_offer_list.dart';
import 'package:spacez_promo_project/shared/components/page_specific_appbar.dart';

class PromoCodeBody extends ConsumerStatefulWidget {
  const PromoCodeBody({super.key});

  @override
  ConsumerState<PromoCodeBody> createState() => _PromoCodeBodyState();
}

class _PromoCodeBodyState extends ConsumerState<PromoCodeBody> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(couponsNotifierProvider.notifier).fetchAvailableOffers();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<CouponsState>(couponsNotifierProvider, (previous, next) {
      CouponsListeners.handleStateChanges(previous, next, context);
    });

    return CustomScrollView(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: PageSpecificAppbar(title: 'Coupons'),
        ),

        // Main Offers Section
        SliverPadding(
          padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 8.h),
          sliver: const OffersList(),
        ),

        // Payment Offers Header
        SliverPadding(
          padding: EdgeInsets.only(
            left: 24.w,
            right: 24.w,
            top: 48.h,
            bottom: 6.h,
          ),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Payment Offers:',
              style: GoogleFonts.lexendDeca(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                height: 22 / 16,
                letterSpacing: 0,
              ),
            ),
          ),
        ),

        // Payment Offers Section
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          sliver: const PaymentOffersList(),
        ),
      ],
    );
  }
}
