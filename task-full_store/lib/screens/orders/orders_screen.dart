import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/theme_ext.dart';
import '../../widgets/orders/orders_screen/orders_exports.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          title: Text('my_orders'.tr,
              style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 17)),
          centerTitle: true,
          bottom: TabBar(
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Theme.of(context).primaryColor,
            labelStyle: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600),
            tabs: [
              Tab(text: 'current_orders'.tr),
              Tab(text: 'past_orders'.tr),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            OrdersTab(isPast: false),
            OrdersTab(isPast: true),
          ],
        ),
      ),
    );
  }
}