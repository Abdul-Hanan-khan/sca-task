class OrderModel {
  final String orderId;
  final String userId;
  final List<OrderItemModel> items;
  final double subtotal;
  final double deliveryFee;
  final double serviceFee;
  final double discount;
  final double total;
  final String? couponCode;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? deliveryAddress;
  final String? deliveryInstructions;
  final PaymentMethod paymentMethod;
  final String? transactionId;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.serviceFee,
    required this.discount,
    required this.total,
    this.couponCode,
    this.status = OrderStatus.pending,
    required this.createdAt,
    this.updatedAt,
    this.deliveryAddress,
    this.deliveryInstructions,
    this.paymentMethod = PaymentMethod.cashOnDelivery,
    this.transactionId,
  });

  // Convert OrderModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'userId': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'serviceFee': serviceFee,
      'discount': discount,
      'total': total,
      'couponCode': couponCode,
      'status': status.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'deliveryAddress': deliveryAddress,
      'deliveryInstructions': deliveryInstructions,
      'paymentMethod': paymentMethod.toString().split('.').last,
      'transactionId': transactionId,
    };
  }

  // Create OrderModel from JSON
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'] ?? '',
      userId: json['userId'] ?? '',
      items: (json['items'] as List? ?? [])
          .map((item) => OrderItemModel.fromJson(item))
          .toList(),
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      deliveryFee: (json['deliveryFee'] ?? 0).toDouble(),
      serviceFee: (json['serviceFee'] ?? 0).toDouble(),
      discount: (json['discount'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
      couponCode: json['couponCode'],
      status: _parseOrderStatus(json['status']),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      deliveryAddress: json['deliveryAddress'],
      deliveryInstructions: json['deliveryInstructions'],
      paymentMethod: _parsePaymentMethod(json['paymentMethod']),
      transactionId: json['transactionId'],
    );
  }

  // Parse order status from string
  static OrderStatus _parseOrderStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'pending':
        return OrderStatus.pending;
      case 'confirmed':
        return OrderStatus.confirmed;
      case 'preparing':
        return OrderStatus.preparing;
      case 'ready':
        return OrderStatus.ready;
      case 'outfordelivery':
        return OrderStatus.outForDelivery;
      case 'delivered':
        return OrderStatus.delivered;
      case 'cancelled':
        return OrderStatus.cancelled;
      default:
        return OrderStatus.pending;
    }
  }

  // Parse payment method from string
  static PaymentMethod _parsePaymentMethod(String? method) {
    switch (method?.toLowerCase()) {
      case 'cashondelivery':
        return PaymentMethod.cashOnDelivery;
      case 'card':
        return PaymentMethod.card;
      case 'wallet':
        return PaymentMethod.wallet;
      case 'upi':
        return PaymentMethod.upi;
      default:
        return PaymentMethod.cashOnDelivery;
    }
  }

  // Create a copy with modified fields
  OrderModel copyWith({
    String? orderId,
    String? userId,
    List<OrderItemModel>? items,
    double? subtotal,
    double? deliveryFee,
    double? serviceFee,
    double? discount,
    double? total,
    String? couponCode,
    OrderStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? deliveryAddress,
    String? deliveryInstructions,
    PaymentMethod? paymentMethod,
    String? transactionId,
  }) {
    return OrderModel(
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      serviceFee: serviceFee ?? this.serviceFee,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      couponCode: couponCode ?? this.couponCode,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryInstructions: deliveryInstructions ?? this.deliveryInstructions,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      transactionId: transactionId ?? this.transactionId,
    );
  }
}

// Order Item Model (item in an order)
class OrderItemModel {
  final String itemId;
  final String name;
  final String image;
  final double price;
  final int quantity;
  final String restaurant;
  final String restaurantId;
  final String category;
  final String? specialInstructions;

  OrderItemModel({
    required this.itemId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.restaurant,
    required this.restaurantId,
    required this.category,
    this.specialInstructions,
  });

  double get totalPrice => price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'itemId': itemId,
      'name': name,
      'image': image,
      'price': price,
      'quantity': quantity,
      'restaurant': restaurant,
      'restaurantId': restaurantId,
      'category': category,
      'specialInstructions': specialInstructions,
    };
  }

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      itemId: json['itemId'] ?? '',
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
      restaurant: json['restaurant'] ?? '',
      restaurantId: json['restaurantId'] ?? '',
      category: json['category'] ?? '',
      specialInstructions: json['specialInstructions'],
    );
  }
}

// Order Status Enum
enum OrderStatus {
  pending,
  confirmed,
  preparing,
  ready,
  outForDelivery,
  delivered,
  cancelled,
}

// Payment Method Enum
enum PaymentMethod {
  cashOnDelivery,
  card,
  wallet,
  upi,
}