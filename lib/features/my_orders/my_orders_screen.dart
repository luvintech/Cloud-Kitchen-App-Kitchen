import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/order_controller.dart';
import 'package:cloud_kitchen_app/features/my_orders/widgets/order_card.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderController>(
      builder: (context, value, child) => ScreenWrapper(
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
          body: value.orders.isEmpty
              ? value.isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryBlue,
                      ),
                    )
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/no_data.svg"),
                          const SizedBox(height: 20),
                          Text(
                            "No Order Found",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                            ),
                          )
                        ],
                      ),
                    )
              : SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      ...value.orders.map(
                        (data) => OrderCard(
                          order: data,
                        ),
                      ),
                      if ((value.totalCount ?? 0) > value.itemLimit)
                        Container(
                          height: 40,
                          width: 153,
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              value.increaseItemLimit();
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
                              "See More Orders",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      if ((value.totalCount ?? 0) > value.itemLimit)
                        const SizedBox(height: 10),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
