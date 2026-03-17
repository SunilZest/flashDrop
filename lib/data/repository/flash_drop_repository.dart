import 'dart:async';
import 'dart:math';
import '../models/price_model.dart';

class FlashDropRepository {
  final _controller = StreamController<PriceModel>();
  final _random = Random();

  Stream<PriceModel> get stream => _controller.stream;

  void start() {
    Timer.periodic(const Duration(milliseconds: 800), (_) {
      _controller.add(
        PriceModel(
          price: 50000 + _random.nextInt(1000).toDouble(),
          inventory: 500 - _random.nextInt(50),
        ),
      );
    });
  }

  void dispose() => _controller.close();
}
