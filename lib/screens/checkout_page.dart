import 'package:flutter/material.dart';
import '../controller/order_controller.dart';

class CheckoutPage extends StatefulWidget {            
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int selectedDelivery = 0;
  int selectedPayment = 0; 

  List<Map<String, dynamic>> items = [];

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController promoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    items = OrderController.orderItems;
  }

  /// ✅ تحقق من الفورم
  bool isFormValid() {
    return nameController.text.isNotEmpty &&
        phoneController.text.isNotEmpty &&
        addressController.text.isNotEmpty &&
        cityController.text.isNotEmpty;
  }

  double getSubtotal() {
    double total = 0;

    for (var item in items) {
      double price = 0;
      int quantity = 1;

      if (item["price"] != null) {
        price = double.tryParse(item["price"].toString()) ?? 0;
      }

      if (item["quantity"] != null) {
        quantity = item["quantity"];
      }

      total += price * quantity;
    }

    return total;
  }

  double getDeliveryPrice() {
    return selectedDelivery == 0 ? 5 : 15;
  }

  double getDiscount() {
    if (promoController.text == "SALE10") {
      return 10;
    }
    return 0;
  }

  double getTotal() {
    return getSubtotal() + getDeliveryPrice() - getDiscount();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Checkout", style: TextStyle(color: Colors.black)),
        leading: const BackButton(color: Colors.black),
      ),

      body: items.isEmpty
          ? const Center(child: Text("No items in order"))
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [

                const Text("Order Items",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                const SizedBox(height: 10),

                ...items.map((item) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: AssetImage(item["image"]),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item["name"],
                                  style: const TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 5),
                              Text("\$${item["price"]}",
                                  style: const TextStyle(color: Colors.purple)),
                            ],
                          ),
                        ),
                        Text("x${item["quantity"]}",
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 10),

                buildSection(
                  icon: Icons.local_offer,
                  title: "Promo Code",
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: promoController,
                          decoration: inputStyle("Enter code"),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        style: buttonStyle(),
                        onPressed: () {
                          setState(() {});
                        },
                        child: const Text("Apply"),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                buildSection(
                  icon: Icons.local_shipping,
                  title: "Delivery Options",
                  child: Column(
                    children: [
                      deliveryItem("Standard Delivery", "3-5 days", "\$5", 0),
                      deliveryItem("Express Delivery", "1-2 days", "\$15", 1),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                buildSection(
                  icon: Icons.location_on,
                  title: "Delivery Address",
                  child: Column(
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: inputStyle("Full Name"),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: phoneController,
                        decoration: inputStyle("Phone"),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: addressController,
                        decoration: inputStyle("Address"),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: cityController,
                        decoration: inputStyle("City"),
                        onChanged: (_) => setState(() {}),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                buildSection(
                  icon: Icons.payment,
                  title: "Payment Method",
                  child: Column(
                    children: [
                      paymentItem("Cash on Delivery", Icons.money, 0),
                      paymentItem("Credit Card", Icons.credit_card, 1),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                buildSection(
                  icon: Icons.receipt,
                  title: "Order Summary",
                  child: Column(
                    children: [
                      summaryRow("Subtotal", getSubtotal()),
                      summaryRow("Delivery", getDeliveryPrice()),
                      summaryRow("Discount", -getDiscount()),
                      const Divider(),
                      summaryRow("Total", getTotal(), isTotal: true),
                    ],
                  ),
                ),

                const SizedBox(height: 80),
              ],
            ),

      /// 🔥 البوتوم الاحترافي
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
            ),
          ],
        ),
        child: GestureDetector(
          onTap: isFormValid()
              ? () {
                  print("Order Sent 🔥");
                }
              : null,
          child: Container(
            height: 55,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: isFormValid()
    ? const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xff8E2DE2), // موف فاتح
          Color(0xff4A00E0), // موف غامق
        ],
      )
                  : LinearGradient(
                      colors: [
                        Colors.grey.shade400,
                        Colors.grey.shade400,
                      ],
                    ),
            ),
            child: const Center(
              child: Text(
                "Confirm Order",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget summaryRow(String title, double value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Text(
          "\$${value.toStringAsFixed(2)}",
          style: TextStyle(
            color: isTotal ? Colors.purple : Colors.black,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget paymentItem(String title, IconData icon, int index) {
    return GestureDetector(
      onTap: () => setState(() => selectedPayment = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selectedPayment == index ? Colors.purple : Colors.grey,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.purple),
            const SizedBox(width: 10),
            Expanded(child: Text(title)),
            Icon(
              selectedPayment == index
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: Colors.purple,
            )
          ],
        ),
      ),
    );
  }

  Widget deliveryItem(String title, String sub, String price, int index) {
    return GestureDetector(
      onTap: () => setState(() => selectedDelivery = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selectedDelivery == index ? Colors.purple : Colors.grey,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selectedDelivery == index
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: Colors.purple,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(title)),
            Text(price),
          ],
        ),
      ),
    );
  }

  Widget buildSection({required IconData icon, required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.purple),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          child
        ],
      ),
    );
  }

  InputDecoration inputStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }

  ButtonStyle buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.purple,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}