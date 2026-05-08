class CartController {
  static List<Map<String, dynamic>> cart = [];

  static void add(Map<String, dynamic> product) {
    int index = cart.indexWhere((item) => item["name"] == product["name"]);

    if (index != -1) {
      // المنتج موجود → زود الكمية
      cart[index]["quantity"]++;
    } else {
      // منتج جديد
      cart.add({
        ...product,
        "quantity": 1,
      });
    }
  }

  static void remove(Map<String, dynamic> product) {
    cart.removeWhere((item) => item["name"] == product["name"]);
  }

  static void increaseQuantity(Map<String, dynamic> product) {
    int index = cart.indexWhere((item) => item["name"] == product["name"]);
    if (index != -1) {
      cart[index]["quantity"]++;
    }
  }

  static void decreaseQuantity(Map<String, dynamic> product) {
    int index = cart.indexWhere((item) => item["name"] == product["name"]);
    if (index != -1) {
      if ((cart[index]["quantity"] ?? 1) > 1) {
       cart[index]["quantity"] =
    (cart[index]["quantity"] ?? 1) - 1;;
      } else {
        cart.removeAt(index);
      }
    }
  }
}