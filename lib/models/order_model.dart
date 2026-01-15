class Order {
  final int? id;
  final String name;
  final String car;
  final int days;
  final int total;
  final String createdAt;

  Order({
    this.id,
    required this.name,
    required this.car,
    required this.days,
    required this.total,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'car': car,
      'days': days,
      'total': total,
      'created_at': createdAt,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'],
      name: map['name'],
      car: map['car'],
      days: map['days'],
      total: map['total'],
      createdAt: map['created_at'],
    );
  }
}
