import 'package:get/get.dart';

class CartItemModel {
  final String id;
  final String name;
  final String image;
  final double price;
  final String restaurant;
  final String restaurantId;
  final String description;
  final String category;
  final RxInt quantity;

  CartItemModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.restaurant,
    required this.restaurantId,
    required this.description,
    required this.category,
    int quantity = 1,
  }) : quantity = quantity.obs;

  // Calculate total price
  double get totalPrice => price * quantity.value;

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
      'restaurant': restaurant,
      'restaurantId': restaurantId,
      'description': description,
      'category': category,
      'quantity': quantity.value, 
    };
  }

  // From JSON
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      restaurant: json['restaurant'] ?? '',
      restaurantId: json['restaurantId'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      quantity: json['quantity'] ?? 1,
    );
  }

  // CopyWith
  CartItemModel copyWith({
    String? id,
    String? name,
    String? image,
    double? price,
    String? restaurant,
    String? restaurantId,
    String? description,
    String? category,
    int? quantity,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
      restaurant: restaurant ?? this.restaurant,
      restaurantId: restaurantId ?? this.restaurantId,
      description: description ?? this.description,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity.value, 
    );
  }

  @override
  String toString() {
    return 'CartItemModel(id: $id, name: $name, quantity: ${quantity.value}, price: $price)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartItemModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
