import 'package:flutter/material.dart';

import '../../data/models/user_orders_model/datum.dart';
import 'order_card_item.dart';

class CurrentOrdersWidget extends StatelessWidget {
  const CurrentOrdersWidget({super.key, required this.currentOrders});
  final List<UserOrdersDatum> currentOrders;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(0),
      itemCount: currentOrders.length,
      itemBuilder: (context, index) {
        return OrderCardItem(order: currentOrders[index]);
      },
    );
  }
}
