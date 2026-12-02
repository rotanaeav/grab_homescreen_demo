import 'package:flutter/material.dart';
import '../theme/grab_theme.dart';

class _StoreItem {
  final String name;
  final String imagePath;
  final String promo;
  final String rating;
  final String distance;
  final bool isAd;

  const _StoreItem({
    required this.name,
    required this.imagePath,
    required this.promo,
    required this.rating,
    required this.distance,
    this.isAd = false,
  });
}

class RecommendedStores extends StatelessWidget {
  const RecommendedStores({super.key});

  static const List<_StoreItem> _stores = [
    _StoreItem(
      name: 'E Thom Coffee Ktis',
      imagePath: 'assets/images/store_coffee.jpg',
      promo: '4,000៛ off Delivery',
      rating: '4.0',
      distance: '0.5km',
    ),
    _StoreItem(
      name: 'Boat Noodle - Toul Kork',
      imagePath: 'assets/images/store_noodle.jpg',
      promo: '4,000៛ off Delivery',
      rating: '4.4',
      distance: '0.6km',
      isAd: true,
    ),
    _StoreItem(
      name: 'Afternoon Bay Terk - IFL',
      imagePath: 'assets/images/store_cafe.jpg',
      promo: '4,000៛ off Delivery',
      rating: '4.5',
      distance: '0.8km',
      isAd: true,
    ),
    _StoreItem(
      name: 'Moon Cha - Riverside',
      imagePath: 'assets/images/store_drinks.jpg',
      promo: '4,000៛ off Delivery',
      rating: '4.9',
      distance: '0.4km',
    ),
    _StoreItem(
      name: 'KFC Cambodia - Kampuchea Krom',
      imagePath: 'assets/images/store_chicken.jpg',
      promo: '20% off Delivery',
      rating: '4.7',
      distance: '1.1km',
    ),
    _StoreItem(
      name: 'The Pizza Company - TK',
      imagePath: 'assets/images/store_pizza.jpg',
      promo: 'Free Delivery',
      rating: '4.8',
      distance: '0.9km',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 10,
          mainAxisExtent: 238,
        ),
        itemCount: _stores.length,
        itemBuilder: (context, index) => _buildStoreCard(_stores[index]),
      ),
    );
  }

  Widget _buildStoreCard(_StoreItem store) {
    return Container(
      decoration: BoxDecoration(
        color: GrabColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top image with optional Ad pill and bottom-left orange promo ribbon
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: Stack(
              children: [
                Image.asset(
                  store.imagePath,
                  width: double.infinity,
                  height: 142,
                  fit: BoxFit.cover,
                ),
                if (store.isAd)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Ad',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  left: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF57C00),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(4),
                      ),
                    ),
                    child: Text(
                      store.promo,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Bottom info: store name + rating & distance
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    store.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: GrabColors.textPrimary,
                      height: 1.25,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Color(0xFFFFC107),
                        size: 17,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        store.rating,
                        style: const TextStyle(
                          fontSize: 13,
                          color: GrabColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Icon(
                        Icons.restaurant,
                        color: GrabColors.textSecondary,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        store.distance,
                        style: const TextStyle(
                          fontSize: 13,
                          color: GrabColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
