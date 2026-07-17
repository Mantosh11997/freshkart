import 'package:flutter/material.dart';

import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/page_scaffold.dart';
import '../../../../core/widgets/rounded_search_bar.dart';
import '../../../../core/widgets/section_title.dart';
import '../../data/dummy_categories.dart';
import '../widgets/categories_skeleton.dart';
import '../widgets/category_grid.dart';
import '../widgets/featured_category_card.dart';

enum _CategoriesStatus { loading, ready, empty, error }

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  _CategoriesStatus _status = _CategoriesStatus.loading;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _status = _CategoriesStatus.loading);
    // Simulated fetch; replaced by a real repository in a later phase.
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _status = DummyCategories.all.isEmpty
        ? _CategoriesStatus.empty
        : _CategoriesStatus.ready);
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Categories',
      body: switch (_status) {
        _CategoriesStatus.loading => const CategoriesSkeleton(),
        _CategoriesStatus.empty => const EmptyState(
            icon: Icons.category_outlined,
            title: 'No categories yet',
            message: 'Categories will appear here once the store is stocked.',
          ),
        _CategoriesStatus.error => ErrorState(
            message: 'We could not load categories. Please try again.',
            onRetry: _load,
          ),
        _CategoriesStatus.ready => ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              const RoundedSearchBar(hint: 'Search categories'),
              const SizedBox(height: 16),
              FeaturedCategoryCard(
                category: DummyCategories.featured,
                tagline: 'Farm-fresh & pesticide free',
              ),
              const SizedBox(height: 24),
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: SectionTitle(
                  title: 'Browse by Category',
                  padding: EdgeInsets.zero,
                ),
              ),
              CategoryGrid(categories: DummyCategories.all),
            ],
          ),
      },
    );
  }
}
