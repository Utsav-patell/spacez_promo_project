import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:spacez_promo_project/features/coupons/application/coupons_notifier.dart';
import 'package:spacez_promo_project/features/coupons/application/coupons_state.dart';
import 'package:spacez_promo_project/features/coupons/data/datasource/coupons_datasource.dart';
import 'package:spacez_promo_project/features/coupons/data/repositories/coupons_repositories.dart';

/// Repository Provider
final couponsRepositoryProvider = Provider<CouponsRepository>((ref) {
  final remoteDatasource = CouponsRemoteDatasource();
  return CouponsRepository(remoteDatasource);
});

/// StateNotifier Provider
final couponsNotifierProvider =
    StateNotifierProvider.autoDispose<CouponsNotifier, CouponsState>((ref) {
      final repository = ref.read(couponsRepositoryProvider);
      return CouponsNotifier(repository);
    });
