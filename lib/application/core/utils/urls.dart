import '../../../domain/core/di/env.dart';

class Urls {
  static String baseURL = Env.instance.domainUrl;
  static String apiVersionUrl = '$baseURL/api/';

  static String isPhoneNoAvailableKey = 'isPhoneNoAvailable';

  static var apiUrl = '${Env.instance.domainUrl}/api/';

  static const String tokenRefresh = 'token-refresh';

  static const register = '/register';
  static const updateProfile = '/updateProfile';
  static const login = '/login';
  static const emailLogin = 'email-login';
  static const generateUserOtp = 'generate-user-otp';
  static const verifyUserOtp = 'verify-user-otp';
  static const getReviewsForVendors = 'get-reviews-for-vendors';
  static const getUserNotifications = 'get-user-notification';
  static const getLoggedVendorDetails = 'get-logged-vendor-details';
  static const getVendorsTransactionReport = 'get-vendors-transaction-report';
  static const logout = 'logout';
  static const changeVendorStatus = 'change-vendor-status';
  static const getAllService = 'get-all-service';
  static const registerVendor = 'register-vendor';
  static const getVendorOrderNotifications =
      'v2/get-vendor-order-notifications';
  static const getOrderCounts = 'v2/get-order-counts';
  static const vendorAcceptOrder = 'v2/vendor-accept-order';
  static const vendorMyOrders = 'v2/vendor-my-orders';
  static const vendorFinishOrder = 'v2/vendor-finish-order';
  static const assignDeliveryPartnerToOrder = 'assign-delivery-partner-to-order';
  static const getDeliveryPartners = 'get-delivery-partners';
  static const getCategoriesByVendor = 'get-categories-by-vendor';
    static const storeCategory = 'store-category';
     static const getProducts = 'get-products';
   static const markOutOfStockProduct = 'mark-out-of-stock-product';
   static const changeStatusProduct = 'change-product-status';
   static const getAProduct = 'get-a-product';
  static const storeProduct = 'store-product';
}
