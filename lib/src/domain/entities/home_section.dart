import 'package:equatable/equatable.dart';

import 'package:daily_needs_mobile_app/src/core/enums/index.dart';
import 'package:daily_needs_mobile_app/src/core/extensions/string_extensions.dart';

double? _parseDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value.trim());
  return null;
}

int _parseInt(dynamic value, [int fallback = 0]) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value.trim()) ?? fallback;
  return fallback;
}

/// Lightweight metadata shell returned by `GET /api/home-page/minimal`.
class HomeSectionShell extends Equatable {
  const HomeSectionShell({
    required this.id,
    this.storeId,
    required this.sectionTypeRaw,
    required this.sectionType,
    required this.title,
    this.subtitle,
    this.limit,
    this.displayOrder = 0,
  });

  final int id;
  final int? storeId;
  final String sectionTypeRaw;
  final HomeSectionType sectionType;
  final String title;
  final String? subtitle;
  final int? limit;
  final int displayOrder;

  factory HomeSectionShell.fromJson(Map<String, dynamic> json) {
    final rawType = (json['sectionType'] as String?) ?? '';
    return HomeSectionShell(
      id: _parseInt(json['id']),
      storeId: json['storeId'] != null ? _parseInt(json['storeId']) : null,
      sectionTypeRaw: rawType,
      sectionType: HomeSectionType.fromString(rawType),
      title: ((json['title'] as String?) ?? '').toTitleCase(),
      subtitle: json['subtitle'] as String?,
      limit: json['limit'] != null ? _parseInt(json['limit']) : null,
      displayOrder: _parseInt(json['displayOrder']),
    );
  }

  @override
  List<Object?> get props => [
        id,
        storeId,
        sectionTypeRaw,
        sectionType,
        title,
        subtitle,
        limit,
        displayOrder,
      ];
}

/// Slider, banner, or promo card item returned in `SLIDERS` / `BANNERS` sections.
class HomeBannerItem extends Equatable {
  const HomeBannerItem({
    required this.id,
    this.fileName,
    this.mobileFileName,
    this.navigationLink,
    this.imageUrl,
    this.mobileUrl,
  });

  final int id;
  final String? fileName;
  final String? mobileFileName;
  final String? navigationLink;
  final String? imageUrl;
  final String? mobileUrl;

  /// Prefers mobile-optimized artwork when provided by Admin, matching React mobile logic.
  String? get preferredImageUrl =>
      (mobileUrl != null && mobileUrl!.trim().isNotEmpty)
          ? mobileUrl
          : imageUrl;

  factory HomeBannerItem.fromJson(Map<String, dynamic> json) {
    return HomeBannerItem(
      id: _parseInt(json['id']),
      fileName: json['fileName'] as String?,
      mobileFileName: json['mobileFileName'] as String?,
      navigationLink: json['navigationLink'] as String?,
      imageUrl: json['imageUrl'] as String?,
      mobileUrl: json['mobileUrl'] as String?,
    );
  }

  @override
  List<Object?> get props => [
        id,
        fileName,
        mobileFileName,
        navigationLink,
        imageUrl,
        mobileUrl,
      ];
}

/// Brand item returned in `BRANDS` home sections.
class HomeBrandItem extends Equatable {
  const HomeBrandItem({
    required this.id,
    required this.name,
    required this.slug,
    this.logoUrl,
    this.bannerUrl,
    this.imageUrl,
  });

  final int id;
  final String name;
  final String slug;
  final String? logoUrl;
  final String? bannerUrl;
  final String? imageUrl;

  String? get preferredLogoUrl =>
      (logoUrl != null && logoUrl!.trim().isNotEmpty) ? logoUrl : imageUrl;

