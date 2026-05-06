import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  String searchText = "";
  TextEditingController controller = TextEditingController();

  List<Map<String, String>> products = [
    {"name": "Headphones"},
    {"name": "Smart Watch"},
    {"name": "iPhone 17 pro max"},
    {"name": "Camera"},
    {"name": "Sunglasses"},
    {"name": "Earbuds"},
  ];

  // 🔥 لما تدوس على chip
  void selectSearch(String text) {
    setState(() {
      searchText = text;
      controller.text = text;
    });
  }

  @override
  Widget build(BuildContext context) {

    var results = products.where((product) {
      return product["name"]!
          .toLowerCase()
          .contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: controller, // 🔥 مهم
          onChanged: (value) {
            setState(() {
              searchText = value;
            });
          },
          decoration: const InputDecoration(
            hintText: "Search products...",
            border: InputBorder.none,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔥 Recent Searches
            const Text(
              "Recent Searches",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Wrap(
              children: [
                searchChip("Wireless Headphones"),
                searchChip("Running Shoes"),
                searchChip("Smart Watch"),
                searchChip("Laptop"),
              ],
            ),

            const SizedBox(height: 20),

            // 🔥 Results
            Expanded(
              child: results.isEmpty
                  ? const Center(child: Text("No results 😢"))
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(results[index]["name"]!),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔥 Chip Widget
  Widget searchChip(String text) {
    return GestureDetector(
      onTap: () {
        selectSearch(text);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        margin: const EdgeInsets.only(right: 10, bottom: 10),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.access_time, size: 16, color: Colors.grey),
            const SizedBox(width: 5),
            Text(text),
          ],
        ),
      ),
    );
  }
}