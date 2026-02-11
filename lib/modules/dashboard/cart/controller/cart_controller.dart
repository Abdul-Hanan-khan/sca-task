import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:word_up/modules/dashboard/Landing/service/cart_service.dart';
import 'package:word_up/modules/dashboard/cart/model/cart_item_model.dart';
import 'package:word_up/modules/dashboard/home/controller/home_controller.dart';
import 'package:word_up/modules/dashboard/order/model/order_model.dart';

class CartController extends GetxController {
  CartInterface service;
  HomeController homeController;

  CartController({required this.service, required this.homeController});
  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
 
  final RxString appliedCoupon = ''.obs;
  final RxDouble discountAmount = 0.0.obs;
  final RxDouble discountPercentage = 0.0.obs;
  final RxDouble deliveryFee = 49.0.obs;
  final RxBool isFreeDelivery = false.obs;
  final RxDouble serviceFee = 15.0.obs;
  final RxBool isLoading = false.obs;
  final RxBool isApplyingCoupon = false.obs;
  String get userId => Get.find<SessionService>().userId; // Replace with actual user ID from auth

  @override
  void onInit() {
    super.onInit();
    _loadCartFromLocal();
  }



  // Load cart from local storage
  Future<void> _loadCartFromLocal() async {
    try {
      isLoading.value = true;

      // Load cart items
      final items = await service.getCart();
      cartItems.value = items;

      // Load coupon data
      final coupon = await service.getAppliedCoupon();
      if (coupon != null && coupon.isNotEmpty) {
        appliedCoupon.value = coupon;
        discountAmount.value = await service.getDiscountAmount();
        discountPercentage.value = await service.getDiscountPercentage();
        isFreeDelivery.value = await service.getIsFreeDelivery();
      }
    } catch (e) {
      print('Error loading cart from local: $e');
      _loadDummyData(); // Fallback to dummy data for testing
    } finally {
      isLoading.value = false;
    }
  }

  // Save cart to local storage
  Future<void> _saveCartToLocal() async {
    await service.saveCart(cartItems);
  }

  // Save coupon data to local storage
  Future<void> _saveCouponToLocal() async {
    await service.saveCouponData(
      couponCode: appliedCoupon.value,
      discountAmount: discountAmount.value,
      discountPercentage: discountPercentage.value,
      isFreeDelivery: isFreeDelivery.value,
    );
  }

  // Load dummy data for testing
  void _loadDummyData() {
    cartItems.addAll([
      CartItemModel(
        id: '1',
        name: 'Chicken Tikka Pizza',
        image: 'https://via.placeholder.com/150',
        price: 899.0,
        restaurant: 'Chicken Base',
        restaurantId: 'rest_1',
        description: 'Large, extra cheese, spicy',
        category: 'Pizza',
        quantity: 2,
      ),
      CartItemModel(
        id: '2',
        name: 'Beef Burger',
        image: 'https://via.placeholder.com/150',
        price: 450.0,
        restaurant: 'Chicken Base',
        restaurantId: 'rest_1',
        description: 'With fries and drink',
        category: 'Burgers',
        quantity: 1,
      ),
      CartItemModel(
        id: '3',
        name: 'Chicken Biryani',
        image: 'https://via.placeholder.com/150',
        price: 650.0,
        restaurant: 'Biryani House',
        restaurantId: 'rest_2',
        description: 'Full plate with raita',
        category: 'Biryani',
        quantity: 1,
      ),
    ]);
    _saveCartToLocal();
  }


  // Add item to cart
  Future<void> addItem(CartItemModel item) async {
    final existingIndex = cartItems.indexWhere((element) => element.id == item.id);

    if (existingIndex != -1) {
      // Item already exists, increase quantity
      await incrementQuantity(existingIndex);
    } else {
      // Add new item
      cartItems.add(item);
      await _saveCartToLocal();
    }

    _recalculateDiscount();

    Get.snackbar(
      'Added to Cart',
      '${item.name} added to cart',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Color(0xFF4CAF50),
      colorText: Colors.white,
      duration: Duration(seconds: 2),
    );
  }

