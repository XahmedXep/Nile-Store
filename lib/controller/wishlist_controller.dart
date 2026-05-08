class WishlistController {
  static List<Map<String, dynamic>> wishlist = [];

  static void add(Map<String, dynamic> product) {
    if (!wishlist.any((item) => item["name"] == product["name"])) {
      wishlist.add(product);
    }
  }

  static void remove(Map<String, dynamic> product) {
    wishlist.removeWhere((item) => item["name"] == product["name"]);
  }

  static void clear() {
    wishlist.clear();
  }

  static double totalPrice() {
    return wishlist.fold(0, (sum, item) => sum + (item["price"] ?? 0));
  }
}