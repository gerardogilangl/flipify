class ApiClients {
  // static String baseUrl = 'http://192.168.240.57:3000';
  static String baseUrl = 'http://152.42.225.246';
  static String mediaUrl = '$baseUrl/products';
  static String apiBaseUrl = '$baseUrl/api/v1';
  static String offeringUrl = '$apiBaseUrl/offering';
  static String negotiationUrl = '$offeringUrl/negotiations';
  static String negotiationNewUrl = '$negotiationUrl/new';
  static String userUrl = '$apiBaseUrl/user';
  static String categoriesUrl = '$apiBaseUrl/product-category';
  static String conditionUrl = '$apiBaseUrl/product-condition';
  static String materialUrl = '$apiBaseUrl/product-material';
  static String locationUrl = '$userUrl/update_location';
  static String wishlistUrl = '$userUrl/wishlists';
  static String wishlistNewUrl = '$wishlistUrl/new';
  static String productUrl = '$apiBaseUrl/product';
  static String uploadUrl = '$apiBaseUrl/upload';
  static String productDetaiUrl({required String id}) {
    // var buyerParams = '';
    // if (buyerId != null) {
    //   buyerParams = '?user_pid=$buyerId';
    // }
    return '$productUrl/detail/$id';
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
