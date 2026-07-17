class ProductReview {
  const ProductReview({
    required this.author,
    required this.rating,
    required this.comment,
    required this.timeAgo,
  });

  final String author;
  final double rating;
  final String comment;
  final String timeAgo;
}

class DummyReviews {
  DummyReviews._();

  static const double averageRating = 4.8;
  static const int totalReviews = 236;

  static const List<ProductReview> reviews = [
    ProductReview(
      author: 'Priya S.',
      rating: 5,
      comment: 'Super fresh and crisp — arrived within 20 minutes. '
          'Will definitely order again!',
      timeAgo: '2 days ago',
    ),
    ProductReview(
      author: 'Rahul M.',
      rating: 4.5,
      comment: 'Good quality for the price. Packaging keeps it fresh.',
      timeAgo: '1 week ago',
    ),
    ProductReview(
      author: 'Anita K.',
      rating: 5,
      comment: 'Better than my local market. Loved the organic option.',
      timeAgo: '2 weeks ago',
    ),
  ];
}
