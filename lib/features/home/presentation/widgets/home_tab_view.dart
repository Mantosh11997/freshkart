import 'package:flutter/material.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../data/dummy_data.dart';
import 'category_list.dart';
import 'home_search_bar.dart';
import 'home_skeleton.dart';
import 'product_section.dart';
import 'promo_banner_carousel.dart';

enum _HomeStatus { loading, ready, empty, error }

class HomeTabView extends StatefulWidget {
  const HomeTabView({super.key});

  @override
  State<HomeTabView> createState() => _HomeTabViewState();
}

class _HomeTabViewState extends State<HomeTabView> {
  _HomeStatus _status = _HomeStatus.loading;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _status = _HomeStatus.loading);
    // Simulated fetch; replaced by a real repository in a later phase.
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() => _status =
        DummyData.freshToday.isEmpty ? _HomeStatus.empty : _HomeStatus.ready);
  }

  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (mounted) setState(() => _status = _HomeStatus.ready);
  }

  @override
  Widget build(BuildContext context) {
    switch (_status) {
      case _HomeStatus.loading:
        return const HomeSkeleton();
      case _HomeStatus.empty:
        return const EmptyState(
          icon: Icons.storefront_outlined,
          title: 'No products yet',
          message: 'Check back soon — fresh stock is on its way.',
        );
      case _HomeStatus.error:
        return ErrorState(
          message: 'We could not load the store. Please try again.',
          onRetry: _load,
        );
      case _HomeStatus.ready:
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              const _AnimatedSection(
                index: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: HomeSearchBar(),
                ),
              ),
              const SizedBox(height: 16),
              const _AnimatedSection(index: 1, child: PromoBannerCarousel()),
              const SizedBox(height: 20),
              const _AnimatedSection(
                index: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16, bottom: 10),
                      child: Text(
                        'Shop by Category',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                    ),
                    CategoryList(),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _AnimatedSection(
                index: 3,
                child: ProductSection(
                  title: 'Fresh Today',
                  products: DummyData.freshToday,
                ),
              ),
              const SizedBox(height: 16),
              _AnimatedSection(
                index: 4,
                child: ProductSection(
                  title: 'Popular Vegetables',
                  products: DummyData.popular,
                ),
              ),
              const SizedBox(height: 16),
              _AnimatedSection(
                index: 5,
                child: ProductSection(
                  title: 'Organic Picks',
                  products: DummyData.organic,
                ),
              ),
              const SizedBox(height: 16),
              _AnimatedSection(
                index: 6,
                child: ProductSection(
                  title: 'Seasonal Vegetables',
                  products: DummyData.seasonal,
                ),
              ),
              const SizedBox(height: 16),
              _AnimatedSection(
                index: 7,
                child: ProductSection(
                  title: 'Best Sellers',
                  products: DummyData.bestSellers,
                ),
              ),
              const SizedBox(height: 16),
              _AnimatedSection(
                index: 8,
                child: ProductSection(
                  title: 'Recently Viewed',
                  products: DummyData.recentlyViewed,
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        );
    }
  }
}

/// Fades and slides a section in, staggered by its position on the page.
class _AnimatedSection extends StatelessWidget {
  const _AnimatedSection({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 350 + index * 90),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
