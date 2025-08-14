import 'package:cloud_kitchen_app/constants/app_enums.dart';
import 'package:cloud_kitchen_app/features/my_orders/widgets/order_card.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenWrapper(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leadingWidth: 5,
          leading: Container(),
          elevation: 0,
          title: Padding(
            padding: const EdgeInsets.only(left: 2.0),
            child: Text(
              'My Orders',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.all(8),
              child: SizedBox(
                width: 90,
                height: 37,
                child: SvgPicture.asset('assets/Icon.svg'),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              OrderCard(status: OrderStatus.waiting),
              OrderCard(status: OrderStatus.accepted),
              OrderCard(status: OrderStatus.cancelled),
            ],
          ),
        ),
      ),
    );
  }
}
