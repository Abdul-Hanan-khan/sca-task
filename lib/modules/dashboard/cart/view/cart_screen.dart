import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/widgets/base_scaffold.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:word_up/modules/dashboard/Landing/controller/dashhboard_controller.dart';
import 'package:word_up/modules/dashboard/cart/controller/cart_controller.dart';
import 'package:word_up/modules/dashboard/cart/model/cart_item_model.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final CartController controller = Get.find();
  final TextEditingController couponController = TextEditingController();
  DashboardController dashboardController = Get.find();

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      top: false,
      statusBarColor: Colors.transparent,
      body: Column(
        children: [
          SizedBox(height: 50.h),
          _buildAppBar(),
          Expanded(
            child: Obx(() {
              if (controller.isCartEmpty) {
                return _buildEmptyCart();
              }
              return _buildCartContent();
            }),
          ),
        ],
      ),
    );
  }

  // App Bar
  Widget _buildAppBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              dashboardController.changeScreen(0);
            },
            child: Icon(Icons.arrow_back, size: 24.sp, color: Colors.black87),
          ),
          Column(
            children: [
              CustomText(
                text: "My Cart",
                fontFamily: AppFonts.segoeUiSemiBold,
                fontSize: 20.sp,
                color: Colors.black87,
              ),
              SizedBox(height: 10.h,),
              Obx(
                () => CustomText(
                  text: "${controller.totalItemsCount} items",
                  fontSize: 12.sp,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {
              if (!controller.isCartEmpty) {
                _showClearCartDialog();
              }
            },
            child: Icon(
              Icons.delete_outline,
              size: 24.sp,
              color: controller.isCartEmpty ? Colors.grey : Color(0xFFE91E63),
            ),
          ),
        ],
      ),
    );
  }

  // Empty Cart View
  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 120.sp,
            color: Colors.grey[300],
          ),
          SizedBox(height: 24.h),
          CustomText(
            text: "Your cart is empty",
            fontSize: 20.sp,
            fontFamily: AppFonts.segoeUiSemiBold,
            color: Colors.black87,
          ),
          SizedBox(height: 12.h),
          CustomText(
            text: "Add items to get started",
            fontSize: 14.sp,
            color: Colors.grey[600],
          ),
          SizedBox(height: 32.h),
          GestureDetector(
            onTap: () {
              dashboardController.changeScreen(0);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: Color(0xFFE91E63),
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFE91E63).withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: CustomText(
                text: "Browse Menu",
                fontSize: 16.sp,
                fontFamily: AppFonts.segoeUiSemiBold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Cart Content
  Widget _buildCartContent() {
    return Column(
      children: [
        // Cart Items List
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildCartItems(),
                SizedBox(height: 16.h),
                _buildCouponSection(),
                SizedBox(height: 16.h),
                _buildBillDetails(),
                SizedBox(height: 100.h), // Space for bottom button
              ],
            ),
          ),
        ),
        // Checkout Button
        _buildCheckoutButton(),
      ],
    );
  }

  // Cart Items List
  Widget _buildCartItems() {
    return Obx(() {
      final groupedItems = controller.itemsByRestaurant;

      return Column(
        children: groupedItems.entries.map((entry) {
          final restaurant = entry.key;
          final items = entry.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Restaurant Header
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                color: Colors.grey[100],
                child: Row(
                  children: [
                    Icon(Icons.store, size: 18.sp, color: Color(0xFFE91E63)),
                    SizedBox(width: 8.w),
                    CustomText(
                      text: restaurant,
                      fontSize: 15.sp,
                      fontFamily: AppFonts.segoeUiSemiBold,
                      color: Colors.black87,
                    ),
                  ],
                ),
              ),

              // Items from this restaurant
              ...items.asMap().entries.map((itemEntry) {
                final index = controller.cartItems.indexOf(itemEntry.value);
                return _buildCartItem(itemEntry.value, index);
              }).toList(),

              SizedBox(height: 8.h),
            ],
          );
        }).toList(),
      );
    });
  }

  // Single Cart Item
  Widget _buildCartItem(CartItemModel item, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Item Image
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Icon(
                Icons.fastfood,
                size: 40.sp,
                color: Color(0xFFE91E63),
              ),
            ),
          ),

          SizedBox(width: 12.w),

          // Item Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: item.name,
                  fontSize: 15.sp,
                  fontFamily: AppFonts.segoeUiSemiBold,
                  color: Colors.black87,
                ),
                SizedBox(height: 4.h),
                CustomText(
                  text: item.description,
                  fontSize: 12.sp,
                  color: Colors.grey[600],
                  maxLines: 1,
                ),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Price
                    Obx(
                      () => CustomText(
                        text: "Rs.${item.totalPrice.toStringAsFixed(0)}",
                        fontSize: 16.sp,
                        fontFamily: AppFonts.segoeUiSemiBold,
                        color: Color(0xFFE91E63),
                      ),
                    ),

                    // Quantity Controls
                    _buildQuantityControl(item, index),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Quantity Control
  Widget _buildQuantityControl(CartItemModel item, int index) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: Color(0xFFE91E63).withOpacity(0.1),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => controller.decrementQuantity(index),
              child: Container(
                padding: EdgeInsets.all(6.w),
                child: Icon(
                  item.quantity.value == 1
                      ? Icons.delete_outline
                      : Icons.remove,
                  size: 18.sp,
                  color: Color(0xFFE91E63),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: CustomText(
                text: "${item.quantity.value}",
                fontSize: 15.sp,
                fontFamily: AppFonts.segoeUiSemiBold,
                color: Color(0xFFE91E63),
              ),
            ),
            GestureDetector(
              onTap: () => controller.incrementQuantity(index),
              child: Container(
                padding: EdgeInsets.all(6.w),
                child: Icon(Icons.add, size: 18.sp, color: Color(0xFFE91E63)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Coupon Section
  Widget _buildCouponSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.local_offer, size: 20.sp, color: Color(0xFFE91E63)),
              SizedBox(width: 8.w),
              CustomText(
                text: "Apply Coupon",
                fontSize: 16.sp,
                fontFamily: AppFonts.segoeUiSemiBold,
                color: Colors.black87,
              ),
            ],
          ),

          SizedBox(height: 12.h),

          Obx(() {
            if (controller.appliedCoupon.value.isNotEmpty) {
              return _buildAppliedCoupon();
            }
            return _buildCouponInput();
          }),

          // Available Coupons Info
          SizedBox(height: 12.h),
          CustomText(
            text: "Available: SAVE10, SAVE20, FLAT50, FLAT100, FREEDEL",
            fontSize: 11.sp,
            color: Colors.grey[600],
          ),
        ],
      ),
    );
  }

  // Coupon Input
  Widget _buildCouponInput() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 44.h, 
            child: TextField(
              controller: couponController,
              decoration: InputDecoration(
                hintText: "Enter coupon code",
                hintStyle: TextStyle(fontSize: 13.sp,color:AppColors.grey),
                enabledBorder:OutlineInputBorder(borderSide: BorderSide(color: AppColors.grey.setOpacity(0.3)),borderRadius: BorderRadius.circular(8.r)),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.primary),borderRadius: BorderRadius.circular(8.r)),
                contentPadding: EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
          ),
        ),

        SizedBox(width: 12.w),
        Obx(
          () => GestureDetector(
            onTap: controller.isApplyingCoupon.value
                ? null
                : () {
                    controller.applyCoupon(couponController.text);
                  },
            child: Container(
              height: 44.h,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: controller.isApplyingCoupon.value
                    ? Colors.grey
                    : Color(0xFFE91E63),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: controller.isApplyingCoupon.value
                  ? SizedBox(
                      width: 20.w,
                      height: 20.h,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : CustomText(
                      text: "Apply",
                      fontSize: 14.sp,
                      fontFamily: AppFonts.segoeUiSemiBold,
                      color: Colors.white,
                    ),
            ),
          ),
        ),
      ],
    );
  }

  // Applied Coupon
  Widget _buildAppliedCoupon() {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Color(0xFF4CAF50).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Color(0xFF4CAF50)),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 20.sp),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => CustomText(
                    text: controller.appliedCoupon.value,
                    fontSize: 14.sp,
                    fontFamily: AppFonts.segoeUiSemiBold,
                    color: Color(0xFF4CAF50),
                  ),
                ),
                SizedBox(height: 2.h),
                Obx(() {
                  if (controller.isFreeDelivery.value &&
                      controller.discountPercentage.value == 0 &&
                      controller.discountAmount.value == 0) {
                    return CustomText(
                      text: "Free delivery applied",
                      fontSize: 11.sp,
                      color: Colors.grey[700],
                    );
                  } else if (controller.discountPercentage.value > 0) {
                    return CustomText(
                      text:
                          "${controller.discountPercentage.value}% discount applied",
                      fontSize: 11.sp,
                      color: Colors.grey[700],
                    );
                  } else {
                    return CustomText(
                      text:
                          "Rs.${controller.discountAmount.value.toStringAsFixed(0)} discount applied",
                      fontSize: 11.sp,
                      color: Colors.grey[700],
                    );
                  }
                }),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              controller.removeCoupon();
              couponController.clear();
            },
            child: Icon(Icons.close, color: Color(0xFF4CAF50), size: 20.sp),
          ),
        ],
      ),
    );
  }

  // Bill Details
  Widget _buildBillDetails() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: "Bill Details",
            fontSize: 16.sp,
            fontFamily: AppFonts.segoeUiSemiBold,
            color: Colors.black87,
          ),
          SizedBox(height: 16.h),

          // Subtotal
          Obx(
            () => _buildBillRow(
              "Item Total",
              "Rs.${controller.subtotal.toStringAsFixed(0)}",
            ),
          ),

          SizedBox(height: 8.h),

          // Delivery Fee
          Obx(
            () => _buildBillRow(
              "Delivery Fee",
              controller.calculatedDeliveryFee == 0
                  ? "FREE"
                  : "Rs.${controller.calculatedDeliveryFee.toStringAsFixed(0)}",
              valueColor: controller.calculatedDeliveryFee == 0
                  ? Color(0xFF4CAF50)
                  : null,
            ),
          ),

          SizedBox(height: 8.h),

          // Service Fee
          Obx(
            () => _buildBillRow(
              "Service Fee",
              "Rs.${controller.serviceFee.value.toStringAsFixed(0)}",
            ),
          ),

          // Discount
          Obx(() {
            if (controller.calculatedDiscount > 0) {
              return Column(
                children: [
                  SizedBox(height: 8.h),
                  _buildBillRow(
                    "Discount",
                    "- Rs.${controller.calculatedDiscount.toStringAsFixed(0)}",
                    valueColor: Color(0xFF4CAF50),
                  ),
                ],
              );
            }
            return SizedBox.shrink();
          }),

          SizedBox(height: 12.h),
          Divider(color: Colors.grey[300], thickness: 1),
          SizedBox(height: 12.h),

          // Total
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: "To Pay",
                  fontSize: 17.sp,
                  fontFamily: AppFonts.segoeUiSemiBold,
                  color: Colors.black87,
                ),
                CustomText(
                  text: "Rs.${controller.total.toStringAsFixed(0)}",
                  fontSize: 18.sp,
                  fontFamily: AppFonts.segoeUiSemiBold,
                  color: Color(0xFFE91E63),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Bill Row
  Widget _buildBillRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(text: label, fontSize: 14.sp, color: Colors.grey[700]),
        CustomText(
          text: value,
          fontSize: 14.sp,
          fontFamily: AppFonts.segoeUiSemiBold,
          color: valueColor ?? Colors.black87,
        ),
      ],
    );
  }

  // Checkout Button
  Widget _buildCheckoutButton() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Obx(
          () => GestureDetector(
            onTap: controller.isLoading.value
                ? null
                : () => controller.proceedToCheckout(),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: controller.isLoading.value
                      ? [Colors.grey, Colors.grey]
                      : [Color(0xFFE91E63), Color(0xFFC2185B)],
                ),
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFE91E63).withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: controller.isLoading.value
                  ? Center(
                      child: SizedBox(
                        width: 24.w,
                        height: 24.h,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: "Proceed to Checkout",
                          fontSize: 16.sp,
                          fontFamily: AppFonts.segoeUiSemiBold,
                          color: Colors.white,
                        ),
                        SizedBox(width: 8.w),
                        CustomText(
                          text: "Rs.${controller.total.toStringAsFixed(0)}",
                          fontSize: 16.sp,
                          fontFamily: AppFonts.segoeUiSemiBold,
                          color: Colors.white,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  // Clear Cart Dialog
  void _showClearCartDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Container(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.warning_amber_rounded,
                size: 60.sp,
                color: Color(0xFFE91E63),
              ),
              SizedBox(height: 16.h),
              CustomText(
                text: "Clear Cart?",
                fontSize: 18.sp,
                fontFamily: AppFonts.segoeUiSemiBold,
                color: Colors.black87,
              ),
              SizedBox(height: 12.h),
              CustomText(
                text: "Are you sure you want to remove all items from cart?",
                fontSize: 14.sp,
                color: Colors.grey[700],
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Center(
                          child: CustomText(
                            text: "Cancel",
                            fontSize: 14.sp,
                            fontFamily: AppFonts.segoeUiSemiBold,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        controller.clearCart();
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          color: Color(0xFFE91E63),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Center(
                          child: CustomText(
                            text: "Clear",
                            fontSize: 14.sp,
                            fontFamily: AppFonts.segoeUiSemiBold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
