import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/page_scaffold.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../home/data/dummy_data.dart';
import '../../../home/presentation/widgets/product_card.dart';
import '../../data/dummy_reviews.dart';
import '../widgets/info_cards.dart';
import '../widgets/product_image_carousel.dart';
import '../widgets/product_rating.dart';
import '../widgets/quantity_selector.dart';
import '../widgets/review_card.dart';
import '../widgets/sticky_action_bar.dart';
import '../widgets/weight_selector.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;
  String _weight = '500g';

  int? get _discountPercent {
    final old = widget.product.oldPrice;
    if (old == null) return null;
    return (((old - widget.product.price) / old) * 100).round();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return PageScaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                ListView(
                  padding: const EdgeInsets.only(top: 8, bottom: 24),
                  children: [
                    const SizedBox(height: 48),
                    ProductImageCarousel(product: product),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  product.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                              ),
                              const StockBadge(),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            product.weight,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                          const SizedBox(height: 8),
                          const ProductRating(
                            rating: DummyReviews.averageRating,
                            reviewCount: DummyReviews.totalReviews,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '₹${product.price.toStringAsFixed(0)}',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              if (product.oldPrice != null) ...[
                                const SizedBox(width: 8),
                                Text(
                                  '₹${product.oldPrice!.toStringAsFixed(0)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(
                                        color: AppColors.textSecondary,
                                        decoration:
                                            TextDecoration.lineThrough,
                                      ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.secondaryRed
                                        .withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '$_discountPercent% OFF',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.secondaryRed,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 12),
                          const DeliveryTimeCard(),
                          const SizedBox(height: 20),
                          Text(
                            'Select Weight',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 10),
                          WeightSelector(
                            selected: _weight,
                            onChanged: (w) => setState(() => _weight = w),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Quantity',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              QuantitySelector(
                                quantity: _quantity,
                                onChanged: (q) =>
                                    setState(() => _quantity = q),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'About this product',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Hand-picked ${product.name.toLowerCase()} sourced '
                            'directly from local farms. Harvested this morning '
                            'and delivered at peak freshness — crisp, flavorful '
                            'and free of artificial ripening.',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                  height: 1.5,
                                ),
                          ),
                          const SizedBox(height: 20),
                          const NutritionalInfoCard(),
                          const SizedBox(height: 12),
                          const StorageInstructionsCard(),
                          const SizedBox(height: 12),
                          const FreshnessGuaranteeCard(),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Reviews',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const ProductRating(
                                rating: DummyReviews.averageRating,
                                reviewCount: DummyReviews.totalReviews,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          for (final review in DummyReviews.reviews) ...[
                            ReviewCard(review: review),
                            const SizedBox(height: 10),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const SectionTitle(title: 'You May Also Like'),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 196,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: DummyData.popular.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 12),
                        itemBuilder: (context, index) =>
                            ProductCard(product: DummyData.popular[index]),
                      ),
                    ),
                  ],
                ),
                // Transparent app bar: floating back and share buttons.
                Positioned(
                  top: 8,
                  left: 16,
                  right: 16,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _CircleIconButton(
                        icon: Icons.arrow_back,
                        tooltip: 'Back',
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                      _CircleIconButton(
                        icon: Icons.share_outlined,
                        tooltip: 'Share',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          StickyActionBar(total: widget.product.price * _quantity),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: (isDark ? AppColors.surfaceDark : Colors.white)
          .withValues(alpha: 0.9),
      shape: const CircleBorder(),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Tooltip(
          message: tooltip ?? '',
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(icon, size: 20),
          ),
        ),
      ),
    );
  }
}
