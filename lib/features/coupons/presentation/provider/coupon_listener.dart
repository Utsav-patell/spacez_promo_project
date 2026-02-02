import 'package:flutter/material.dart';

import 'package:spacez_promo_project/features/coupons/application/coupons_state.dart';
import 'package:spacez_promo_project/shared/components/loading_dialog_box.dart';
import 'package:spacez_promo_project/shared/components/toast_utils.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

class CouponsListeners {
  static void handleStateChanges(
    CouponsState? previous,
    CouponsState next,
    BuildContext? context,
  ) {
    if (context == null) return;

    // Handle loading states
    _handleLoadingStates(context, previous, next);

    // Handle different status states
    switch (next.status) {
      case CouponsStatus.error:
        _handleError(next.message);
        break;
      case CouponsStatus.offersFetched:
        _handleOffersFetched(next);
        break;
      case CouponsStatus.promoValidated:
        _handlePromoValidated(next.message);
        break;
      case CouponsStatus.promoApplied:
        _handlePromoApplied(next);
        break;
      case CouponsStatus.promoRemoved:
        _handlePromoRemoved(next.message);
        break;
      default:
        break;
    }
  }

  static void _handleLoadingStates(
    BuildContext context,
    CouponsState? previous,
    CouponsState next,
  ) {
    if (_shouldShowLoading(previous?.status, next.status)) {
      loadingDialogBox(
        context: context,
        barrierDismissible: false,
        loaderColor: ColorConstant.priceBackgroundColor,
        message: _getLoadingMessage(next.status),
      );
    }

    if (_shouldHideLoading(previous?.status, next.status)) {
      if (Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    }
  }

  static bool _shouldShowLoading(
    CouponsStatus? previousStatus,
    CouponsStatus currentStatus,
  ) {
    return (previousStatus != CouponsStatus.loading &&
            previousStatus != CouponsStatus.validatingPromo) &&
        (currentStatus == CouponsStatus.loading ||
            currentStatus == CouponsStatus.validatingPromo);
  }

  static bool _shouldHideLoading(
    CouponsStatus? previousStatus,
    CouponsStatus currentStatus,
  ) {
    return (previousStatus == CouponsStatus.loading ||
            previousStatus == CouponsStatus.validatingPromo) &&
        (currentStatus != CouponsStatus.loading &&
            currentStatus != CouponsStatus.validatingPromo);
  }

  static String _getLoadingMessage(CouponsStatus status) {
    switch (status) {
      case CouponsStatus.loading:
        return "Please wait...";
      case CouponsStatus.validatingPromo:
        return "Validating promo code...";
      default:
        return "Please wait...";
    }
  }

  static void _handleError(String? message) {
    ToastUtils.showErrorToast(
      showAtTop: true,
      message: message ?? "Something went wrong",
    );
  }

  static void _handleOffersFetched(CouponsState state) {
    final offersCount = state.availableOffers?.length ?? 0;
    if (offersCount > 0) {
      ToastUtils.showSuccessToast(
        message: "$offersCount offers loaded successfully!",
      );
    }
  }

  static void _handlePromoValidated(String? message) {
    ToastUtils.showSuccessToast(message: message ?? "Promo code is valid!");
  }

  static void _handlePromoApplied(CouponsState state) {
    final discountAmount = state.appliedPromoResult?['discountAmount'];
    final promoCode = state.appliedPromo?.code;

    if (discountAmount != null && promoCode != null) {
      ToastUtils.showSuccessToast(
        message: "₹$discountAmount saved with $promoCode!",
      );
    } else {
      ToastUtils.showSuccessToast(
        message: state.message ?? "Promo code applied successfully!",
      );
    }
  }

  static void _handlePromoRemoved(String? message) {
    ToastUtils.showInfoToast(message: message ?? "Promo code removed");
  }
}
