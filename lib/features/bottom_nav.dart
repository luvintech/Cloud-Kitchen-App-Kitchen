import 'package:cloud_kitchen_app/features/my_inventory/my_inventory_screen.dart';
import 'package:cloud_kitchen_app/features/my_orders/my_orders_screen.dart';
import 'package:cloud_kitchen_app/features/profile/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int selectedTab = 0;
  final List<Widget> _tabWidgets = [
    MyOrdersScreen(),
    MyInventoryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedTab,
        children: _tabWidgets,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: selectedTab,
          onTap: (index) {
            setState(() {
              selectedTab = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF64B5F6),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: TextStyle(fontSize: 11),
          unselectedLabelStyle: TextStyle(fontSize: 11),
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              activeIcon: Padding(
                padding: const EdgeInsets.only(bottom: 2.0),
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: SvgPicture.asset('assets/order_blue.svg'),
                ),
              ),
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 2.0),
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: SvgPicture.asset('assets/order_grey.svg'),
                ),
              ),
              label: 'My Orders',
            ),
            BottomNavigationBarItem(
              activeIcon: Padding(
                padding: const EdgeInsets.only(bottom: 2.0),
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: SvgPicture.asset('assets/inventory_blue.svg'),
                ),
              ),
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 2.0),
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: SvgPicture.asset('assets/inventory_grey.svg'),
                ),
              ),
              label: 'My Inventory',
            ),
            BottomNavigationBarItem(
              activeIcon: Padding(
                padding: const EdgeInsets.only(bottom: 2.0),
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: SvgPicture.asset('assets/menu_blue.svg'),
                ),
              ),
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 2.0),
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: SvgPicture.asset('assets/menu_grey.svg'),
                ),
              ),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
