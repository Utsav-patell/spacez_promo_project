import 'package:spacez_promo_project/features/coupons/data/models/promo_code_model.dart';

class CouponsRemoteDatasource {
  // Mock data for demo purposes
  static final List<PromoCodeModel> _mockOffers = [
    PromoCodeModel(
      id: '1',
      code: 'LONGSTAY',
      discountAmount: 6900.0,
      description:
          '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
      isActive: true,
      cuponCategory: "General",
      expiryDate: DateTime.now().add(const Duration(days: 30)),
      minBookingAmount: 500.0,
    ),
    PromoCodeModel(
      id: '2',
      code: 'WEEKLYDEAL',
      discountAmount: 4500.0,
      description: '10% off when you book for 7 days or more.',
      isActive: true,
      expiryDate: DateTime.now().add(const Duration(days: 20)),
      minBookingAmount: 400.0,
    ),

    PromoCodeModel(
      id: '3',
      code: 'MONTHLYSAVE',
      discountAmount: 12000.0,
      description: '20% off when you book for 30 days or more.',
      isActive: true,
      expiryDate: DateTime.now().add(const Duration(days: 45)),
      minBookingAmount: 800.0,
      cuponCategory: "Payment",
    ),

    PromoCodeModel(
      id: '4',
      code: 'FAMILY25',
      discountAmount: 25.0,
      description:
          'Perfect for family getaways. Save ₹25 on bookings for 3+ guests.',
      isActive: true,
      expiryDate: DateTime.now().add(const Duration(days: 20)),
      minBookingAmount: 300.0,
      cuponCategory: "Payment",
    ),
    PromoCodeModel(
      id: '5',
      code: 'FIRSTSTAY',
      discountAmount: 2500.0,
      description: 'Flat discount for first-time bookings.',
      isActive: true,
      expiryDate: DateTime.now().add(const Duration(days: 60)),
      minBookingAmount: 200.0,
      cuponCategory: "Payment",
    ),
  ];

  Future<List<PromoCodeModel>> fetchOffers() async {
    await Future.delayed(const Duration(seconds: 2));

    return _mockOffers.where((offer) => offer.isActive).toList();
  }

  Future<Map<String, dynamic>> applyPromoCode({
    required String promoCode,
    required double bookingAmount,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final promo = _mockOffers.firstWhere(
      (offer) =>
          offer.code.toLowerCase() == promoCode.toLowerCase() && offer.isActive,
      orElse: () => throw Exception('Invalid or expired promo code'),
    );

    if (bookingAmount < promo.minBookingAmount) {
      throw Exception(
        'Minimum booking amount of ₹${promo.minBookingAmount} required',
      );
    }

    if (promo.expiryDate.isBefore(DateTime.now())) {
      throw Exception('Promo code has expired');
    }

    double discountAmount = promo.discountAmount;
    double finalAmount = bookingAmount - discountAmount;

    return {
      'success': true,
      'message': 'Promo code applied successfully',
      'promoCode': promo.code,
      'discountAmount': discountAmount,
      'originalAmount': bookingAmount,
      'finalAmount': finalAmount,
      'promoDetails': promo.toMap(),
    };
  }

  Future<bool> validatePromoCode({
    required String promoCode,
    required double bookingAmount,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    try {
      final promo = _mockOffers.firstWhere(
        (offer) =>
            offer.code.toLowerCase() == promoCode.toLowerCase() &&
            offer.isActive,
      );

      return bookingAmount >= promo.minBookingAmount &&
          promo.expiryDate.isAfter(DateTime.now());
    } catch (e) {
      return false;
    }
  }
}