  factory HomeBrandItem.fromJson(Map<String, dynamic> json) {
    return HomeBrandItem(
      id: _parseInt(json['id']),
      name: ((json['name'] as String?) ?? '').toTitleCase(),
      slug: (json['slug'] as String?) ?? '',
      logoUrl: json['logoUrl'] as String?,
      bannerUrl: json['bannerUrl'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  @override
  List<Object?> get props => [id, name, slug, logoUrl, bannerUrl, imageUrl];
}

/// Variant pricing/stock nested inside [HomeProductItem].
class HomeProductVariant extends Equatable {
  const HomeProductVariant({
    required this.id,
    this.salePrice,
    this.comparePrice,
    this.stock = 0,
  });

  final int id;
  final double? salePrice;
  final double? comparePrice;
  final int stock;

  factory HomeProductVariant.fromJson(Map<String, dynamic> json) {
    return HomeProductVariant(
      id: _parseInt(json['id']),
      salePrice: _parseDouble(json['salePrice']),
      comparePrice: _parseDouble(json['comparePrice']),
      stock: _parseInt(json['stock']),
    );
  }

  @override
  List<Object?> get props => [id, salePrice, comparePrice, stock];
}

/// Product item returned inside `CATEGORY_PRODUCTS` home sections.
class HomeProductItem extends Equatable {
  const HomeProductItem({
    required this.id,
    required this.title,
    required this.slug,
    this.salePrice,
    this.comparePrice,
    this.thumbnail,
    this.averageRating = 0,
    this.stock = 0,
    this.variantStatus = false,
    this.variants = const [],
  });

  final int id;
  final String title;
  final String slug;
  final double? salePrice;
  final double? comparePrice;
  final String? thumbnail;
  final double averageRating;
  final int stock;
  final bool variantStatus;
  final List<HomeProductVariant> variants;

  double get effectivePrice {
    if (variants.isNotEmpty && variants.first.salePrice != null) {
      return variants.first.salePrice!;
    }
    return salePrice ?? 0.0;
  }

  double? get effectiveComparePrice {
    final compare = variants.isNotEmpty
        ? (variants.first.comparePrice ?? comparePrice)
        : comparePrice;
    if (compare != null && compare > effectivePrice) {
      return compare;
    }
    return null;
  }

  bool get inStock {
    if (variants.isNotEmpty) {
      return variants.any((v) => v.stock > 0);
    }
    return stock > 0;
  }

  factory HomeProductItem.fromJson(Map<String, dynamic> json) {
    final variantsRaw = json['variants'] as List<dynamic>?;
    final imagesRaw = json['images'] as List<dynamic>?;
    String? thumb = (json['thumbnail'] as String?) ??
        (json['thumbnailFile'] as String?);
    if ((thumb == null || thumb.trim().isEmpty) &&
        imagesRaw != null &&
        imagesRaw.isNotEmpty &&
        imagesRaw.first is Map<String, dynamic>) {
      final firstImg = imagesRaw.first as Map<String, dynamic>;
      thumb = (firstImg['thumbnailUrl'] as String?) ??
          (firstImg['imageUrl'] as String?);
    }

    return HomeProductItem(
      id: _parseInt(json['id']),
      title: ((json['title'] as String?) ?? '').toTitleCase(),
      slug: (json['slug'] as String?) ?? '',
      salePrice: _parseDouble(json['salePrice']),
      comparePrice: _parseDouble(json['comparePrice']),
      thumbnail: thumb,
      averageRating: _parseDouble(json['averageRating']) ?? 0.0,
      stock: _parseInt(json['stock']),
      variantStatus: json['variantStatus'] == true,
      variants: variantsRaw
              ?.whereType<Map<String, dynamic>>()
              .map(HomeProductVariant.fromJson)
              .toList() ??
          const [],
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        slug,
        salePrice,
        comparePrice,
        thumbnail,
        averageRating,
        stock,
        variantStatus,
        variants,
      ];
}

/// Category item returned in `CATEGORIES` and `CATEGORY_PRODUCTS` home sections.
class HomeCategoryItem extends Equatable {
  const HomeCategoryItem({
    required this.id,
    required this.name,
    required this.slug,
    this.imageUrl,
    this.bannerUrl,
    this.products = const [],
  });

  final int id;
  final String name;
  final String slug;
  final String? imageUrl;
  final String? bannerUrl;
  final List<HomeProductItem> products;

  factory HomeCategoryItem.fromJson(Map<String, dynamic> json) {
    final productsRaw = json['products'] as List<dynamic>?;
    return HomeCategoryItem(
      id: _parseInt(json['id']),
      name: ((json['name'] as String?) ?? '').toTitleCase(),
      slug: (json['slug'] as String?) ?? '',
      imageUrl: json['imageUrl'] as String?,
      bannerUrl: json['bannerUrl'] as String?,
      products: productsRaw
              ?.whereType<Map<String, dynamic>>()
              .map(HomeProductItem.fromJson)
              .toList() ??
          const [],
    );
  }

  @override
  List<Object?> get props => [id, name, slug, imageUrl, bannerUrl, products];
}

/// Full dynamic section payload returned by `GET /api/home-page/sections/:id`.
class HomeSectionData extends Equatable {
  const HomeSectionData({
    required this.id,
    required this.sectionType,
    required this.title,
    this.subtitle,
    this.limit,
    this.displayOrder = 0,
    this.sliders = const [],
    this.banners = const [],
    this.promoCard,
    this.promoCards = const [],
    this.brands = const [],
    this.categories = const [],
  });

  final int id;
  final HomeSectionType sectionType;
  final String title;
  final String? subtitle;
  final int? limit;
  final int displayOrder;
  final List<HomeBannerItem> sliders;
  final List<HomeBannerItem> banners;
  final HomeBannerItem? promoCard;
  final List<HomeBannerItem> promoCards;
  final List<HomeBrandItem> brands;
  final List<HomeCategoryItem> categories;

  List<HomeBannerItem> get allHeroItems =>
      sliders.isNotEmpty ? sliders : banners;

  HomeBannerItem? get primaryPromo =>
      promoCard ?? (promoCards.isNotEmpty ? promoCards.first : null);

  factory HomeSectionData.fromJson(Map<String, dynamic> json) {
    final slidersRaw = json['sliders'] as List<dynamic>?;
    final bannersRaw = json['banners'] as List<dynamic>?;
    final promoCardsRaw = json['promoCards'] as List<dynamic>?;
    final brandsRaw = json['brands'] as List<dynamic>?;
    final categoriesRaw = json['categories'] as List<dynamic>?;
    final promoCardRaw = json['promoCard'];

    return HomeSectionData(
      id: _parseInt(json['id']),
      sectionType: HomeSectionType.fromString(json['sectionType'] as String?),
      title: ((json['title'] as String?) ?? '').toTitleCase(),
      subtitle: json['subtitle'] as String?,
      limit: json['limit'] != null ? _parseInt(json['limit']) : null,
      displayOrder: _parseInt(json['displayOrder']),
      sliders: slidersRaw
              ?.whereType<Map<String, dynamic>>()
              .map(HomeBannerItem.fromJson)
              .toList() ??
          const [],
      banners: bannersRaw
              ?.whereType<Map<String, dynamic>>()
              .map(HomeBannerItem.fromJson)
              .toList() ??
          const [],
      promoCard: promoCardRaw is Map<String, dynamic>
          ? HomeBannerItem.fromJson(promoCardRaw)
          : null,
      promoCards: promoCardsRaw
              ?.whereType<Map<String, dynamic>>()
              .map(HomeBannerItem.fromJson)
              .toList() ??
          const [],
      brands: brandsRaw
              ?.whereType<Map<String, dynamic>>()
              .map(HomeBrandItem.fromJson)
              .toList() ??
          const [],
      categories: categoriesRaw
              ?.whereType<Map<String, dynamic>>()
              .map(HomeCategoryItem.fromJson)
              .toList() ??
          const [],
    );
  }

  @override
  List<Object?> get props => [
        id,
        sectionType,
        title,
        subtitle,
        limit,
        displayOrder,
        sliders,
        banners,
        promoCard,
        promoCards,
        brands,
        categories,
      ];
}
