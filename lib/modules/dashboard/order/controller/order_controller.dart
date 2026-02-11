import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:word_up/core/utills/enums.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:word_up/modules/dashboard/cart/controller/cart_controller.dart';
import 'package:word_up/modules/dashboard/cart/model/cart_item_model.dart';
import 'package:word_up/modules/dashboard/order/model/order_model.dart';
import 'package:word_up/modules/dashboard/order/service/order_service.dart';

class OrderController extends GetxController {
  OrderInterface service;
  late final SessionService _sessionService;

  OrderController({required this.service});

  // ── Reactive state ───────────────────────────────────────────────────────────
  final RxList<OrderModel> allOrders = <OrderModel>[].obs;
  final RxList<OrderModel> filteredOrders = <OrderModel>[].obs;
  final Rx<OrderFilter> selectedFilter = OrderFilter.all.obs;
  final RxBool isLoading = false.obs;
  final RxBool isUpdatingStatus = false.obs;

  // Tracks which orderId is being status-updated (for per-row loading state)
  final RxString updatingOrderId = ''.obs;

  // ── Getters ──────────────────────────────────────────────────────────────────

  bool get isAdmin {
    try {
      return _sessionService.user.userType.value == UserType.admin;
    } catch (_) {
      return false;
    }
  }

  String get currentUserId {
    try {
      return _sessionService.userId;
    } catch (_) {
      return '';
    }
  }

  // Available status transitions an admin can set
  List<OrderStatus> get availableStatuses => OrderStatus.values.toList();

  // Filter tabs shown in the UI — same for both roles
  List<OrderFilter> get filterTabs => OrderFilter.values.toList();

  // Count badge per filter tab
  int countForFilter(OrderFilter filter) {
    if (filter == OrderFilter.all) return allOrders.length;
    return allOrders
        .where((o) => _statusMatchesFilter(o.status, filter))
        .length;
  }

  // ── Lifecycle ────────────────────────────────────────────────────────────────

  @override
  void onInit() {
    super.onInit();
    _sessionService = Get.find<SessionService>();
    loadOrders();
  }

  // ── Data loading ─────────────────────────────────────────────────────────────

  Future<void> loadOrders() async {
    isLoading.value = true;
    try {
      final List<OrderModel> raw = await service.getOrderHistory();

      if (isAdmin) {
        // Admin sees every order
        allOrders.assignAll(raw);
      } else {
        // Customer sees only their own orders
         print("getting orders for order id $currentUserId");
        allOrders.assignAll(
          raw.where((o) => o.userId == currentUserId).toList(),
        );
      }

      _applyFilter();
    } catch (e) {
      _showError('Failed to load orders. Please try again.');
    } finally {
      isLoading.value = false;
    }
  }

  // ── Filtering ────────────────────────────────────────────────────────────────

  void changeFilter(OrderFilter filter) {
    selectedFilter.value = filter;
    _applyFilter();
  }

  void _applyFilter() {
    if (selectedFilter.value == OrderFilter.all) {
      filteredOrders.assignAll(allOrders);
    } else {
      filteredOrders.assignAll(
        allOrders
            .where((o) => _statusMatchesFilter(o.status, selectedFilter.value))
            .toList(),
      );
    }
  }

  bool _statusMatchesFilter(OrderStatus status, OrderFilter filter) {
    switch (filter) {
      case OrderFilter.all:
        return true;
      case OrderFilter.pending:
        return status == OrderStatus.pending;
      case OrderFilter.confirmed:
        return status == OrderStatus.confirmed;
      case OrderFilter.preparing:
        return status == OrderStatus.preparing;
      case OrderFilter.ready:
        return status == OrderStatus.ready;
      case OrderFilter.outForDelivery:
        return status == OrderStatus.outForDelivery;
      case OrderFilter.delivered:
        return status == OrderStatus.delivered;
      case OrderFilter.cancelled:
        return status == OrderStatus.cancelled;
    }
  }

  // ── Admin: Status update ──────────────────────────────────────────────────────

