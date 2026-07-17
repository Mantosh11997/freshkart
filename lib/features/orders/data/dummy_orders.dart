import '../../checkout/data/dummy_checkout.dart';

enum OrderStatus {
  preparing('Preparing'),
  packed('Packed'),
  outForDelivery('Out for Delivery'),
  delivered('Delivered'),
  cancelled('Cancelled');

  const OrderStatus(this.label);

  final String label;
}

class OrderRecord {
  const OrderRecord({
    required this.id,
    required this.placedAt,
    required this.total,
    required this.status,
    required this.items,
  });

  final String id;
  final String placedAt;
  final double total;
  final OrderStatus status;
  final List<OrderLine> items;
}

class DummyOrders {
  DummyOrders._();

  static const List<OrderRecord> orders = [
    OrderRecord(
      id: '#FK102345',
      placedAt: 'Today, 10:24 AM',
      total: 219,
      status: OrderStatus.outForDelivery,
      items: [
        OrderLine(name: 'Broccoli', emoji: '🥦', weight: '500 g', price: 62),
        OrderLine(name: 'Tomato', emoji: '🍅', weight: '1 kg', price: 38),
        OrderLine(name: 'Spinach', emoji: '🥬', weight: '250 g', price: 24),
      ],
    ),
    OrderRecord(
      id: '#FK102338',
      placedAt: 'Today, 8:02 AM',
      total: 96,
      status: OrderStatus.preparing,
      items: [
        OrderLine(name: 'Cucumber', emoji: '🥒', weight: '500 g', price: 30),
        OrderLine(name: 'Corn', emoji: '🌽', weight: '2 pcs', price: 45),
      ],
    ),
    OrderRecord(
      id: '#FK102311',
      placedAt: '15 Jul, 6:10 PM',
      total: 142,
      status: OrderStatus.delivered,
      items: [
        OrderLine(name: 'Potato', emoji: '🥔', weight: '2 kg', price: 68),
        OrderLine(name: 'Onion', emoji: '🧅', weight: '1 kg', price: 42),
        OrderLine(name: 'Carrot', emoji: '🥕', weight: '500 g', price: 35),
      ],
    ),
    OrderRecord(
      id: '#FK102298',
      placedAt: '12 Jul, 11:40 AM',
      total: 89,
      status: OrderStatus.delivered,
      items: [
        OrderLine(name: 'Lettuce', emoji: '🥬', weight: '1 pc', price: 46),
        OrderLine(name: 'Lemon', emoji: '🍋', weight: '250 g', price: 28),
      ],
    ),
    OrderRecord(
      id: '#FK102250',
      placedAt: '8 Jul, 7:55 PM',
      total: 305,
      status: OrderStatus.cancelled,
      items: [
        OrderLine(name: 'Avocado', emoji: '🥑', weight: '2 pcs', price: 220),
        OrderLine(name: 'Mushroom', emoji: '🍄', weight: '200 g', price: 72),
      ],
    ),
  ];
}
