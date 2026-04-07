import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

import 'service_card.dart';

class FeaturedServicesList extends StatelessWidget {
  const FeaturedServicesList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.builder(
        itemCount: 4,
        scrollDirection: Axis.horizontal,

        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(
              right: context.locale.isEnLocale ? 12 : 0,
              left: context.locale.isEnLocale ? 0 : 12,
            ),
            child: SizedBox(
              width: 150,
              //  height: 250,
              child: ServiceCard(
                imageUrl: 'https://picsum.photos/id/1062/800/450',
                title: 'تلميع الأسطح',
                description:
                    'تلميع الأسطح بأحدث وأجود المنظفات والتأكد من الروائح.',
                rating: 4.0, // قادم من الباك اند
                onOrder: () {
                  // TODO: انقل لصفحة الحجز
                },
                onFavoriteChanged: (isFav) {
                  // TODO: احفظ الحالة للسيرفر لو حبيت
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
