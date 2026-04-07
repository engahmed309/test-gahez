import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';

class ServiceCard extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String description;
  final double? rating; // مثال: 4.2
  final bool initialFavorite;
  final VoidCallback onOrder;
  final ValueChanged<bool>? onFavoriteChanged;

  const ServiceCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    this.rating,
    this.initialFavorite = false,
    required this.onOrder,
    this.onFavoriteChanged,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  // Note: _fav removed as it's not currently used
  // Future enhancement: implement favorite functionality

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              /// الصورة + Favorite (ممكن ترجعه لو عايز)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Image.network(
                    widget.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFF1F5F9),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        size: 26,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 6),

              /// النجوم (لو فيه ريـتنج)
              if (widget.rating != null) ReadonlyRating(rating: widget.rating!),

              if (widget.rating != null) const SizedBox(height: 6),

              /// العنوان
              Text(
                widget.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 6),

              /// الوصف — Responsive
              Flexible(
                child: Text(
                  widget.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF666666),
                    fontSize: 12,
                    height: 1.33,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              /// زر اطلب الآن — Responsive
              SizedBox(
                width: double.infinity,
                height: 38,
                child: CustomButton(
                  onPressed: widget.onOrder,
                  btnText: context.locale.translate("order_now") ?? "اطلب الان",
                  txtStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// ⭐⭐⭐⭐⭐
/// Widget عرض النجوم فقط
class ReadonlyRating extends StatelessWidget {
  final double rating;
  const ReadonlyRating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    final full = rating.floor();
    final hasHalf = (rating - full) >= 0.5;

    List<Widget> stars = [];
    for (int i = 0; i < 5; i++) {
      IconData icon;
      Color color;
      if (i < full) {
        icon = Icons.star_rounded;
        color = const Color(0xFFFFC107);
      } else if (i == full && hasHalf) {
        icon = Icons.star_half_rounded;
        color = const Color(0xFFFFC107);
      } else {
        icon = Icons.star_rounded;
        color = Colors.grey.shade400;
      }
      stars.add(Icon(icon, size: 18, color: color));
    }

    return Row(mainAxisAlignment: MainAxisAlignment.start, children: stars);
  }
}
