class CartItem {
  const CartItem({
    required this.name,
    required this.emoji,
    required this.weight,
    required this.price,
    this.oldPrice,
    this.quantity = 1,
  });

  final String name;

  /// Placeholder for the product image until real assets are added.
  final String emoji;
  final String weight;
  final double price;
  final double? oldPrice;
  final int quantity;
}

class DummyCart {
  DummyCart._();

  static const List<CartItem> items = [
    CartItem(name: 'Broccoli', emoji: '🥦', weight: '500 g', price: 62, oldPrice: 75),
    CartItem(name: 'Tomato', emoji: '🍅', weight: '1 kg', price: 38),
    CartItem(name: 'Spinach', emoji: '🥬', weight: '250 g', price: 24),
    CartItem(name: 'Carrot', emoji: '🥕', weight: '500 g', price: 35, oldPrice: 44),
    CartItem(name: 'Capsicum', emoji: '🫑', weight: '500 g', price: 52),
  ];

  // Dummy price breakdown until real cart math lands.
  static const double subtotal = 211;
  static const double discount = 30;
  static const double deliveryFee = 25;
  static const double platformFee = 5;
  static const double gst = 8;
  static const double total =
      subtotal - discount + deliveryFee + platformFee + gst;

  /// Coupon discount plus strikethrough price differences.
  static const double totalSavings = 52;
}
