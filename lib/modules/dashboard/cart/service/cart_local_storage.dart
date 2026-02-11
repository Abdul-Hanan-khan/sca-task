import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:word_up/modules/dashboard/cart/model/cart_item_model.dart';
import 'package:word_up/modules/dashboard/order/model/order_model.dart';


class CartLocalStorage {
  static const String _cartKey = 'cart_items';
  static const String _orderHistoryKey = 'order_history';
  static const String _appliedCouponKey = 'applied_coupon';
  static const String _discountAmountKey = 'discount_amount';
  static const String _discountPercentageKey = 'discount_percentage';
  static const String _isFreeDeliveryKey = 'is_free_delivery';

  // Get SharedPreferences instance
  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  // ==================== CART OPERATIONS ====================

  // Save entire cart to local storage
  Future<bool> saveCart(List<CartItemModel> cartItems) async {
    try {
      final prefs = await _prefs;
      final cartJson = cartItems.map((item) => item.toJson()).toList();
      final cartString = jsonEncode(cartJson);
      return await prefs.setString(_cartKey, cartString);
    } catch (e) {
      print('Error saving cart: $e');
      return false;
    }
  }

  // Get cart from local storage
  Future<List<CartItemModel>> getCart() async {
    try {
      final prefs = await _prefs;
      final cartString = prefs.getString(_cartKey);

      if (cartString == null || cartString.isEmpty) {
        return [];
      }

      final List<dynamic> cartJson = jsonDecode(cartString);
      return cartJson.map((item) => CartItemModel.fromJson(item)).toList();
    } catch (e) {
      print('Error getting cart: $e');
      return [];
    }
  }

  // Add item to cart
  Future<bool> addItemToCart(CartItemModel item) async {
    try {
      final cartItems = await getCart();
      final existingIndex = cartItems.indexWhere((i) => i.id == item.id);

      if (existingIndex != -1) {
        // Item exists, increase quantity
        cartItems[existingIndex] = cartItems[existingIndex].copyWith(
          quantity: cartItems[existingIndex].quantity.value + item.quantity.value,
        );
      } else {
        // Add new item
        cartItems.add(item);
      }

      return await saveCart(cartItems);
    } catch (e) {
      print('Error adding item to cart: $e');
      return false;
    }
  }

  // Update item quantity in cart
  Future<bool> updateItemQuantity(String itemId, int quantity) async {
    try {
      final cartItems = await getCart();
      final index = cartItems.indexWhere((item) => item.id == itemId);

      if (index == -1) return false;

      if (quantity <= 0) {
        // Remove item if quantity is 0 or less
        return await removeItemFromCart(itemId);
      }

      cartItems[index] = cartItems[index].copyWith(quantity: quantity);
      return await saveCart(cartItems);
    } catch (e) {
      print('Error updating item quantity: $e');
      return false;
    }
  }

  // Remove item from cart
  Future<bool> removeItemFromCart(String itemId) async {
    try {
      final cartItems = await getCart();
      cartItems.removeWhere((item) => item.id == itemId);
      return await saveCart(cartItems);
    } catch (e) {
      print('Error removing item from cart: $e');
      return false;
    }
  }

  // Clear entire cart
  Future<bool> clearCart() async {
    try {
      final prefs = await _prefs;
      await prefs.remove(_cartKey);
      await clearCouponData();
      return true;
    } catch (e) {
      print('Error clearing cart: $e');
      return false;
    }
  }

  // Get cart item count
Future<int> getCartItemCount() async {
  try {
    final cartItems = await getCart();
    return cartItems.fold<int>(
      0,
      (int sum, item) => sum + item.quantity.value,
    );
  } catch (e) {
    print('Error getting cart item count: $e');
    return 0;
  }
}


  // Check if cart is empty
  Future<bool> isCartEmpty() async {
    try {
      final cartItems = await getCart();
      return cartItems.isEmpty;
    } catch (e) {
      print('Error checking if cart is empty: $e');
      return true;
    }
  }

  // ==================== COUPON OPERATIONS ====================

  // Save coupon data
  Future<bool> saveCouponData({
    required String couponCode,
    required double discountAmount,
    required double discountPercentage,
    required bool isFreeDelivery,
  }) async {
    try {
      final prefs = await _prefs;
      await prefs.setString(_appliedCouponKey, couponCode);
      await prefs.setDouble(_discountAmountKey, discountAmount);
      await prefs.setDouble(_discountPercentageKey, discountPercentage);
      await prefs.setBool(_isFreeDeliveryKey, isFreeDelivery);
      return true;
    } catch (e) {
      print('Error saving coupon data: $e');
      return false;
    }
  }

  // Get applied coupon
  Future<String?> getAppliedCoupon() async {
    try {
      final prefs = await _prefs;
      return prefs.getString(_appliedCouponKey);
    } catch (e) {
      print('Error getting applied coupon: $e');
      return null;
    }
  }

