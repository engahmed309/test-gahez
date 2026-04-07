import 'package:flutter/material.dart';

import '../../data/models/user_orders_model/datum.dart';
import 'order_card_item.dart';

class PreviousOrdersWidget extends StatelessWidget {
  const PreviousOrdersWidget({super.key, required this.previousOrders});
  final List<UserOrdersDatum> previousOrders;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(0),
      itemCount: previousOrders.length,
      itemBuilder: (context, index) {
        return OrderCardItem(
          order: previousOrders[index],
          isCancelled: index == 0 ? false : true,
          isDone: index != 0 ? false : true,
        );
      },
    );
  }
}
