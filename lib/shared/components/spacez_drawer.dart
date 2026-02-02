import 'package:flutter/material.dart';
import 'package:spacez_promo_project/shared/constant/color_constant.dart';

class SpacezDrawer extends StatelessWidget {
  const SpacezDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(backgroundColor: ColorConstant.cardBackgroundColor);
  }
}
