/// Customer-facing API paths matching `ecommerce-api/routes/index.js`.
class ApiEndpoints {
  ApiEndpoints._();

  // Health & startup configuration
  static const String health = '/health';
  static const String generalSettings = '/general-settings';
  static const String promotionalMessages = '/promotional-messages';
  static const String storeAddress = '/store-address';

  // Auth
  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String authCheckEmail = '/auth/check-email';

  // Countries, currencies & shipping
  static const String shippingPolicies = '/shipping';
  static const String countryOptions = '/shipping/country-options';
  static const String countries = '/countries';
  static const String currencies = '/currencies';

  // Home & catalog
  static const String homePage = '/home-page';
  static const String homePageMinimal = '/home-page/minimal';
  static String homePageSectionById(int id) => '/home-page/sections/$id';
  static const String homePageSections = '/home-page-sections';
  static const String banners = '/banners';
  static const String sliders = '/sliders';
  static const String homeCategories = '/home-categories';
  static const String secondaryHomeCategories = '/secondary-home-categories';
  static const String megaMenu = '/mega-menu';
  static const String homeBrands = '/home-brands';
  static const String brands = '/brands';
  static const String products = '/products';
  static const String productSearch = '/products/search';
  static const String productSearchSuggestion = '/products/search-suggestion';
  static const String topSellingProducts = '/products/top-selling';
  static const String crazyDeals = '/products/crazy-deals';
  static const String categoryProducts = '/category-products';

  // User account, cart, wishlist, addresses & orders
  static const String userProfile = '/users';
  static const String forgotPassword = '/users/forgot-password';
  static const String verifyPassword = '/users/verify-password';
  static const String changePassword = '/users/change-password';
  static const String cart = '/users/cart';
  static const String cartDelete = '/users/cart-delete';
  static const String cartClear = '/users/cart-clear';
  static const String wishlist = '/users/wishlist';
  static const String defaultAddress = '/users/default-address';
  static const String addresses = '/users/address';
  static const String orders = '/users/orders';
  static const String orderSummary = '/users/order-summary';

  // Checkout, coupons, CMS & support
  static const String paymentMethods = '/payment-methods';
  static const String stripe = '/stripe';
  static String couponByCode(String code) => '/coupon/code/$code';
  static const String pages = '/pages';
  static const String contactUs = '/contact-us';
}
