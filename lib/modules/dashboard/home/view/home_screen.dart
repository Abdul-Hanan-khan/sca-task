import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/utills/app_strings.dart';
import 'package:word_up/core/widgets/base_scaffold.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:word_up/core/widgets/custom_text_field.dart';
import 'package:word_up/modules/authentication/service/session_service.dart';
import 'package:word_up/modules/dashboard/cart/controller/cart_controller.dart';
import 'package:word_up/modules/dashboard/home/controller/home_controller.dart';
import 'package:word_up/modules/dashboard/home/model/product_model.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  HomeController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      top: true,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildSearchBar(),
                  _buildRamadanBanner(),
                  _buildCategoryIcons(),
                  _buildFoodCategories(),
                  SizedBox(height: 24.h),
                  _buildPopularProducts(),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      color: AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: '${AppStrings.hi} ${Get.find<SessionService>().user.fullName.value}',
            fontSize: 23.sp,
            color: AppColors.white,
            fontFamily: AppFonts.interBold,
          ),
SizedBox(height: 20.h,),
          Row(
            children: [
              Icon(Icons.location_on, color: AppColors.white, size: 24.sp),
              SizedBox(width: 8.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.street1,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      AppStrings.rawalpindi,
                      style: TextStyle(color: AppColors.white, fontSize: 14.sp),
                    ),
                  ],
                ),
              ),
              Icon(Icons.favorite_border, color: AppColors.white, size: 28.sp),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.setOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: AppColors.grey, size: 24.sp),
           Expanded(
          child: SizedBox(
            height: 44.h, 
            child: TextField(
              controller: TextEditingController(),
              decoration: InputDecoration(
                hintText: AppStrings.searchForRestaurant,
                hintStyle: TextStyle(fontSize: 13.sp,color:AppColors.grey),
                border: InputBorder.none,
                enabledBorder:OutlineInputBorder(borderSide: BorderSide(color: AppColors.transparent),borderRadius: BorderRadius.circular(8.r)),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.transparent),borderRadius: BorderRadius.circular(8.r)),
                contentPadding: EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
          ),
        ),
        ],
      ),
    );
  }

  Widget _buildRamadanBanner() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.ramadanBannerTitle,
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Text(
                      AppStrings.orderNow,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 20.sp),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 16.w),
          SizedBox(
            width: 120.w,
            height: 120.h,
            child: Stack(
              children: [
                Positioned(
                  right: 0,
                  top: 0,
                  child: Icon(Icons.star, color: AppColors.amber, size: 30.sp),
                ),
                Center(
                  child: Icon(Icons.mosque, color: AppColors.white70, size: 50.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryIcons() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildCategoryIcon(
            Icons.local_offer,
            AppStrings.offers,
            AppColors.primary,
          ),
          _buildCategoryIcon(
            Icons.shopping_basket,
            AppStrings.pandamart,
            AppColors.primaryLight,
          ),
          _buildCategoryIcon(
            Icons.restaurant_menu,
            AppStrings.newRestaurants,
            AppColors.yellow,
          ),
          _buildCategoryIcon(
            Icons.shopping_bag,
            AppStrings.pickup,
            AppColors.orange,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryIcon(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 60.w,
          height: 60.h,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: color, size: 32.sp),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildFoodCategories() {
    return SizedBox(
      height: 120.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          _buildFoodCategory(AppStrings.fastFood, Icons.fastfood),
          _buildFoodCategory(AppStrings.pizza, Icons.local_pizza),
          _buildFoodCategory(AppStrings.burgers, Icons.lunch_dining),
          _buildFoodCategory(AppStrings.biryani, Icons.rice_bowl),
        ],
      ),
    );
  }

  Widget _buildFoodCategory(String label, IconData icon) {
    return Container(
      width: 100.w,
      margin: EdgeInsets.only(right: 12.w),
      child: Column(
        children: [
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: AppColors.grey.setOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.setOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: AppColors.primary, size: 40.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularProducts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.popularProducts,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black87,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.primary.setOpacity(0.08),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  children: [
                    Text(
                      AppStrings.seeAll,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 12.sp,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 16.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.popularProducts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14.h,
              crossAxisSpacing: 12.w,
              // Enough height for all content inside each card
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final product = controller.popularProducts[index];
              return _buildProductCard(product);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(ProductModel product) {
    return Obx(() {
      final CartController cartController = Get.find<CartController>();
      final int qty =
          cartController.cartItems
              .firstWhereOrNull((i) => i.id == product.id)
              ?.quantity
              .value ??
          0;
      final bool isAdding = controller.addingToCart.contains(product.id);
      final bool justAdded = controller.recentlyAdded.contains(product.id);

      return Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.setOpacity(0.07),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 110.h,
                  decoration: BoxDecoration(
                    color: product.cardColor,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16.r),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      product.icon,
                      size: 58.sp,
                      color: AppColors.primary.setOpacity(0.85),
                    ),
                  ),
                ),

                if (product.badge != null)
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 3.h,
                      ),
                      decoration: BoxDecoration(
                        color: _badgeColor(product.badge!),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        product.badge!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),

                if (qty > 0)
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: Container(
                      width: 22.w,
                      height: 22.h,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE91E63),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '$qty',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black87,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      product.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.grey.setOpacity(0.5),
                      ),
                    ),
                    SizedBox(height: 6.h),

                    Row(
                      children: [
                        Text(
                          'Rs.${product.price.toStringAsFixed(0)}',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                        if (product.originalPrice != null) ...[
                          SizedBox(width: 5.w),
                          Text(
                            'Rs.${product.originalPrice!.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: AppColors.grey.setOpacity(0.4),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ],
                    ),

                    const Spacer(),

                    // ── Add to cart button ────────────────────────────────
                    _buildAddToCartButton(
                      product: product,
                      qty: qty,
                      isAdding: isAdding,
                      justAdded: justAdded,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  // ── Add / Quantity control button ───────────────────────────────────────────
  Widget _buildAddToCartButton({
    required ProductModel product,
    required int qty,
    required bool isAdding,
    required bool justAdded,
  }) {
    // If item is already in cart → show inline +/- stepper
    if (qty > 0) {
      return _buildQuantityStepper(product, qty);
    }

    return GestureDetector(
      onTap: isAdding ? null : () => controller.addProductToCart(product),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 32.h,
        decoration: BoxDecoration(
          color: justAdded
              ? AppColors.green
              : isAdding
              ? AppColors.primary.setOpacity(0.5)
              : AppColors.primary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child: isAdding
              ? SizedBox(
                  width: 16.w,
                  height: 16.h,
                  child: const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : justAdded
              ? Icon(Icons.check, color: AppColors.white, size: 18.sp)
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: AppColors.white, size: 14.sp),
                    SizedBox(width: 4.w),
                    Text(
                      AppStrings.add,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildQuantityStepper(ProductModel product, int qty) {
    final CartController cartController = Get.find<CartController>();

    return Container(
      height: 32.h,
      decoration: BoxDecoration(
        color: AppColors.primary.setOpacity(0.08),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: AppColors.primary.setOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                final index = cartController.cartItems.indexWhere(
                  (i) => i.id == product.id,
                );
                if (index != -1) cartController.decrementQuantity(index);
              },
              child: Container(
                color: AppColors.transparent,
                child: Center(
                  child: Icon(
                    qty == 1 ? Icons.delete_outline : Icons.remove,
                    size: 16.sp,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: Text(
              '$qty',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),

          Expanded(
            child: GestureDetector(
              onTap: () {
                final index = cartController.cartItems.indexWhere(
                  (i) => i.id == product.id,
                );
                if (index != -1) {
                  cartController.incrementQuantity(index);
                } else {
                  controller.addProductToCart(product);
                }
              },
              child: Container(
                color: AppColors.transparent,
                child: Center(
                  child: Icon(
                    Icons.add,
                    size: 16.sp,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Badge colour helper ─────────────────────────────────────────────────────
  Color _badgeColor(String badge) {
    if (badge.contains('%') || badge.toLowerCase().contains('off')) {
      return AppColors.success;
    }
    if (badge.toLowerCase() == 'new') return AppColors.info;
    if (badge.toLowerCase().contains('pick') ||
        badge.toLowerCase().contains('chef')) {
      return AppColors.orange;
    }
    return AppColors.primary;
  }
}
