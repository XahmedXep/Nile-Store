import 'package:flutter/material.dart';
import '../controller/order_controller.dart';
import '../controller/cart_controller.dart';
import '../data/app_data.dart';
import '../models/order_model.dart';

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

  bool isFormValid() {
    return nameController.text.isNotEmpty &&
        phoneController.text.isNotEmpty &&
        addressController.text.isNotEmpty &&
        cityController.text.isNotEmpty;
  }

  double getSubtotal() {
    double total = 0;

    for (var item in items) {
      double price = double.tryParse(item["price"].toString()) ?? 0;
      int quantity = item["quantity"] ?? 1;

      total += price * quantity;
    }

    return total;
  }

  double getDeliveryPrice() => selectedDelivery == 0 ? 5 : 15;

  double getDiscount() {
    return promoController.text == "SALE10" ? 10 : 0;
  }

  double getTotal() =>
      getSubtotal() + getDeliveryPrice() - getDiscount();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          "Checkout",
          style: TextStyle(
            color: theme.textTheme.bodyLarge?.color,
          ),
        ),
        leading: Icon(
          Icons.arrow_back,
          color: theme.textTheme.bodyLarge?.color,
        ),
      ),

      body: items.isEmpty
          ? Center(
              child: Text(
                "No items in order",
                style: TextStyle(
                  color: theme.textTheme.bodyMedium?.color,
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [

                Text(
                  "Order Items",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),

                const SizedBox(height: 10),

                ...items.map((item) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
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
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              Text(
                                item["name"],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: theme.textTheme.bodyLarge?.color,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                "\$${item["price"]}",
                                style: const TextStyle(
                                  color: Colors.purple,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Text(
                          "x${item["quantity"]}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.textTheme.bodyMedium?.color,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 10),

                buildSection(
                  context,
                  icon: Icons.local_offer,
                  title: "Promo Code",
                  child: Row(
                    children: [

                      Expanded(
                        child: TextField(
                          controller: promoController,
                          style: TextStyle(
                            color:
                                theme.textTheme.bodyMedium?.color,
                          ),
                          decoration:
                              inputStyle(context, "Enter code"),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),

                      const SizedBox(width: 10),

                      ElevatedButton(
                        style: buttonStyle(),
                        onPressed: () => setState(() {}),
                        child: const Text("Apply"),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                buildSection(
                  context,
                  icon: Icons.local_shipping,
                  title: "Delivery Options",
                  child: Column(
                    children: [
                      deliveryItem(
                        context,
                        "Standard Delivery",
                        "\$5",
                        0,
                      ),

                      deliveryItem(
                        context,
                        "Express Delivery",
                        "\$15",
                        1,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                buildSection(
                  context,
                  icon: Icons.location_on,
                  title: "Delivery Address",
                  child: Column(
                    children: [

                      textField(
                        context,
                        nameController,
                        "Full Name",
                      ),

                      textField(
                        context,
                        phoneController,
                        "Phone",
                      ),

                      textField(
                        context,
                        addressController,
                        "Address",
                      ),

                      textField(
                        context,
                        cityController,
                        "City",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                buildSection(
                  context,
                  icon: Icons.payment,
                  title: "Payment Method",
                  child: Column(
                    children: [

                      paymentItem(
                        context,
                        "Cash on Delivery",
                        Icons.money,
                        0,
                      ),

                      paymentItem(
                        context,
                        "Credit Card",
                        Icons.credit_card,
                        1,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                buildSection(
                  context,
                  icon: Icons.receipt,
                  title: "Order Summary",
                  child: Column(
                    children: [

                      summaryRow(
                        context,
                        "Subtotal",
                        getSubtotal(),
                      ),

                      summaryRow(
                        context,
                        "Delivery",
                        getDeliveryPrice(),
                      ),

                      summaryRow(
                        context,
                        "Discount",
                        -getDiscount(),
                      ),

                      const Divider(),

                      summaryRow(
                        context,
                        "Total",
                        getTotal(),
                        isTotal: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 80),
              ],
            ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.cardColor,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
            ),
          ],
        ),
        child: GestureDetector(
          onTap: isFormValid()
              ? () {

                  orders.add(
                    OrderModel(
                      products: List.from(items),
                      total: getTotal(),
                      date: DateTime.now(),
                    ),
                  );

                  OrderController.orderItems.clear();

                  CartController.cart.clear();

                  setState(() {
                    items.clear();
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Order Confirmed Successfully",
                      ),
                    ),
                  );

                  Navigator.pop(context);
                }
              : null,
          child: Container(
            height: 55,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: isFormValid()
                  ? const LinearGradient(
                      colors: [
                        Color(0xff8E2DE2),
                        Color(0xff4A00E0),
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
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget textField(
    BuildContext context,
    controller,
    hint,
  ) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        style: TextStyle(
          color: theme.textTheme.bodyMedium?.color,
        ),
        decoration: inputStyle(context, hint),
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  Widget summaryRow(
    BuildContext context,
    String title,
    double value, {
    bool isTotal = false,
  }) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [

        Text(
          title,
          style: TextStyle(
            color: theme.textTheme.bodyMedium?.color,
          ),
        ),

        Text(
          "\$${value.toStringAsFixed(2)}",
          style: TextStyle(
            color: isTotal
                ? Colors.purple
                : theme.textTheme.bodyMedium?.color,
            fontWeight:
                isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget paymentItem(
    BuildContext context,
    String title,
    IconData icon,
    int index,
  ) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () =>
          setState(() => selectedPayment = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selectedPayment == index
                ? Colors.purple
                : Colors.grey,
            width: 2,
          ),
        ),
        child: Row(
          children: [

            Icon(
              icon,
              color: Colors.purple,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color:
                      theme.textTheme.bodyMedium?.color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget deliveryItem(
    BuildContext context,
    String title,
    String price,
    int index,
  ) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () =>
          setState(() => selectedDelivery = index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selectedDelivery == index
                ? Colors.purple
                : Colors.grey,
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

            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color:
                      theme.textTheme.bodyMedium?.color,
                ),
              ),
            ),

            Text(
              price,
              style: TextStyle(
                color: theme.textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Icon(
                icon,
                color: Colors.purple,
              ),

              const SizedBox(width: 8),

              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: theme.textTheme.bodyLarge?.color,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          child,
        ],
      ),
    );
  }

  InputDecoration inputStyle(
    BuildContext context,
    String hint,
  ) {
    final theme = Theme.of(context);

    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: theme.hintColor,
      ),
      filled: true,
      fillColor: theme.cardColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
    );
  }

  ButtonStyle buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.purple,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 15,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}