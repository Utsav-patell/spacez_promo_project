import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_promo_project/features/coupons/application/coupons_state.dart';
import 'package:spacez_promo_project/features/coupons/presentation/provider/coupon_provider.dart';
import 'package:spacez_promo_project/features/coupons/presentation/widgets/cupon_card.dart';
import 'package:spacez_promo_project/features/coupons/presentation/widgets/shimmer_card.dart';

class PaymentOffersList extends ConsumerWidget {
  const PaymentOffersList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final couponsState = ref.watch(couponsNotifierProvider);

    final paymentOffers =
        couponsState.availableOffers
            ?.where((offer) => offer.cuponCategory == 'Payment')
            .toList() ??
        [];

    final offersToShow = paymentOffers;
    if (couponsState.status == CouponsStatus.loading &&
        couponsState.availableOffers == null) {
      return SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => Padding(
            padding: EdgeInsets.only(bottom: 16.h, top: 8.h),
            child: ShimmerCard(),
          ),
          childCount: 3,
        ),
      );
    }
    if (offersToShow.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32.h),
            child: Text(
              'No payment offers available',
              style: GoogleFonts.lexendDeca(fontSize: 14.sp),
            ),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: CuponCard(
            promo: offersToShow[index],
            onApply: () => _onApplyPromo(ref, offersToShow[index].code),
          ),
        );
      }, childCount: offersToShow.length),
    );
  }

  void _onApplyPromo(WidgetRef ref, String promoCode) {
    final notifier = ref.read(couponsNotifierProvider.notifier);

    notifier.applyPromoCode(promoCode: promoCode, bookingAmount: 1000.0);
  }
}
