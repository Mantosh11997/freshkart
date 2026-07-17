class OrderLine {
  const OrderLine({
    required this.name,
    required this.emoji,
    required this.weight,
    required this.price,
    this.quantity = 1,
  });

  final String name;
  final String emoji;
  final String weight;
  final double price;
  final int quantity;
}

class DummyCheckout {
  DummyCheckout._();

  static const List<OrderLine> items = [
    OrderLine(name: 'Broccoli', emoji: '🥦', weight: '500 g', price: 62),
    OrderLine(name: 'Tomato', emoji: '🍅', weight: '1 kg', price: 38),
    OrderLine(name: 'Spinach', emoji: '🥬', weight: '250 g', price: 24),
  ];

  static const String addressLabel = 'Home';
  static const String address =
      '42, Green Residency, Sector 21, Gurugram, Haryana 122016';
  static const String eta = '15–20 minutes';

  // Dummy bill until real order math lands.
  static const double subtotal = 124;
  static const double discount = 20;
  static const double deliveryFee = 25;
  static const double platformFee = 5;
  static const double gst = 8;
  static const double grandTotal =
      subtotal - discount + deliveryFee + platformFee + gst;
}
