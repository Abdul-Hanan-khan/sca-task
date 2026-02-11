import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:word_up/core/utills/app_fonts.dart';
import 'package:word_up/core/widgets/base_scaffold.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:word_up/modules/dashboard/order/controller/order_controller.dart';
import 'package:word_up/modules/dashboard/order/model/order_model.dart';

class OrderScreen extends StatelessWidget {
  OrderScreen({super.key});

  final OrderController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      top: false,
      statusBarColor: Colors.transparent,
      body: Column(
        children: [
          SizedBox(height: 50.h),
          _buildHeader(),
          _buildFilterTabs(),
          Expanded(child: _buildOrderList()),
        ],
      ),
    );
  }

  // ── Header ──────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        children: [
        
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => CustomText(
                      text: controller.isAdmin ? 'All Orders' : 'My Orders',
                      fontFamily: AppFonts.segoeUiSemiBold,
                      fontSize: 20.sp,
                      color: Colors.black87,
                    )),
                Obx(() => CustomText(
                      text: controller.isAdmin
                          ? 'Manage & update order statuses'
                          : 'Track your order history',
                      fontSize: 12.sp,
                      color: Colors.grey[500],
                    )).marginOnly(top: 10.h),
              ],
            ),
          ),
          // Refresh button
          GestureDetector(
            onTap: () => controller.loadOrders(),
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: const Color(0xFFE91E63).withOpacity(0.08),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Obx(() => controller.isLoading.value
                  ? Padding(
                      padding: EdgeInsets.all(10.w),
                      child: const CircularProgressIndicator(
                          strokeWidth: 2, color: Color(0xFFE91E63)),
                    )
                  : Icon(Icons.refresh_rounded,
                      size: 20.sp, color: const Color(0xFFE91E63))),
            ),
          ),
        ],
      ),
    );
  }

