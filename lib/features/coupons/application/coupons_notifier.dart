import 'package:spacez_promo_project/features/coupons/application/coupons_state.dart';
import 'package:spacez_promo_project/features/coupons/data/repositories/coupons_repositories.dart';
import 'package:flutter_riverpod/legacy.dart';

class CouponsNotifier extends StateNotifier<CouponsState> {
  final CouponsRepository repository;

  CouponsNotifier(this.repository) : super(const CouponsState());

  Future<void> fetchAvailableOffers() async {
    state = state.copyWith(status: CouponsStatus.loading);
    try {
      final offers = await repository.getAvailableOffers();

      state = state.copyWith(
        status: CouponsStatus.offersFetched,
        availableOffers: offers,
        message: "Offers fetched successfully",
      );
    } catch (e) {
      state = state.copyWith(
        status: CouponsStatus.error,
        message: e.toString(),
      );
    }
  }

  Future<void> validatePromoCode({
    required String promoCode,
    required double bookingAmount,
  }) async {
    state = state.copyWith(status: CouponsStatus.validatingPromo);
    try {
      final isValid = await repository.validatePromoCode(
        promoCode: promoCode,
        bookingAmount: bookingAmount,
      );

      if (isValid) {
        state = state.copyWith(
          status: CouponsStatus.promoValidated,
          message: "Promo code is valid",
        );
      } else {
        state = state.copyWith(
          status: CouponsStatus.error,
          message: "Invalid promo code or booking amount too low",
        );
      }
    } catch (e) {
      state = state.copyWith(
        status: CouponsStatus.error,
        message: e.toString(),
      );
    }
  }

  Future<void> applyPromoCode({
    required String promoCode,
    required double bookingAmount,
  }) async {
    state = state.copyWith(status: CouponsStatus.loading);
    try {
      final result = await repository.applyPromoCode(
        promoCode: promoCode,
        bookingAmount: bookingAmount,
      );

      // Find the applied promo from available offers
      final appliedPromo = state.availableOffers?.firstWhere(
        (promo) => promo.code.toLowerCase() == promoCode.toLowerCase(),
      );

      state = state.copyWith(
        status: CouponsStatus.promoApplied,
        appliedPromo: appliedPromo,
        appliedPromoResult: result,
        message: result['message'] ?? "Promo code applied successfully",
      );
    } catch (e) {
      state = state.copyWith(
        status: CouponsStatus.error,
        message: e.toString(),
      );
    }
  }

  void removePromoCode() {
    state = state.copyWith(
      status: CouponsStatus.promoRemoved,
      appliedPromo: null,
      appliedPromoResult: null,
      message: "Promo code removed",
    );
  }

  void resetState() {
    state = const CouponsState();
  }
}
