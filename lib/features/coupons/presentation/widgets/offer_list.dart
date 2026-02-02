import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spacez_promo_project/features/coupons/application/coupons_state.dart';
import 'package:spacez_promo_project/features/coupons/presentation/provider/coupon_provider.dart';
import 'package:spacez_promo_project/features/coupons/presentation/widgets/cupon_card.dart';
import 'package:spacez_promo_project/features/coupons/presentation/widgets/shimmer_card.dart';

class OffersList extends ConsumerWidget {
  const OffersList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final couponsState = ref.watch(couponsNotifierProvider);
    final couponsNotifier = ref.read(couponsNotifierProvider.notifier);

    if (couponsState.status == CouponsStatus.loading &&
        couponsState.availableOffers == null) {
      return SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => Padding(
            padding: EdgeInsets.only(bottom: 16.h, top: 8.h),
            child: ShimmerCard(),
          ),
          childCount: 2, // Show 5 shimmer cards
        ),
      );
    }

    if (couponsState.status == CouponsStatus.error &&
        couponsState.availableOffers == null) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32.h),
            child: Column(
              children: [
                Text(
                  'Failed to load offers',
                  style: GoogleFonts.lexendDeca(fontSize: 16.sp),
                ),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: () => couponsNotifier.fetchAvailableOffers(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final mainOffers =
        couponsState.availableOffers
            ?.where((offer) => offer.cuponCategory == 'General')
            .toList() ??
        [];

    if (mainOffers.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32.h),
            child: Text(
              'No offers available',
              style: GoogleFonts.lexendDeca(fontSize: 16.sp),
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
            promo: mainOffers[index],
            onApply: () => _onApplyPromo(ref, mainOffers[index].code),
          ),
        );
      }, childCount: mainOffers.length),
    );
  }

  void _onApplyPromo(WidgetRef ref, String promoCode) {
    final notifier = ref.read(couponsNotifierProvider.notifier);
    // Apply promo with a sample booking amount of 1000
    notifier.applyPromoCode(promoCode: promoCode, bookingAmount: 1000.0);
  }
}
