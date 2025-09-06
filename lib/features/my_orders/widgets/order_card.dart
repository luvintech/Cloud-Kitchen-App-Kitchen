import 'dart:ui';

import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/constants/app_enums.dart';
import 'package:cloud_kitchen_app/constants/app_strings.dart';
import 'package:cloud_kitchen_app/controllers/order_controller.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/accept_order_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/cancel_order_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/deliver_order_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/my_orders/widgets/food_tile.dart';
import 'package:cloud_kitchen_app/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  const OrderCard({super.key, required this.order});

  Future<void> launchDialer(String phoneNumber) async {
    try {
      final Uri dialUri = Uri(scheme: 'tel', path: phoneNumber);

      if (await canLaunchUrl(dialUri)) {
        await launchUrl(
          dialUri,
          mode: LaunchMode.externalApplication,
        );
      } else {
        debugPrint('Could not launch dialer for $phoneNumber');
      }
    } catch (e) {
      debugPrint('Error launching dialer: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderController>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Color(0xffD0D5DD),
              width: 0.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Order ID: ${order.orderId}',
                      style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textGrey,
                          fontWeight: FontWeight.w600),
                    ),
                    Container(
                      padding:
                          EdgeInsets.only(top: 3, bottom: 3, left: 6, right: 6),
                      decoration: BoxDecoration(
                          color: _getStatusColor(parseOrderStatus(order.status))
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: _getStatusColor(
                                  parseOrderStatus(order.status)),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _getStatusText(parseOrderStatus(order.status)),
                            style: TextStyle(
                              fontSize: 10.5,
                              color: _getStatusColor(
                                  parseOrderStatus(order.status)),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 13),
                    children: [
                      TextSpan(
                        text: 'Order Date: ',
                        style:
                            TextStyle(color: Color(0xff667085), fontSize: 14),
                      ),
                      TextSpan(
                        text: DateFormat('MMM d, yyyy').format(order.orderDate),
                        style: TextStyle(
                          color: Color(0xff1D2939),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 13),
                Text(
                  value.getUserName(order.userId),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBlue,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 40,
                      width: 150,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFFD0D5DD),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          launchDialer(value.getUserMobile(order.userId));
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(0),
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset("assets/phone.svg"),
                            const SizedBox(width: 10),
                            Text(
                              "Call Customer",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF717680),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (parseOrderStatus(order.status) ==
                            OrderStatus.accepted &&
                        order.timeOfDelivery != null)
                      const SizedBox(width: 5),
                    if (parseOrderStatus(order.status) ==
                            OrderStatus.accepted &&
                        order.timeOfDelivery != null)
                      Flexible(
                        child: FittedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Prepare Food Before",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.vegGreen,
                                ),
                              ),
                              Text(
                                order.timeOfDelivery!.format(context),
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.vegGreen,
                                ),
                              )
                            ],
                          ),
                        ),
                      )
                  ],
                ),
                SizedBox(height: 12),
                ...order.items.map((item) => FoodTile(item: item)),
                SizedBox(height: 3),
                Divider(
                  thickness: 1,
                  height: 15,
                  color: Color(0xffD0D5DD),
                ),
                SizedBox(height: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Subtotal',
                          style: TextStyle(
                            fontSize: 20,
                            color: Color(0xff475467),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '\$${order.subtotal.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 20,
                            color: Color(0xff475467),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tax',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xff667085),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '+\$${order.tax.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xff667085),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  children: List.generate(
                    300 ~/ 2,
                    (index) => Expanded(
                      child: Container(
                        color: index % 2 == 0
                            ? Color(0xffD0D5DD)
                            : Colors.transparent,
                        height: 1,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 20,
                        color: Color(0xff667085),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '\$${order.total.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff1D2939),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (parseOrderStatus(order.status) == OrderStatus.accepted)
                  ElevatedButton(
                    onPressed: () {
                      DeliverOrderBottomsheet.show(context, order.docId!);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(0),
                      backgroundColor: Color(0xff12B76A),
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check, color: Colors.white),
                        const SizedBox(width: 5),
                        Text(
                          "Mark as Delivered",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (parseOrderStatus(order.status) == OrderStatus.waiting)
                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          height: 40,
                          width: 150,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.nonvegRed,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              CancelOrderBottomsheet.show(
                                  context, order.docId!);
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.all(0),
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.close, color: AppColors.nonvegRed),
                                const SizedBox(width: 5),
                                Text(
                                  "Cancel Order",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.nonvegRed,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Container(
                          height: 40,
                          width: 150,
                          decoration: BoxDecoration(
                            color: Color(0xFF12B76A),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              AcceptOrderBottomsheet.show(
                                context,
                                order.docId!,
                                order.orderId!,
                                order.orderDate,
                                value.getUserName(order.userId),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.all(0),
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check, color: Colors.white),
                                const SizedBox(width: 5),
                                Text(
                                  "Accept Order",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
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
      ),
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.waiting:
        return AppColors.nonvegRed;
      case OrderStatus.accepted:
        return AppColors.primaryBlue;
      case OrderStatus.rejected:
        return Colors.red.shade700;
      case OrderStatus.cancelled:
        return Colors.red.shade700;
      case OrderStatus.delivered:
        return Colors.green;
    }
  }

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.waiting:
        return 'Waiting Approval';
      case OrderStatus.accepted:
        return 'Accepted';
      case OrderStatus.rejected:
        return 'Rejected';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }
}