  Future<void> updateOrderStatus(
      String orderId, OrderStatus newStatus) async {
    if (!isAdmin) return; // Safety guard — only admins may call this

    updatingOrderId.value = orderId;
    isUpdatingStatus.value = true;

    try {
      await service.updateOrderStatus(orderId, newStatus);

      // Update in-memory list so UI reflects immediately
      final idx = allOrders.indexWhere((o) => o.orderId == orderId);
      if (idx != -1) {
        allOrders[idx] = allOrders[idx].copyWith(
          status: newStatus,
          updatedAt: DateTime.now(),
        );
        allOrders.refresh();
        _applyFilter();
      }

      Get.snackbar(
        'Status Updated',
        'Order status changed to ${_statusLabel(newStatus)}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF4CAF50),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      _showError('Failed to update order status.');
    } finally {
      isUpdatingStatus.value = false;
      updatingOrderId.value = '';
    }
  }

  // ── Customer: Cancel order ────────────────────────────────────────────────────

  Future<void> cancelOrder(String orderId) async {
    // Customers can only cancel pending/confirmed orders
    final order = allOrders.firstWhereOrNull((o) => o.orderId == orderId);
    if (order == null) return;

    if (order.status != OrderStatus.pending &&
        order.status != OrderStatus.confirmed) {
      Get.snackbar(
        'Cannot Cancel',
        'Only pending or confirmed orders can be cancelled.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE91E63),
        colorText: Colors.white,
      );
      return;
    }

    updatingOrderId.value = orderId;
    try {
      await service.updateOrderStatus(orderId, OrderStatus.cancelled);

      final idx = allOrders.indexWhere((o) => o.orderId == orderId);
      if (idx != -1) {
        allOrders[idx] = allOrders[idx].copyWith(
          status: OrderStatus.cancelled,
          updatedAt: DateTime.now(),
        );
        allOrders.refresh();
        _applyFilter();
      }

      Get.snackbar(
        'Order Cancelled',
        'Your order has been cancelled.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF4CAF50),
        colorText: Colors.white,
      );
    } catch (e) {
      _showError('Failed to cancel order.');
    } finally {
      updatingOrderId.value = '';
    }
  }

  // ── Re-order (customer) ───────────────────────────────────────────────────────

  Future<void> reOrder(OrderModel order) async {
    try {
      final CartController cartController = Get.find<CartController>();

      for (final item in order.items) {
        await cartController.addItem(
          CartItemModel(
            id: item.itemId,
            name: item.name,
            image: item.image,
            price: item.price,
            restaurant: item.restaurant,
            restaurantId: item.restaurantId,
            description: '',
            category: item.category,
            quantity: item.quantity,
          ),
        );
      }

      Get.snackbar(
        'Added to Cart',
        '${order.items.length} item(s) added to your cart.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF4CAF50),
        colorText: Colors.white,
      );
    } catch (e) {
      _showError('Failed to re-order.');
    }
  }

  // ── Helpers ───────────────────────────────────────────────────────────────────

  String _statusLabel(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:       return 'Pending';
      case OrderStatus.confirmed:     return 'Confirmed';
      case OrderStatus.preparing:     return 'Preparing';
      case OrderStatus.ready:         return 'Ready';
      case OrderStatus.outForDelivery:return 'Out for Delivery';
      case OrderStatus.delivered:     return 'Delivered';
      case OrderStatus.cancelled:     return 'Cancelled';
    }
  }

  Color statusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:        return const Color(0xFFFF9800);
      case OrderStatus.confirmed:      return const Color(0xFF2196F3);
      case OrderStatus.preparing:      return const Color(0xFF9C27B0);
      case OrderStatus.ready:          return const Color(0xFF00BCD4);
      case OrderStatus.outForDelivery: return const Color(0xFF3F51B5);
      case OrderStatus.delivered:      return const Color(0xFF4CAF50);
      case OrderStatus.cancelled:      return const Color(0xFFE91E63);
    }
  }

  IconData statusIcon(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:        return Icons.hourglass_top_rounded;
      case OrderStatus.confirmed:      return Icons.check_circle_outline;
      case OrderStatus.preparing:      return Icons.restaurant;
      case OrderStatus.ready:          return Icons.inventory_2_outlined;
      case OrderStatus.outForDelivery: return Icons.delivery_dining;
      case OrderStatus.delivered:      return Icons.verified_rounded;
      case OrderStatus.cancelled:      return Icons.cancel_outlined;
    }
  }

  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFE91E63),
      colorText: Colors.white,
    );
  }
}