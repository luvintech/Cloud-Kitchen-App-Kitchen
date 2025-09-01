import 'dart:ui';

import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/order_controller.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/accepted_successfully_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/time_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AcceptOrderBottomsheet extends StatefulWidget {
  final String docId;
  final String orderId;
  final DateTime orderDate;
  final String userName;
  const AcceptOrderBottomsheet({
    super.key,
    required this.orderId,
    required this.docId,
    required this.orderDate,
    required this.userName,
  });

  static Future<void> show(BuildContext context, String docId, String orderId,
      DateTime orderDate, String userName) async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Stack(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AcceptOrderBottomsheet(
              docId: docId,
              orderDate: orderDate,
              orderId: orderId,
              userName: userName,
            ),
          ),
        ],
      ),
    );
  }

  @override
  State<AcceptOrderBottomsheet> createState() => _AcceptOrderBottomsheetState();
}

class _AcceptOrderBottomsheetState extends State<AcceptOrderBottomsheet> {
  TimeOfDay? deliveryTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: Text(
              'Order ID: ${widget.orderId}',
              style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textGrey,
                  fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 13),
                children: [
                  TextSpan(
                    text: 'Order Date: ',
                    style: TextStyle(
                      color: Color(0xff667085),
                      fontSize: 14,
                    ),
                  ),
                  TextSpan(
                    text: DateFormat('MMM d, yyyy').format(widget.orderDate),
                    style: TextStyle(
                      color: Color(0xff1D2939),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: Text(
              widget.userName,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryBlue,
              ),
            ),
          ),
          const SizedBox(height: 20),
          TimePickerWidget(
            lable: "Time Of Food Delivery",
            hint: deliveryTime != null
                ? MaterialLocalizations.of(context)
                    .formatTimeOfDay(deliveryTime!)
                : null,
            isRequired: true,
            onTimeSelected: (time) {
              setState(() {
                deliveryTime = time;
              });
            },
          ),
          const SizedBox(height: 27),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: Row(
              children: [
                Flexible(
                  child: Container(
                    height: 40,
                    width: 65,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xFFD0D5DD),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.all(0),
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        "Back",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF717680),
                        ),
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
                      color: deliveryTime != null
                          ? Color(0xFF12B76A)
                          : Color(0xFFE0DEE1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ElevatedButton(
                      onPressed: deliveryTime != null
                          ? () {
                              Provider.of<OrderController>(context,
                                      listen: false)
                                  .acceptOrder(
                                      context, widget.docId, deliveryTime!);
                            }
                          : () {},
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
                          Icon(Icons.check,
                              color: deliveryTime != null
                                  ? Colors.white
                                  : Colors.black),
                          const SizedBox(width: 5),
                          Text(
                            "Accept Order",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: deliveryTime != null
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
