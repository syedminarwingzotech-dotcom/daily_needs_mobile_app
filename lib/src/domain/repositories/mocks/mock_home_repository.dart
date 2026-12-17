import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/api_error.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/home_section.dart';
import 'package:daily_needs_mobile_app/src/domain/entities/result.dart';
import 'package:daily_needs_mobile_app/src/domain/repositories/home_repository.dart';

/// Mock implementation of [IHomeRepository] for `--dart-define=USE_MOCKS=true`
/// and deterministic widget tests.
class MockHomeRepository implements IHomeRepository {
  MockHomeRepository({
    this.shouldFailMinimal = false,
  });

  final bool shouldFailMinimal;

  static const List<HomeSectionShell> _mockShells = [
    HomeSectionShell(
      id: 43,
      sectionTypeRaw: 'SLIDERS',
      sectionType: HomeSectionType.sliders,
      title: 'Home Sliders',
      displayOrder: 0,
    ),
    HomeSectionShell(
      id: 49,
      sectionTypeRaw: 'CATEGORIES',
      sectionType: HomeSectionType.categories,
      title: 'Shop by category',
      displayOrder: 1,
    ),
    HomeSectionShell(
      id: 48,
      sectionTypeRaw: 'BRANDS',
      sectionType: HomeSectionType.brands,
      title: 'Top brands',
      displayOrder: 2,
    ),
    HomeSectionShell(
      id: 45,
      sectionTypeRaw: 'CATEGORY_PRODUCTS',
      sectionType: HomeSectionType.categoryProducts,
      title: 'Best sellers',
      displayOrder: 3,
    ),
  ];

  static final Map<int, HomeSectionData> _mockSections = {
    43: const HomeSectionData(
      id: 43,
      sectionType: HomeSectionType.sliders,
      title: 'Home Sliders',
      sliders: [
        HomeBannerItem(
          id: 11,
          navigationLink: '/collections/condiments',
        ),
        HomeBannerItem(
          id: 12,
          navigationLink: '/collections/sweets-and-snacks',
        ),
      ],
      promoCard: HomeBannerItem(
        id: 12,
        navigationLink: '/contact',
      ),
    ),
    49: const HomeSectionData(
      id: 49,
      sectionType: HomeSectionType.categories,
      title: 'Shop by category',
      categories: [
        HomeCategoryItem(id: 1, name: 'Grocery', slug: 'grocery'),
        HomeCategoryItem(id: 2, name: 'Beauty', slug: 'beauty'),
        HomeCategoryItem(id: 3, name: 'Wellness', slug: 'wellness'),
        HomeCategoryItem(id: 4, name: 'Care', slug: 'care'),
      ],
    ),
    48: const HomeSectionData(
      id: 48,
      sectionType: HomeSectionType.brands,
      title: 'Top brands',
      brands: [
        HomeBrandItem(id: 374, name: 'Dabur', slug: 'dabur'),
        HomeBrandItem(id: 7, name: 'Himalaya', slug: 'himalaya'),
        HomeBrandItem(id: 8, name: 'Patanjali', slug: 'patanjali'),
      ],
    ),
    45: const HomeSectionData(
      id: 45,
      sectionType: HomeSectionType.categoryProducts,
      title: 'Best sellers',
      categories: [
        HomeCategoryItem(
          id: 74,
          name: 'Ayurvedic Care',
          slug: 'ayurvedic-care',
          products: [
            HomeProductItem(
              id: 70278,
              title: 'Herbal shampoo',
              slug: 'herbal-shampoo',
              salePrice: 8.99,
              stock: 25,
            ),
            HomeProductItem(
              id: 70279,
              title: 'Natural honey',
              slug: 'natural-honey',
              salePrice: 12.99,
              comparePrice: 15.99,
              stock: 15,
            ),
          ],
        ),
      ],
    ),
  };

  @override
  Future<Result<List<HomeSectionShell>>> getHomePageMinimal() async {
    if (shouldFailMinimal) {
      return Failure(APIError.networkError());
    }
    return Success(_mockShells);
  }

  @override
  Future<Result<HomeSectionData>> getHomePageSectionById(int id) async {
    final section = _mockSections[id];
    if (section != null) {
      return Success(section);
    }
    return Success(
      HomeSectionData(
        id: id,
        sectionType: HomeSectionType.unknown,
        title: 'Section $id',
      ),
    );
  }
}
