import 'package:spacez_promo_project/features/coupons/data/models/promo_code_model.dart';

enum CouponsStatus {
  initial,
  loading,
  offersFetched,
  validatingPromo,
  promoValidated,
  promoApplied,
  promoRemoved,
  error,
}

class CouponsState {
  final CouponsStatus status;
  final String? message;
  final List<PromoCodeModel>? availableOffers;
  final PromoCodeModel? appliedPromo;
  final Map<String, dynamic>? appliedPromoResult;

  const CouponsState({
    this.status = CouponsStatus.initial,
    this.message,
    this.availableOffers,
    this.appliedPromo,
    this.appliedPromoResult,
  });

  CouponsState copyWith({
    CouponsStatus? status,
    String? message,
    List<PromoCodeModel>? availableOffers,
    PromoCodeModel? appliedPromo,
    Map<String, dynamic>? appliedPromoResult,
  }) {
    return CouponsState(
      status: status ?? this.status,
      message: message ?? this.message,
      availableOffers: availableOffers ?? this.availableOffers,
      appliedPromo: appliedPromo ?? this.appliedPromo,
      appliedPromoResult: appliedPromoResult ?? this.appliedPromoResult,
    );
  }
}
