class ApiClients {
  // static String baseUrl = 'http://192.168.240.57:3000';
  static String baseUrl = 'http://152.42.225.246';
  static String mediaUrl = '$baseUrl/products';
  static String mediaShippingUrl = '$baseUrl/shipping_method';
  static String apiBaseUrl = '$baseUrl/api/v1';
  static String offeringUrl = '$apiBaseUrl/offering';
  static String negotiationUrl = '$offeringUrl/negotiations';
  static String negotiationNewUrl = '$negotiationUrl/new';
  static String userUrl = '$apiBaseUrl/user';
  static String deliveryDeliveryUrl = '$apiBaseUrl/delivery-address';
  static String shippingMethodUrl = '$apiBaseUrl/shipping_method';
  static String categoriesUrl = '$apiBaseUrl/product-category';
  static String conditionUrl = '$apiBaseUrl/product-condition';
  static String materialUrl = '$apiBaseUrl/product-material';
  static String locationUrl = '$userUrl/update_location';
  static String wishlistUrl = '$apiBaseUrl/wishlist';
  static String wishlistNewUrl = '$wishlistUrl/new';
  static String productUrl = '$apiBaseUrl/product';
  static String uploadUrl = '$apiBaseUrl/upload';
  static String orderUrl = '$apiBaseUrl/orders';
  static String orderSellerUrl = '$orderUrl/seller-list';
  static String orderListUrl = '$orderUrl/list';
  static String productDetaiUrl({required String id, String? chatId}) {
    var chatQuery = '';
    if (chatId != null) {
      chatQuery = '?chatId=$chatId';
    }
    return '$productUrl/detail/$id$chatQuery';
  }

  static String productImageUrl({required String id}) {
    return '$uploadUrl/$id/product_image_file';
  }

  static String newProductUrl = '$productUrl/new';
  static String authUrl = '$apiBaseUrl/authentication';
  static String registerUrl = '$apiBaseUrl/registration';
  static String loginUrl = '$authUrl/login';
  static String verifyUrl = '$authUrl/verify';
}
