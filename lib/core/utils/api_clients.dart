class ApiClients {
  static String baseUrl = 'https://seco.shuttleapp.rs';
  static String mediaUrl = '$baseUrl/media';
  static String apiBaseUrl = '$baseUrl/api';
  static String offeringUrl = '$apiBaseUrl/offering';
  static String negotiationUrl = '$offeringUrl/negotiations';
  static String negotiationNewUrl = '$negotiationUrl/new';
  static String userUrl = '$apiBaseUrl/user';
  static String categoriesUrl = '$apiBaseUrl/categories';
  static String locationUrl = '$userUrl/update_location';
  static String wishlistUrl = '$userUrl/wishlists';
  static String wishlistNewUrl = '$wishlistUrl/new';
  static String productsUrl = '$apiBaseUrl/products';
  static String productUrl = '$userUrl/product';
  static String uploadUrl = '$apiBaseUrl/upload';
  static String productDetaiUrl({required String id, String? buyerId}) {
    var buyerParams = '';
    if (buyerId != null) {
      buyerParams = '?user_pid=$buyerId';
    }
    return '$apiBaseUrl/product/$id$buyerParams';
  }

  static String productImageUrl({required String id}) {
    return '$uploadUrl/$id/product_image_file';
  }

  static String newProductUrl = '$productUrl/new';
  static String authUrl = '$apiBaseUrl/auth';
  static String registerUrl = '$authUrl/register';
  static String loginUrl = '$authUrl/login';
  static String verifyUrl = '$authUrl/verify';
}
