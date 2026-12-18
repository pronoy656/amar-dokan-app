class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.unit,
  });
  final String id;
  final String name;
  final double price;
  final int stock;
  final String unit;
  bool get isLowStock => stock <= 5;
}

class CustomerDue {
  const CustomerDue({
    required this.name,
    required this.phone,
    required this.due,
    required this.lastPurchase,
  });
  final String name;
  final String phone;
  final double due;
  final String lastPurchase;
}
