import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';

class ProviderCard extends StatelessWidget {
  const ProviderCard({
    super.key,
    required this.role,
    required this.name,
    required this.imageUrl,
    required this.addressLine1,
    required this.onViewProfile,
    this.isFavorite = false,
    this.onFavoriteChanged,
    required this.ratingWidget,
  });

  final List<dynamic> role;
  final String name;
  final String imageUrl;
  final String addressLine1;
  final VoidCallback onViewProfile;
  final bool isFavorite;
  final ValueChanged<bool>? onFavoriteChanged;
  final Widget ratingWidget;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(16);

    return LayoutBuilder(
      builder: (ctx, c) {
        double imgSize = c.maxWidth < 320
            ? 64
            : 84; // تصغير الصورة للشاشات الصغيرة

        return Stack(
          children: [
            /// الكارت
            Container(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: borderRadius,
                border: Border.all(color: const Color(0xFFE6ECF2)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.03),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),

              child: Column(
                children: [
                  /// الصف العلوي: الصورة + النصوص
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// الصورة
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          imageUrl,
                          width: imgSize,
                          height: imgSize,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: imgSize,
                            height: imgSize,
                            color: const Color(0xFFF1F5F9),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.image_not_supported_outlined,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      /// النصوص
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// المسمى الوظيفي
                            Text(
                              role.join(', '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: kPrimaryColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 6),

                            /// الاسم
                            Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 6),

                            /// العنوان
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(top: 2),
                                  child: Icon(
                                    Icons.location_on_outlined,
                                    size: 18,
                                    color: Color(0xFF5B6B7A),
                                  ),
                                ),
                                const SizedBox(width: 4),

                                Expanded(
                                  child: Text(
                                    addressLine1,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF666666),
                                      fontSize: 12,
                                      height: 1.33,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// التقييم + زر الملف
                  Row(
                    children: [
                      ratingWidget,

                      const Spacer(),

                      SizedBox(
                        height: 30,
                        width: c.maxWidth < 300
                            ? 90
                            : 110, // تصغير الزر لو الشاشة صغيرة
                        child: CustomButton(
                          onPressed: onViewProfile,
                          btnText: context.locale.translate("view_profile")!,
                          txtStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// زر القلب — تقدر ترجعه لو تريد
            // Positioned(
            //   top: 8,
            //   left: 8,
            //   child: InkWell(
            //     onTap: () => onFavoriteChanged?.call(!isFavorite),
            //     child: Icon(
            //       isFavorite ? Icons.favorite : Icons.favorite_border,
            //       color: isFavorite ? Colors.red : Colors.grey,
            //       size: 22,
            //     ),
            //   ),
            // ),
          ],
        );
      },
    );
  }
}
