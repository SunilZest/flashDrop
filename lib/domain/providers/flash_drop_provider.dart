
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repository/flash_drop_repository.dart';
import '../../data/models/price_model.dart';

final repoProvider = Provider((ref) {
  final repo = FlashDropRepository();
  repo.start();
  ref.onDispose(() => repo.dispose());
  return repo;
});

final priceProvider = StreamProvider<PriceModel>((ref) {
  return ref.watch(repoProvider).stream;
});

/// 🔒 Locked Price (IMPORTANT)
final lockedPriceProvider = StateProvider<double?>((ref) => null);