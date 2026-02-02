import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spacez_promo_project/features/coupons/data/models/payment_summary_model.dart';
import 'package:spacez_promo_project/features/coupons/presentation/pages/promo_code_body.dart';
import 'package:spacez_promo_project/features/coupons/presentation/widgets/promo_bottom_bar.dart';
import 'package:spacez_promo_project/shared/components/spacez_app_bar.dart';
import 'package:spacez_promo_project/shared/components/spacez_drawer.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

class PromoCodeScreen extends ConsumerWidget {
  const PromoCodeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorConstant.whiteColor,
        appBar: SpacezAppBar(),
        endDrawer: SpacezDrawer(),
        body: PromoCodeBody(),
        bottomNavigationBar: PromoBottomBar(
          onReserve: () {},
          summary: PaymentSummaryModel(
            totalAmount: 19500,
            payableAmount: 16000,
            nights: 2,
            guests: 8,
            dateRange: '24 Apr - 26 Apr',
          ),
        ),
      ),
    );
  }
}
