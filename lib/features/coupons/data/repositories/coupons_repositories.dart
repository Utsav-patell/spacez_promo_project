import 'package:spacez_promo_project/features/coupons/data/datasource/coupons_datasource.dart';
import 'package:spacez_promo_project/features/coupons/data/models/promo_code_model.dart';

class CouponsRepository {
  final CouponsRemoteDatasource remote;

  CouponsRepository(this.remote);

  Future<List<PromoCodeModel>> getAvailableOffers() async {
    final promoCodes = await remote.fetchOffers();
    return promoCodes
        .map((promo) => PromoCodeModel.fromMap(promo.toMap()))
        .toList();
  }

  Future<Map<String, dynamic>> applyPromoCode({
    required String promoCode,
    required double bookingAmount,
  }) async {
    return await remote.applyPromoCode(
      promoCode: promoCode,
      bookingAmount: bookingAmount,
    );
  }

  Future<bool> validatePromoCode({
    required String promoCode,
    required double bookingAmount,
  }) async {
    return await remote.validatePromoCode(
      promoCode: promoCode,
      bookingAmount: bookingAmount,
    );
  }
}
