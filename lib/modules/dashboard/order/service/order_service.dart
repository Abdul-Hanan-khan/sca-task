import 'package:word_up/modules/dashboard/cart/service/cart_local_storage.dart';
import 'package:word_up/modules/dashboard/order/model/order_model.dart';

abstract class OrderInterface {
  Future<List<OrderModel>> getOrderHistory();
  Future<bool> updateOrderStatus(String orderId, OrderStatus status);
}

class OrderService extends OrderInterface {
  final CartLocalStorage _localStorage = CartLocalStorage();

  @override
  Future<List<OrderModel>> getOrderHistory() =>
      _localStorage.getOrderHistory();

  @override
  Future<bool> updateOrderStatus(String orderId, OrderStatus status) =>
      _localStorage.updateOrderStatus(orderId, status);
}