  // Remove item from cart
  Future<void> removeItem(int index) async {
    if (index >= 0 && index < cartItems.length) {
      final itemName = cartItems[index].name;
      cartItems.removeAt(index);
      await _saveCartToLocal();
      _recalculateDiscount();

      Get.snackbar(
        'Removed',
        '$itemName removed from cart',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Color(0xFFE91E63),
        colorText: Colors.white,
        duration: Duration(seconds: 2),
      );
    }
  }

  // Remove item by id
  Future<void> removeItemById(String id) async {
    cartItems.removeWhere((item) => item.id == id);
    await _saveCartToLocal();
    _recalculateDiscount();
  }

  // Increment quantity
  Future<void> incrementQuantity(int index) async {
    if (index >= 0 && index < cartItems.length) {
      cartItems[index] = cartItems[index].copyWith(
        quantity: cartItems[index].quantity.value + 1,
      );
      cartItems.refresh();
      await _saveCartToLocal();
      _recalculateDiscount();
    }
  }

  // Decrement quantity
  Future<void> decrementQuantity(int index) async {
    if (index >= 0 && index < cartItems.length) {
      if (cartItems[index].quantity > 1) {
        cartItems[index] = cartItems[index].copyWith(
          quantity: cartItems[index].quantity.value - 1,
        );
        cartItems.refresh();
        await _saveCartToLocal();
        _recalculateDiscount();
      } else {
        // If quantity is 1, remove item
        await removeItem(index);
      }
    }
  }

