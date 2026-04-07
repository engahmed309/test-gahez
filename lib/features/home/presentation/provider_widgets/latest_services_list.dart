import 'package:flutter/material.dart';

import 'latest_service_item.dart';

class LatestServicesList extends StatelessWidget {
  const LatestServicesList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 5,
      itemBuilder: (context, index) {
        return LatestServiceItem();
      },
    );
  }
}
