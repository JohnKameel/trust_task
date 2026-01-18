class ApiEndpoints {
  static const String baseUrl = 'https://dushkaburger.com/wp-json';
  static const String getGuest = '$baseUrl/guestcart/v1/guestid';
  static const String getCategories = '$baseUrl/custom-api/v1/categories';
  static String getProductDetails(int productId) =>
      '$baseUrl/custom-api/v1/products?product_id=$productId';
  static String getProductExtra(int productId2) =>
      '$baseUrl/proaddon/v1/get2/?product_id2=$productId2';
  static String getCart(String guestId) =>
      '$baseUrl/guestcart/v1/cart?guest_id=$guestId';
  static const String addToCart = '$baseUrl/guestcart/v1/cart';
  static const String deleteCartItem = '$baseUrl/guestcart/v1/cart';
}
