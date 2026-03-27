import 'package:flutter/material.dart';
import '../controller/cart_controller.dart';
import '../controller/order_controller.dart'; // ✅ جديد
import '../screens/checkout_page.dart'; // ✅ جديد

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  double getTotal() {
    double total = 0;
    for (var item in CartController.cart) {
      double price = (item["price"] ?? 0).toDouble();
int quantity = item["quantity"] ?? 1;

total += price * quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Shopping Cart",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.shopping_cart, color: Colors.purple),
          )
        ],
      ),

      body: Column(
        children: [

          /// 🛒 المنتجات
          Expanded(
            child: CartController.cart.isEmpty
                ? const Center(child: Text("Cart is empty"))
                : ListView(
                    padding: const EdgeInsets.all(12),
                    children: [

                      ...CartController.cart.map((product) {
                        return cartItem(product);
                      }).toList(),

                      const SizedBox(height: 10),

                      /// Promo Code
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.local_offer, color: Colors.purple),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: "Enter promo code",
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const Text(
                              "Apply",
                              style: TextStyle(color: Colors.purple),
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 15),

                      /// Order Summary
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.receipt, color: Colors.purple),
                                SizedBox(width: 8),
                                Text(
                                  "Order Summary",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
                            const SizedBox(height: 15),
                            summaryRow("Subtotal", "\$${getTotal().toStringAsFixed(2)}"),
                            summaryRow("Shipping", "\$10.00"),
                            summaryRow("Discount", "-\$15.00"),
                            const Divider(),
                            summaryRow(
                              "Total",
                              "\$${(getTotal() + 10 - 15).toStringAsFixed(2)}",
                              isTotal: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),

          /// ✅ زرار Checkout (المهم)
          Container(
            padding: const EdgeInsets.all(15),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: Colors.purple,
              ),
              onPressed: () {

                /// 🛑 لو الكارت فاضي
                if (CartController.cart.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Cart is empty")),
                  );
                  return;
                }

                /// 📦 نقل المنتجات للـ Checkout
                OrderController.orderItems = List.from(CartController.cart);

                /// 🚀 الانتقال
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CheckoutPage(),
                  ),
                );
              },
              child: const Text(
                "Proceed to Checkout",
                style: TextStyle(fontSize: 16),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 🧩 عنصر المنتج
  Widget cartItem(Map<String, dynamic> product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [

          /// صورة
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(product["image"]),
                fit: BoxFit.contain,
              ),
            ),
          ),

          const SizedBox(width: 10),

          /// البيانات
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product["name"],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  "\$${product["price"]}",
                  style: const TextStyle(color: Colors.purple),
                ),
                const SizedBox(height: 8),

                Row(
                  children: [

                    GestureDetector(
                      onTap: () {
                        setState(() {
                          CartController.decreaseQuantity(product);
                        });
                      },
                      child: quantityButton(Icons.remove),
                    ),

                    const SizedBox(width: 10),
                    Text("${product["quantity"]}"),
                    const SizedBox(width: 10),

                    GestureDetector(
                      onTap: () {
                        setState(() {
                          CartController.increaseQuantity(product);
                        });
                      },
                      child: quantityButton(Icons.add),
                    ),
                  ],
                )
              ],
            ),
          ),

          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              setState(() {
                CartController.remove(product);
              });
            },
          )
        ],
      ),
    );
  }

  Widget quantityButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 16),
    );
  }

  Widget summaryRow(String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(
              color: isTotal ? Colors.purple : Colors.black,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}