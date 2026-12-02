import 'package:flutter/material.dart';
import '../theme/grab_theme.dart';

class _ServiceItem {
  final String name;
  final IconData icon;
  final Color iconColor;
  final Color bgColor;

  const _ServiceItem({
    required this.name,
    required this.icon,
    this.iconColor = GrabColors.primary,
    this.bgColor = const Color(0xFFE8F5E9),
  });
}

class ServiceGrid extends StatefulWidget {
  const ServiceGrid({super.key});

  @override
  State<ServiceGrid> createState() => _ServiceGridState();
}

class _ServiceGridState extends State<ServiceGrid> {
  final ScrollController _scrollController = ScrollController();
  bool _isScrolledRight = false;

  // Row 1: Food, Transport, GoNow, Nham24, TukTuk, Bike, Gifts
  static const List<_ServiceItem> _topRow = [
    _ServiceItem(name: 'Food', icon: Icons.lunch_dining),
    _ServiceItem(name: 'Transport', icon: Icons.local_taxi),
    _ServiceItem(
      name: 'GoNow',
      icon: Icons.location_on,
      iconColor: Color(0xFFE53935),
      bgColor: Color(0xFFFFEBEE),
    ),
    _ServiceItem(
      name: 'Nham24',
      icon: Icons.storefront,
      iconColor: GrabColors.nham24Cyan,
      bgColor: Color(0xFFE0F7FA),
    ),
    _ServiceItem(name: 'TukTuk', icon: Icons.electric_rickshaw),
    _ServiceItem(name: 'Bike', icon: Icons.two_wheeler),
    _ServiceItem(
      name: 'Gifts',
      icon: Icons.card_giftcard,
      iconColor: Color(0xFFFF9800),
      bgColor: Color(0xFFFFF3E0),
    ),
  ];

  // Row 2: Mart, Express, Mall, Ride later, Car, Map, All
  static const List<_ServiceItem> _bottomRow = [
    _ServiceItem(name: 'Mart', icon: Icons.shopping_basket),
    _ServiceItem(
      name: 'Express',
      icon: Icons.inventory_2,
      iconColor: Color(0xFFFF9800),
      bgColor: Color(0xFFFFF3E0),
    ),
    _ServiceItem(name: 'Mall', icon: Icons.shopping_bag),
    _ServiceItem(
      name: 'Ride later',
      icon: Icons.schedule,
      iconColor: Color(0xFFE53935),
      bgColor: Color(0xFFFFEBEE),
    ),
    _ServiceItem(name: 'Car', icon: Icons.directions_car),
    _ServiceItem(
      name: 'Map',
      icon: Icons.map,
      iconColor: Color(0xFFE53935),
      bgColor: Color(0xFFFFEBEE),
    ),
    _ServiceItem(name: 'All', icon: Icons.apps),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    if (maxScroll <= 0) return;

    final nextScrolledRight = _scrollController.offset > maxScroll * 0.45;
    if (nextScrolledRight != _isScrolledRight) {
      setState(() => _isScrolledRight = nextScrolledRight);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: GrabColors.surface,
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        children: [
          SizedBox(
            height: 168,
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: _topRow.length,
              itemBuilder: (context, colIndex) {
                return SizedBox(
                  width: 78,
                  child: Column(
                    children: [
                      _buildServiceItem(_topRow[colIndex]),
                      const SizedBox(height: 12),
                      _buildServiceItem(_bottomRow[colIndex]),
                    ],
                  ),
                );
              },
            ),
          ),
          // Horizontal scroll indicator
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: !_isScrolledRight ? 20 : 8,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: !_isScrolledRight
                        ? GrabColors.textPrimary
                        : const Color(0xFFD0D0D0),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: _isScrolledRight ? 20 : 8,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: _isScrolledRight
                        ? GrabColors.textPrimary
                        : const Color(0xFFD0D0D0),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(_ServiceItem item) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: item.bgColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            item.icon,
            color: item.iconColor,
            size: 26,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          item.name,
          style: const TextStyle(
            fontSize: 11,
            color: GrabColors.textPrimary,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