  // Calculate subtotal (sum of all items)
  double get subtotal {
    return cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // Calculate discount amount
  double get calculatedDiscount {
    if (discountPercentage.value > 0) {
      return subtotal * (discountPercentage.value / 100);
    }
    return discountAmount.value;
  }

  // Calculate delivery fee
  double get calculatedDeliveryFee {
    if (isFreeDelivery.value || subtotal > 1500) {
      return 0.0;
    }
    return deliveryFee.value;
  }

  // Calculate total
  double get total {
    return subtotal - calculatedDiscount + calculatedDeliveryFee + serviceFee.value;
  }

  // Get total items count
  int get totalItemsCount {
    return cartItems.fold(0, (sum, item) => sum + item.quantity.value);
  }

  // Check if cart is empty
  bool get isCartEmpty => cartItems.isEmpty;


  // Apply coupon code
  Future<void> applyCoupon(String couponCode) async {
    if (couponCode.trim().isEmpty) return;

    isApplyingCoupon.value = true;

    try {

      await Future.delayed(Duration(seconds: 1));


      final validCoupons = {
        'SAVE10': 10.0, // 10% discount
        'SAVE20': 20.0, // 20% discount
        'FLAT50': 50.0, // Flat 50 Rs discount
        'FLAT100': 100.0, // Flat 100 Rs discount
        'FREEDEL': 0.0, // Free delivery
      };

      if (validCoupons.containsKey(couponCode.toUpperCase())) {
        appliedCoupon.value = couponCode.toUpperCase();

        if (couponCode.toUpperCase() == 'FREEDEL') {
          isFreeDelivery.value = true;
          discountPercentage.value = 0.0;
          discountAmount.value = 0.0;
          await _saveCouponToLocal();
          Get.snackbar(
            'Success',
            'Free delivery applied!',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Color(0xFF4CAF50),
            colorText: Colors.white,
          );
        } else if (couponCode.toUpperCase().startsWith('SAVE')) {
          discountPercentage.value = validCoupons[couponCode.toUpperCase()]!;
          discountAmount.value = 0.0;
          isFreeDelivery.value = false;
          await _saveCouponToLocal();
          Get.snackbar(
            'Success',
            'Coupon applied! ${discountPercentage.value}% off',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Color(0xFF4CAF50),
            colorText: Colors.white,
          );
        } else {
          discountAmount.value = validCoupons[couponCode.toUpperCase()]!;
          discountPercentage.value = 0.0;
          isFreeDelivery.value = false;
          await _saveCouponToLocal();
          Get.snackbar(
            'Success',
            'Coupon applied! Rs.${discountAmount.value} off',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Color(0xFF4CAF50),
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar(
          'Invalid Coupon',
          'The coupon code you entered is not valid',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Color(0xFFE91E63),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to apply coupon',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Color(0xFFE91E63),
        colorText: Colors.white,
      );
    } finally {
      isApplyingCoupon.value = false;
    }
  }
  Future<void> removeCoupon() async {
    appliedCoupon.value = '';
    discountAmount.value = 0.0;
    discountPercentage.value = 0.0;
    isFreeDelivery.value = false;
    await service.clearCouponData();
  }

  void _recalculateDiscount() {
    if (subtotal > 1500 && appliedCoupon.value != 'FREEDEL') {
      isFreeDelivery.value = true;
    }
  }

  String _generateOrderId() {
    return 'ORD_${DateTime.now().millisecondsSinceEpoch}_${Uuid().v4().substring(0, 8).toUpperCase()}';
  }


  OrderModel _createOrderFromCart({
    String? deliveryAddress,
    String? deliveryInstructions,
    PaymentMethod paymentMethod = PaymentMethod.cashOnDelivery,
  }) {

    final orderItems = cartItems.map((item) {
      return OrderItemModel(
        itemId: item.id,
        name: item.name,
        image: item.image,
        price: item.price,
        quantity: item.quantity.value,
        restaurant: item.restaurant,
        restaurantId: item.restaurantId,
        category: item.category,
      );
    }).toList();

if (kDebugMode) {
  print("creating order for order id $userId");
}
    return OrderModel(
      orderId: _generateOrderId(),
      userId: userId,
      items: orderItems,
      subtotal: subtotal,
      deliveryFee: calculatedDeliveryFee,
      serviceFee: serviceFee.value,
      discount: calculatedDiscount,
      total: total,
      couponCode: appliedCoupon.value.isNotEmpty ? appliedCoupon.value : null,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      deliveryAddress: deliveryAddress,
      deliveryInstructions: deliveryInstructions,
      paymentMethod: paymentMethod,
    );
  }


  Future<void> proceedToCheckout({
    String? deliveryAddress,
    String? deliveryInstructions,
    PaymentMethod paymentMethod = PaymentMethod.cashOnDelivery,
  }) async {
    if (isCartEmpty) {
      Get.snackbar(
        'Empty Cart',
        'Please add items to cart before checkout',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Color(0xFFE91E63),
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    try {
  
      final order = _createOrderFromCart(
        deliveryAddress: deliveryAddress ?? 'Street 1, Rawalpindi',
        deliveryInstructions: deliveryInstructions,
        paymentMethod: paymentMethod,
      );

    
      final saved = await service.saveOrder(order);
      await Future.delayed(Duration(seconds: 2));

      if (saved) {
    
        await clearCart();

        Get.snackbar(
          'Order Placed!',
          'Order ${order.orderId} placed successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Color(0xFF4CAF50),
          colorText: Colors.white,
          duration: Duration(seconds: 3),
        );

      
        Get.back();
      } else {
        throw Exception('Failed to save order');
      }
    } catch (e) {
      print('Error proceeding to checkout: $e');
      Get.snackbar(
        'Error',
        'Failed to place order. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Color(0xFFE91E63),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Clear cart
  Future<void> clearCart() async {
    cartItems.clear();
    await removeCoupon();
    await service.clearCart();
  }



  Map<String, List<CartItemModel>> get itemsByRestaurant {
    Map<String, List<CartItemModel>> grouped = {};

    for (var item in cartItems) {
      if (!grouped.containsKey(item.restaurant)) {
        grouped[item.restaurant] = [];
      }
      grouped[item.restaurant]!.add(item);
    }

    return grouped;
  }
}