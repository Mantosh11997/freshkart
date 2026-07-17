import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartCountNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state = state + 1;
}

final cartCountProvider =
    NotifierProvider<CartCountNotifier, int>(CartCountNotifier.new);
