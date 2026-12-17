/// Dynamic admin-configured section types returned by `/api/home-page/minimal`
/// and `/api/home-page/sections/:id`.
enum HomeSectionType {
  sliders,
  banners,
  categories,
  brands,
  categoryProducts,
  unknown;

  static HomeSectionType fromString(String? raw) {
    switch ((raw ?? '').trim().toUpperCase()) {
      case 'SLIDERS':
        return HomeSectionType.sliders;
      case 'BANNERS':
        return HomeSectionType.banners;
      case 'CATEGORIES':
        return HomeSectionType.categories;
      case 'BRANDS':
        return HomeSectionType.brands;
      case 'CATEGORY_PRODUCTS':
        return HomeSectionType.categoryProducts;
      default:
        return HomeSectionType.unknown;
    }
  }
}
