import 'package:flutter/material.dart';
import '../theme/grab_theme.dart';

class _PromoBannerItem {
  final String caption;
  final String imagePath;
  final String badgeText;

  const _PromoBannerItem({
    required this.caption,
    required this.imagePath,
    required this.badgeText,
  });
}

class OrderNowSection extends StatelessWidget {
  const OrderNowSection({super.key});

  static const List<_PromoBannerItem> _promos = [
    _PromoBannerItem(
      caption: 'Bay Slek Jek special deals await',
      imagePath: 'assets/images/promo_bento.jpg',
      badgeText: '20% OFF • 11,900៛',
    ),
    _PromoBannerItem(
      caption: 'Only 5,000 KHR Real Coffee favorites',
      imagePath: 'assets/images/promo_coffee.jpg',
      badgeText: '5,000៛',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                const Text(
                  'Order Now',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: GrabColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                    color: Color(0xFFBDBDBD),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chevron_right,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Horizontal promo cards
          SizedBox(
            height: 186,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: _promos.length,
              itemBuilder: (context, index) => _buildPromoCard(_promos[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCard(_PromoBannerItem promo) {
    return Container(
      width: 305,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              children: [
                Image.asset(
                  promo.imagePath,
                  width: 305,
                  height: 152,
                  fit: BoxFit.cover,
                ),
                // Subtle bottom gradient for badge legibility
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.45),
                        ],
                        stops: const [0.55, 1.0],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  bottom: 8,
                  child: const Text(
                    'GrabFood',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: GrabColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      promo.badgeText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            promo.caption,
            style: const TextStyle(
              fontSize: 15,
              color: GrabColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
