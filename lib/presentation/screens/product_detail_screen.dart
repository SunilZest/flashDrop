import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/app_colors.dart';
import '../../domain/providers/flash_drop_provider.dart';
import '../widgets/price_widget.dart';
import '../widgets/hold_to_buy_button.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final priceAsync = ref.watch(priceProvider);
    final lockedPrice = ref.watch(lockedPriceProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          "Luxury Flash Drop",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: 0.5, color: Colors.white),
        ),
        backgroundColor: AppColors.appBarTitle,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 🟡 PRODUCT CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.08), offset: const Offset(0, 4))],
              ),
              child: Column(
                children: [
                  /// 🕒 ROLEX IMAGE
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      children: [
                        /// ⌚ Watch Icon
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.watch, color: Colors.white, size: 28),
                        ),

                        const SizedBox(width: 12),

                        /// 🏷️ Watch Details
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text("Rolex Watch", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Text("Luxury Collection", style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  Divider(),

                  /// 💰 PRICE SECTION
                  priceAsync.when(
                    data: (data) {
                      final displayPrice = lockedPrice ?? data.price;

                      return Column(
                        children: [
                          PriceWidget(price: displayPrice),

                          const SizedBox(height: 8),

                          /// 🔒 LOCK TEXT
                          if (lockedPrice != null)
                            Text(
                              "Locked at ₹${lockedPrice.toStringAsFixed(0)} 🔒",
                              style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                            ),
                        ],
                      );
                    },
                    loading: () => const CircularProgressIndicator(),
                    error: (e, _) => Text(e.toString()),
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// 🎯 HOLD BUTTON
            HoldToBuyButton(
              onSuccess: () {
                final current = ref.read(priceProvider).value;

                if (current != null) {
                  ref.read(lockedPriceProvider.notifier).state = current.price;
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