Widget _buildFilterTabs() {
  return SizedBox(
    height: 46.h,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.only(left: 16.w,right: 16.w,bottom: 10.h),
      itemCount: controller.filterTabs.length,
      separatorBuilder: (_, __) => SizedBox(width: 8.w),
      itemBuilder: (_, i) {
        final tab = controller.filterTabs[i];

        return Obx(() {
          final isSelected = controller.selectedFilter.value == tab;
          final count = controller.countForFilter(tab);

          return GestureDetector(
            onTap: () => controller.changeFilter(tab),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFE91E63)
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(22.r),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(0xFFE91E63).withOpacity(0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        )
                      ]
                    : [],
              ),
              child: Row(
                children: [
                  Text(
                    tab.label,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: isSelected ? Colors.white : Colors.grey[600],
                    ),
                  ),
                  if (count > 0) ...[
                    SizedBox(width: 6.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 6.w, vertical: 1.h),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withOpacity(0.25)
                            : const Color(0xFFE91E63).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFFE91E63),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        });
      },
    ),
  );
}
  // ── Order List ───────────────────────────────────────────────────────────────
  Widget _buildOrderList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: Color(0xFFE91E63)),
        );
      }

      if (controller.filteredOrders.isEmpty) {
        return _buildEmptyState();
      }

      return RefreshIndicator(
        color: const Color(0xFFE91E63),
        onRefresh: () => controller.loadOrders(),
        child: ListView.separated(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          itemCount: controller.filteredOrders.length,
          separatorBuilder: (_, __) => SizedBox(height: 12.h),
          itemBuilder: (_, i) {
            final order = controller.filteredOrders[i];
            return _buildOrderCard(order);
          },
        ),
      );
    });
  }

  // ── Empty State ──────────────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long_outlined,
              size: 90.sp, color: Colors.grey[300]),
          SizedBox(height: 20.h),
          CustomText(
            text: 'No orders found',
            fontFamily: AppFonts.segoeUiSemiBold,
            fontSize: 18.sp,
            color: Colors.black54,
          ),
          SizedBox(height: 8.h),
          CustomText(
            text: 'Orders matching this filter will appear here.',
            fontSize: 13.sp,
            color: Colors.grey[400],
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ── Order Card ───────────────────────────────────────────────────────────────
  Widget _buildOrderCard(OrderModel order) {
    return Obx(() {
      final isUpdatingThis =
          controller.updatingOrderId.value == order.orderId;
      final statusColor = controller.statusColor(order.status);

      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            // ── Card Header ─────────────────────────────────────────────────
            Container(
              padding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.06),
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(16.r)),
              ),
              child: Row(
                children: [
                  // Status icon
                  Container(
                    width: 36.w,
                    height: 36.h,
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      controller.statusIcon(order.status),
                      size: 18.sp,
                      color: statusColor,
                    ),
                  ),
                  SizedBox(width: 10.w),

                  // Order ID + date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.orderId.length > 20
                              ? '${order.orderId.substring(0, 20)}…'
                              : order.orderId,
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          _formatDate(order.createdAt),
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Status chip
                  if (!controller.isAdmin)
                    _buildStatusChip(order.status, statusColor),
                ],
              ),
            ),

            // ── Admin: User ID row ───────────────────────────────────────────
            if (controller.isAdmin)
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  children: [
                    Icon(Icons.person_outline,
                        size: 14.sp, color: Colors.grey[500]),
                    SizedBox(width: 6.w),
                    Text(
                      'User: ${order.userId.length > 24 ? order.userId.substring(0, 24) : order.userId}',
                      style: TextStyle(
                          fontSize: 11.sp, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),

            // ── Items preview ─────────────────────────────────────────────────
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Column(
                children: [
                  ...order.items.take(2).map((item) => Padding(
                        padding: EdgeInsets.only(bottom: 6.h),
                        child: Row(
                          children: [
                            Container(
                              width: 36.w,
                              height: 36.h,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE91E63)
                                    .withOpacity(0.07),
                                borderRadius:
                                    BorderRadius.circular(8.r),
                              ),
                              child: Icon(Icons.fastfood,
                                  size: 20.sp,
                                  color: const Color(0xFFE91E63)),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: Text(
                                item.name,
                                style: TextStyle(
                                    fontSize: 13.sp,
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            Text(
                              'x${item.quantity}',
                              style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.grey[500]),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'Rs.${(item.price * item.quantity).toStringAsFixed(0)}',
                              style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87),
                            ),
                          ],
                        ),
                      )),
                  if (order.items.length > 2)
                    Padding(
                      padding: EdgeInsets.only(top: 2.h),
                      child: Text(
                        '+${order.items.length - 2} more item(s)',
                        style: TextStyle(
                            fontSize: 11.sp,
                            color: const Color(0xFFE91E63),
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                ],
              ),
            ),

            Divider(
                height: 1, thickness: 1, color: Colors.grey[100]),

            // ── Bill summary row ──────────────────────────────────────────────
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${order.items.length} item(s)  •  ${order.paymentMethod == PaymentMethod.cashOnDelivery ? 'Cash on delivery' : 'Online'}',
                        style: TextStyle(
                            fontSize: 11.sp, color: Colors.grey[500]),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        'Rs.${order.total.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFFE91E63),
                        ),
                      ),
                    ],
                  ),

                  // ── Actions ─────────────────────────────────────────────────
                  Row(
                    children: [
                      // Customer: Re-order (completed/cancelled only)
                      if (!controller.isAdmin &&
                          (order.status == OrderStatus.delivered ||
                              order.status == OrderStatus.cancelled))
                        _buildOutlineButton(
                          label: 'Re-order',
                          icon: Icons.replay_rounded,
                          onTap: () => controller.reOrder(order),
                        ),

                      // Customer: Cancel (pending/confirmed only)
                      if (!controller.isAdmin &&
                          (order.status == OrderStatus.pending ||
                              order.status == OrderStatus.confirmed)) ...[
                        SizedBox(width: 8.w),
                        _buildOutlineButton(
                          label: 'Cancel',
                          icon: Icons.cancel_outlined,
                          onTap: () => _showCancelDialog(order.orderId),
                          color: const Color(0xFFE91E63),
                        ),
                      ],

                      // Admin: Status dropdown
                      if (controller.isAdmin)
                        isUpdatingThis
                            ? SizedBox(
                                width: 24.w,
                                height: 24.h,
                                child: const CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Color(0xFFE91E63)),
                              )
                            : _buildAdminStatusDropdown(order),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  // ── Status chip ───────────────────────────────────────────────────────────────
  Widget _buildStatusChip(OrderStatus status, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withOpacity(0.4), width: 1),
      ),
      child: Text(
        _statusLabel(status),
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }

  // ── Outline action button (customer) ─────────────────────────────────────────
  Widget _buildOutlineButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    Color color = const Color(0xFF4CAF50),
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 14.sp, color: color),
            SizedBox(width: 4.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Admin: Status dropdown ────────────────────────────────────────────────────
  Widget _buildAdminStatusDropdown(OrderModel order) {
    final statusColor = controller.statusColor(order.status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: statusColor.withOpacity(0.4)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<OrderStatus>(
          value: order.status,
          isDense: true,
          icon: Icon(Icons.expand_more,
              size: 16.sp, color: statusColor),
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
            color: statusColor,
          ),
          items: controller.availableStatuses.map((s) {
            final c = controller.statusColor(s);
            return DropdownMenuItem(
              value: s,
              child: Row(
                children: [
                  Icon(controller.statusIcon(s), size: 14.sp, color: c),
                  SizedBox(width: 6.w),
                  Text(
                    _statusLabel(s),
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: c),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (newStatus) {
            if (newStatus != null && newStatus != order.status) {
              _showStatusConfirmDialog(order.orderId, newStatus);
            }
          },
        ),
      ),
    );
  }

  // ── Dialogs ───────────────────────────────────────────────────────────────────

  void _showCancelDialog(String orderId) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r)),
        child: Container(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cancel_outlined,
                  size: 56.sp, color: const Color(0xFFE91E63)),
              SizedBox(height: 12.h),
              CustomText(
                text: 'Cancel Order?',
                fontFamily: AppFonts.segoeUiSemiBold,
                fontSize: 18.sp,
                color: Colors.black87,
              ),
              SizedBox(height: 8.h),
              CustomText(
                text: 'This action cannot be undone.',
                fontSize: 13.sp,
                color: Colors.grey[600],
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(child: _dialogButton('Keep', () => Get.back(), outline: true)),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _dialogButton('Cancel Order', () {
                      Get.back();
                      controller.cancelOrder(orderId);
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showStatusConfirmDialog(String orderId, OrderStatus newStatus) {
    final color = controller.statusColor(newStatus);
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r)),
        child: Container(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(controller.statusIcon(newStatus),
                    size: 28.sp, color: color),
              ),
              SizedBox(height: 12.h),
              CustomText(
                text: 'Change Status?',
                fontFamily: AppFonts.segoeUiSemiBold,
                fontSize: 18.sp,
                color: Colors.black87,
              ),
              SizedBox(height: 8.h),
              CustomText(
                text: 'Update order to "${_statusLabel(newStatus)}"?',
                fontSize: 13.sp,
                color: Colors.grey[600],
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                      child: _dialogButton('Cancel', () => Get.back(),
                          outline: true)),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _dialogButton('Confirm', () {
                      Get.back();
                      controller.updateOrderStatus(orderId, newStatus);
                    }, color: color),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dialogButton(String label, VoidCallback onTap,
      {bool outline = false,
      Color color = const Color(0xFFE91E63)}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: outline ? Colors.transparent : color,
          borderRadius: BorderRadius.circular(8.r),
          border: outline ? Border.all(color: Colors.grey[300]!) : null,
        ),
        child: Center(
          child: CustomText(
            text: label,
            fontSize: 14.sp,
            fontFamily: AppFonts.segoeUiSemiBold,
            color: outline ? Colors.grey[700]! : Colors.white,
          ),
        ),
      ),
    );
  }

  // ── Formatters ────────────────────────────────────────────────────────────────

  String _statusLabel(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:        return 'Pending';
      case OrderStatus.confirmed:      return 'Confirmed';
      case OrderStatus.preparing:      return 'Preparing';
      case OrderStatus.ready:          return 'Ready';
      case OrderStatus.outForDelivery: return 'Out for Delivery';
      case OrderStatus.delivered:      return 'Delivered';
      case OrderStatus.cancelled:      return 'Cancelled';
    }
  }

  String _formatDate(DateTime dt) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final h = dt.hour > 12 ? dt.hour - 12 : dt.hour == 0 ? 12 : dt.hour;
    final m = dt.minute.toString().padLeft(2, '0');
    final ampm = dt.hour >= 12 ? 'PM' : 'AM';
    return '${dt.day} ${months[dt.month]} ${dt.year}  $h:$m $ampm';
  }
}