  // Get discount amount
  Future<double> getDiscountAmount() async {
    try {
      final prefs = await _prefs;
      return prefs.getDouble(_discountAmountKey) ?? 0.0;
    } catch (e) {
      print('Error getting discount amount: $e');
      return 0.0;
    }
  }

  // Get discount percentage
  Future<double> getDiscountPercentage() async {
    try {
      final prefs = await _prefs;
      return prefs.getDouble(_discountPercentageKey) ?? 0.0;
    } catch (e) {
      print('Error getting discount percentage: $e');
      return 0.0;
    }
  }

  // Get free delivery status
  Future<bool> getIsFreeDelivery() async {
    try {
      final prefs = await _prefs;
      return prefs.getBool(_isFreeDeliveryKey) ?? false;
    } catch (e) {
      print('Error getting free delivery status: $e');
      return false;
    }
  }

  // Clear coupon data
  Future<bool> clearCouponData() async {
    try {
      final prefs = await _prefs;
      await prefs.remove(_appliedCouponKey);
      await prefs.remove(_discountAmountKey);
      await prefs.remove(_discountPercentageKey);
      await prefs.remove(_isFreeDeliveryKey);
      return true;
    } catch (e) {
      print('Error clearing coupon data: $e');
      return false;
    }
  }

  // ==================== ORDER OPERATIONS ====================

  // Save order to history
  Future<bool> saveOrder(OrderModel order) async {
    try {
      final prefs = await _prefs;
      final orders = await getOrderHistory();
      orders.insert(0, order); // Add new order at the beginning

      final ordersJson = orders.map((order) => order.toJson()).toList();
      final ordersString = jsonEncode(ordersJson);

      return await prefs.setString(_orderHistoryKey, ordersString);
    } catch (e) {
      print('Error saving order: $e');
      return false;
    }
  }

  // Get order history
  Future<List<OrderModel>> getOrderHistory() async {
    try {
      final prefs = await _prefs;
      final ordersString = prefs.getString(_orderHistoryKey);

      if (ordersString == null || ordersString.isEmpty) {
        return [];
      }

      final List<dynamic> ordersJson = jsonDecode(ordersString);
      return ordersJson.map((order) => OrderModel.fromJson(order)).toList();
    } catch (e) {
      print('Error getting order history: $e');
      return [];
    }
  }

  // Get order by ID
  Future<OrderModel?> getOrderById(String orderId) async {
    try {
      final orders = await getOrderHistory();
      return orders.firstWhere(
        (order) => order.orderId == orderId,
        orElse: () => throw Exception('Order not found'),
      );
    } catch (e) {
      print('Error getting order by ID: $e');
      return null;
    }
  }

  // Update order status
  Future<bool> updateOrderStatus(String orderId, OrderStatus status) async {
    try {
      final orders = await getOrderHistory();
      final index = orders.indexWhere((order) => order.orderId == orderId);

      if (index == -1) return false;

      orders[index] = orders[index].copyWith(
        status: status,
        updatedAt: DateTime.now(),
      );

      final ordersJson = orders.map((order) => order.toJson()).toList();
      final ordersString = jsonEncode(ordersJson);

      final prefs = await _prefs;
      return await prefs.setString(_orderHistoryKey, ordersString);
    } catch (e) {
      print('Error updating order status: $e');
      return false;
    }
  }

  // Delete order from history
  Future<bool> deleteOrder(String orderId) async {
    try {
      final orders = await getOrderHistory();
      orders.removeWhere((order) => order.orderId == orderId);

      final ordersJson = orders.map((order) => order.toJson()).toList();
      final ordersString = jsonEncode(ordersJson);

      final prefs = await _prefs;
      return await prefs.setString(_orderHistoryKey, ordersString);
    } catch (e) {
      print('Error deleting order: $e');
      return false;
    }
  }

  // Clear order history
  Future<bool> clearOrderHistory() async {
    try {
      final prefs = await _prefs;
      return await prefs.remove(_orderHistoryKey);
    } catch (e) {
      print('Error clearing order history: $e');
      return false;
    }
  }

  // Get pending orders
  Future<List<OrderModel>> getPendingOrders() async {
    try {
      final orders = await getOrderHistory();
      return orders
          .where((order) =>
              order.status == OrderStatus.pending ||
              order.status == OrderStatus.confirmed ||
              order.status == OrderStatus.preparing ||
              order.status == OrderStatus.ready ||
              order.status == OrderStatus.outForDelivery)
          .toList();
    } catch (e) {
      print('Error getting pending orders: $e');
      return [];
    }
  }

  // Get completed orders
  Future<List<OrderModel>> getCompletedOrders() async {
    try {
      final orders = await getOrderHistory();
      return orders
          .where((order) =>
              order.status == OrderStatus.delivered ||
              order.status == OrderStatus.cancelled)
          .toList();
    } catch (e) {
      print('Error getting completed orders: $e');
      return [];
    }
  }
}