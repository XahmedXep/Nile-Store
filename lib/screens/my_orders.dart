import 'package:flutter/material.dart';
import '../data/app_data.dart';

class MyOrdersPage extends StatelessWidget {
  const MyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("My Orders"),
      ),

      body: orders.isEmpty
          ? const Center(
              child: Text("No Orders Yet"),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {

                final order = orders[index];

                return Container(
                  margin:
                      const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color:
                        Theme.of(context).cardColor,
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Total: \$${order.total}",
                        style: const TextStyle(
                          fontWeight:
                              FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ...order.products.map(
                        (product) {

                          return Padding(
                            padding:
                                const EdgeInsets.only(
                                    bottom: 8),
                            child: Row(
                              children: [

                                Image.asset(
                                  product["image"],
                                  width: 50,
                                  height: 50,
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: Text(
                                    product["name"],
                                  ),
                                ),

                                Text(
                                  "x${product["quantity"]}",
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}