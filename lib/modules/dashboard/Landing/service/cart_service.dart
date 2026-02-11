import 'package:word_up/modules/dashboard/cart/model/cart_item_model.dart';
import 'package:word_up/modules/dashboard/cart/service/cart_local_storage.dart';
import 'package:word_up/modules/dashboard/order/model/order_model.dart';

abstract class CartInterface {
  Future<List<CartItemModel>> getCart();
  Future<bool> saveCart(List<CartItemModel> cartItems);
  Future<String?> getAppliedCoupon();
  Future<double> getDiscountAmount();
  Future<double> getDiscountPercentage();
  Future<bool> getIsFreeDelivery();
  Future<bool> saveCouponData({
    required String couponCode,
    required double discountAmount,
    required double discountPercentage,
    required bool isFreeDelivery,
  });
  Future<bool> clearCouponData();
  Future<bool> clearCart();
  Future<bool> saveOrder(OrderModel order);
  Future<List<OrderModel>> getOrderHistory();
  Future<OrderModel?> getOrderById(String orderId);
  Future<bool> updateOrderStatus(String orderId, OrderStatus status);
  Future<List<OrderModel>> getPendingOrders();
  Future<List<OrderModel>> getCompletedOrders();
}

class CartService extends CartInterface {
  final CartLocalStorage _localStorage = CartLocalStorage();

  @override
  Future<List<CartItemModel>> getCart() => _localStorage.getCart();

  @override
  Future<bool> saveCart(List<CartItemModel> cartItems) =>
      _localStorage.saveCart(cartItems);

  @override
  Future<String?> getAppliedCoupon() => _localStorage.getAppliedCoupon();

  @override
  Future<double> getDiscountAmount() => _localStorage.getDiscountAmount();

  @override
  Future<double> getDiscountPercentage() =>
      _localStorage.getDiscountPercentage();

  @override
  Future<bool> getIsFreeDelivery() => _localStorage.getIsFreeDelivery();

  @override
  Future<bool> saveCouponData({
    required String couponCode,
    required double discountAmount,
    required double discountPercentage,
    required bool isFreeDelivery,
  }) =>
      _localStorage.saveCouponData(
        couponCode: couponCode,
        discountAmount: discountAmount,
        discountPercentage: discountPercentage,
        isFreeDelivery: isFreeDelivery,
      );

  @override
  Future<bool> clearCouponData() => _localStorage.clearCouponData();

  @override
  Future<bool> clearCart() => _localStorage.clearCart();

  @override
  Future<bool> saveOrder(OrderModel order) => _localStorage.saveOrder(order);

  @override
  Future<List<OrderModel>> getOrderHistory() =>
      _localStorage.getOrderHistory();

  @override
  Future<OrderModel?> getOrderById(String orderId) =>
      _localStorage.getOrderById(orderId);

  @override
  Future<bool> updateOrderStatus(String orderId, OrderStatus status) =>
      _localStorage.updateOrderStatus(orderId, status);

  @override
  Future<List<OrderModel>> getPendingOrders() =>
      _localStorage.getPendingOrders();

  @override
  Future<List<OrderModel>> getCompletedOrders() =>
      _localStorage.getCompletedOrders();
}
