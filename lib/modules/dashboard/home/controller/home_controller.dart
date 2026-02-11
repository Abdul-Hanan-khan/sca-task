import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:word_up/modules/dashboard/cart/controller/cart_controller.dart';
import 'package:word_up/modules/dashboard/cart/model/cart_item_model.dart';
import 'package:word_up/modules/dashboard/home/model/product_model.dart';
import 'package:word_up/modules/dashboard/home/service/home_service.dart';







class HomeController extends GetxController {
  HomeInterface homeService;

  HomeController({required this.homeService});

  var sessionService = Get.find<SessionService>();


  final RxSet<String> addingToCart = <String>{}.obs;


  final RxSet<String> recentlyAdded = <String>{}.obs;



  final List<ProductModel> popularProducts = const [

    ProductModel(
      id: 'prod_3',
      name: 'Chicken Biryani',
      description: 'Full plate with raita',
      price: 650,
      originalPrice: 750,
      category: 'Biryani',
      restaurant: 'Biryani House',
      restaurantId: 'rest_2',
      icon: Icons.rice_bowl,
      cardColor: Color(0xFFE8F5E9),
      badge: 'New',
    ),
    
    ProductModel(
      id: 'prod_4',
      name: 'Zinger Burger',
      description: 'Crispy fried chicken burger',
      price: 380,
      category: 'Fast Food',
      restaurant: 'Chicken Base',
      restaurantId: 'rest_1',
      icon: Icons.fastfood,
      cardColor: Color(0xFFE3F2FD),
    ),
        ProductModel(
      id: 'prod_1',
      name: 'Chicken Tikka Pizza',
      description: 'Large, extra cheese, spicy',
      price: 899,
      originalPrice: 1099,
      category: 'Pizza',
      restaurant: 'Chicken Base',
      restaurantId: 'rest_1',
      icon: Icons.local_pizza,
      cardColor: Color(0xFFFFF0F5),
      badge: 'Best Seller',
    ),
    ProductModel(
      id: 'prod_2',
      name: 'Beef Burger',
      description: 'With fries and drink',
      price: 450,
      category: 'Burgers',
      restaurant: 'Chicken Base',
      restaurantId: 'rest_1',
      icon: Icons.lunch_dining,
      cardColor: Color(0xFFFFF8E1),
      badge: '15% off',
    ),
    ProductModel(
      id: 'prod_5',
      name: 'Margherita Pizza',
      description: 'Classic tomato & mozzarella',
      price: 749,
      category: 'Pizza',
      restaurant: 'Pizza Palace',
      restaurantId: 'rest_3',
      icon: Icons.local_pizza,
      cardColor: Color(0xFFF3E5F5),
      badge: 'Popular',
    ),
    ProductModel(
      id: 'prod_6',
      name: 'Mutton Karahi',
      description: 'Slow-cooked, rich spices',
      price: 1200,
      category: 'Desi',
      restaurant: 'Biryani House',
      restaurantId: 'rest_2',
      icon: Icons.restaurant,
      cardColor: Color(0xFFFBE9E7),
      badge: 'Chef\'s Pick',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
  }

  // ── Add to cart ─────────────────────────────────────────────────────────────

  Future<void> addProductToCart(ProductModel product) async {
    // Prevent double-tap
    if (addingToCart.contains(product.id)) return;

    addingToCart.add(product.id);

    try {
      // Small artificial delay so the spinner is visible (remove in prod if API is slow enough)
      await Future.delayed(const Duration(milliseconds: 350));

      final cartItem = CartItemModel(
        id: product.id,
        name: product.name,
        image: '', // Replace with real image URL
        price: product.price,
        restaurant: product.restaurant,
        restaurantId: product.restaurantId,
        description: product.description,
        category: product.category,
        quantity: 1,
      );

      final CartController cartController = Get.find<CartController>();
      await cartController.addItem(cartItem);

      // Show checkmark briefly
      recentlyAdded.add(product.id);
      await Future.delayed(const Duration(seconds: 2));
      recentlyAdded.remove(product.id);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Could not add item to cart',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE91E63),
        colorText: Colors.white,
      );
    } finally {
      addingToCart.remove(product.id);
    }
  }

  // ── Helpers ─────────────────────────────────────────────────────────────────

  /// How many of a given product are currently in the cart
  int quantityInCart(String productId) {
    try {
      final CartController cartController = Get.find<CartController>();
      final match = cartController.cartItems
          .firstWhereOrNull((item) => item.id == productId);
      return match?.quantity.value ?? 0;
    } catch (_) {
      return 0;
    }
  }
}