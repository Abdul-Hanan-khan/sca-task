
import 'package:flutter/material.dart';

class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice; // for crossed-out discount price
  final String category;
  final String restaurant;
  final String restaurantId;
  final IconData icon;
  final Color cardColor;
  final String? badge; // e.g. "Best Seller", "New", "20% off"

  const ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.category,
    required this.restaurant,
    required this.restaurantId,
    required this.icon,
    required this.cardColor,
    this.badge,
  });
}