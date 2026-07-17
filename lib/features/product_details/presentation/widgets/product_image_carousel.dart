import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../home/data/dummy_data.dart';

/// Swipeable product gallery with page dots and a favorite overlay.
/// Uses emoji placeholders until real assets land in assets/images/.
class ProductImageCarousel extends StatefulWidget {
  const ProductImageCarousel({super.key, required this.product});

  final Product product;

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  static const List<double> _tints = [0.08, 0.14, 0.2];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            SizedBox(
              height: 300,
              child: PageView.builder(
                controller: _controller,
                itemCount: _tints.length,
                onPageChanged: (page) => setState(() => _currentPage = page),
                itemBuilder: (context, index) {
                  final image = Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.freshGreen
                          .withValues(alpha: _tints[index]),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Center(
                      child: Text(
                        widget.product.emoji,
                        style: const TextStyle(fontSize: 120),
                      ),
                    ),
                  );
                  if (index != 0) return image;
                  // Hero pairs with the ProductCard thumbnail.
                  return Hero(
                    tag: 'product-image-${widget.product.name}',
                    child: image,
                  );
                },
              ),
            ),
            Positioned(
              right: 28,
              bottom: 16,
              child: Material(
                color: Colors.white,
                shape: const CircleBorder(),
                elevation: 3,
                child: InkWell(
                  onTap: () {},
                  customBorder: const CircleBorder(),
                  child: const Padding(
                    padding: EdgeInsets.all(10),
                    child: Icon(
                      Icons.favorite_border,
                      size: 22,
                      color: AppColors.secondaryRed,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_tints.length, (index) {
            final selected = index == _currentPage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: selected ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.freshGreen
                    : AppColors.freshGreen.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}
