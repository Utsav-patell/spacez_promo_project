import 'package:go_router/go_router.dart';
import 'package:spacez_promo_project/features/coupons/presentation/pages/promo_code_screen.dart';
import 'package:spacez_promo_project/shared/constant/route_constant.dart';

class AppRouter {
  GoRouter router = GoRouter(
    initialLocation: RouteConstants.couponScreen,
    routes: [
      GoRoute(
        path: RouteConstants.couponScreen,
        builder: (context, state) {
          return const PromoCodeScreen();
        },
      ),
    ],
  );
}
