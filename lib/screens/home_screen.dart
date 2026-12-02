import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/grab_theme.dart';
import '../widgets/grab_top_bar.dart';
import '../widgets/service_grid.dart';
import '../widgets/payment_card.dart';
import '../widgets/order_now_section.dart';
import '../widgets/recommended_stores.dart';
import '../widgets/grab_bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isBottomNavVisible = true;
  double _lastOffset = 0;

  // Dynamic status bar state based on the section currently beneath it
  Color _statusBarBgColor = GrabColors.primary;
  bool _useLightStatusBarIcons = true;

  SystemUiOverlayStyle get _overlayStyle => SystemUiOverlayStyle(
        statusBarColor: _statusBarBgColor,
        statusBarIconBrightness:
            _useLightStatusBarIcons ? Brightness.light : Brightness.dark,
        statusBarBrightness:
            _useLightStatusBarIcons ? Brightness.dark : Brightness.light,
      );

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(_overlayStyle);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateStatusBarForOffset(double offset) {
    final Color nextColor;
    final bool nextLightIcons;

    if (offset < 56) {
      // Over green GrabTopBar
      nextColor = GrabColors.primary;
      nextLightIcons = true;
    } else if (offset < 264) {
      // Over white ServiceGrid
      nextColor = GrabColors.surface;
      nextLightIcons = false;
    } else {
      // Over main body background
      nextColor = GrabColors.background;
      nextLightIcons = false;
    }

    if (nextColor != _statusBarBgColor ||
        nextLightIcons != _useLightStatusBarIcons) {
      _statusBarBgColor = nextColor;
      _useLightStatusBarIcons = nextLightIcons;
      SystemChrome.setSystemUIOverlayStyle(_overlayStyle);
      setState(() {});
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final currentOffset = _scrollController.offset;
    final maxOffset = _scrollController.position.maxScrollExtent;

    _updateStatusBarForOffset(currentOffset);

    if (currentOffset <= 0) {
      if (!_isBottomNavVisible) {
        setState(() => _isBottomNavVisible = true);
      }
      _lastOffset = 0;
      return;
    }
    if (currentOffset >= maxOffset) {
      _lastOffset = currentOffset;
      return;
    }

    final delta = currentOffset - _lastOffset;
    if (delta > 3 && currentOffset > 40) {
      // Scrolling DOWN → hide bottom nav
      if (_isBottomNavVisible) {
        setState(() => _isBottomNavVisible = false);
      }
    } else if (delta < -3) {
      // Scrolling UP → show bottom nav
      if (!_isBottomNavVisible) {
        setState(() => _isBottomNavVisible = true);
      }
    }
    _lastOffset = currentOffset;
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _overlayStyle,
      child: Scaffold(
        backgroundColor: GrabColors.background,
        extendBody: true,
        body: Stack(
          children: [
            CustomScrollView(
              controller: _scrollController,
              slivers: [
                // Green top bar with search (scrolls away, not sticky)
                GrabTopBar(systemOverlayStyle: _overlayStyle),
                // Service grid (2-page PageView)
                const SliverToBoxAdapter(child: ServiceGrid()),
                const SliverToBoxAdapter(child: SizedBox(height: 8)),
                // VISA payment card
                const SliverToBoxAdapter(child: PaymentCard()),
                // "Order Now" section with promo cards
                const SliverToBoxAdapter(child: OrderNowSection()),
                // Recommended stores (2-column grid of 6 stores)
                const SliverToBoxAdapter(child: RecommendedStores()),
                // Extra spacing at the bottom
                const SliverToBoxAdapter(child: SizedBox(height: 80)),
              ],
            ),
            // Status bar background dynamically matches the section underneath
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: topPadding,
              child: IgnorePointer(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  color: _statusBarBgColor,
                ),
              ),
            ),
          ],
        ),
        // Floating shopping bag button
        floatingActionButton: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: GrabColors.surface,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            children: [
              const Center(
                child: Icon(
                  Icons.shopping_bag_outlined,
                  color: GrabColors.textPrimary,
                  size: 26,
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Animated bottom navigation bar
        bottomNavigationBar: AnimatedSlide(
          duration: const Duration(milliseconds: 300),
          offset: _isBottomNavVisible ? Offset.zero : const Offset(0, 1),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: _isBottomNavVisible ? 1.0 : 0.0,
            child: const GrabBottomNav(),
          ),
        ),
      ),
    );
  }
}
