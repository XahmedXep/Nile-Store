import 'package:flutter/material.dart';
import 'package:nile_store/controller/wishlist_controller.dart';
import 'package:nile_store/screens/search_screen.dart';
import '../controller/cart_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "All";
  String searchText = "";

  List<Map<String, dynamic>> products = [
    {"name": "Headphones","category": "Audio","price": 120.0,"image": "assets/headphone.jpg"},
    {"name": "Smart Watch","category": "Watches","price": 200.0,"image": "assets/smartwatch.jpg"},
    {"name": "iPhone 17 Pro Max","category": "Phones","price": 1300.0,"image": "assets/apple-iphone-17-pro-deep-blue-official-image.webp"},
    {"name": "iPhone 16","category": "Phones","price": 1000.0,"image": "assets/apple-iphone-16-black-1_2.jpg"},
    {"name": "iPhone 16 Pro","category": "Phones","price": 1100.0,"image": "assets/iPhone-16-Pro-Egypt-2.webp"},
    {"name": "iPhone 16 Pro Max","category": "Phones","price": 1200.0,"image": "assets/iPhone-16-Pro-max.webp"},
    {"name": "iPhone 17","category": "Phones","price": 1100.0,"image": "assets/iPhone-17-removebg-preview.png"},
    {"name": "iPhone 17 Pro","category": "Phones","price": 1250.0,"image": "assets/iPhone-17 pro.jpg"},
    {"name": "Camera","category": "Cameras","price": 500.0,"image": "assets/camera.jpg"},
    {"name": "Sunglasses","category": "Eyewear","price": 50.0,"image": "assets/sunglasses.jpg"},
    {"name": "Earbuds pro","category": "Audio","price": 250.0,"image": "assets/earbuds.webp"},
  ];

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    var filteredProducts = products.where((product) {
      final matchesCategory =
          selectedCategory == "All" || product["category"] == selectedCategory;
      final matchesSearch =
          product["name"].toLowerCase().contains(searchText.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Welcome back,", style: TextStyle(color: Colors.grey)),
                    Text("username",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                CircleAvatar(
                  backgroundColor: Colors.purple.withOpacity(0.1),
                  child: const Icon(Icons.notifications, color: Colors.purple),
                )
              ],
            ),

            const SizedBox(height: 30),

            GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SearchScreen()));
              },
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey.shade400),
                    const SizedBox(width: 10),
                    Text("Search products...",
                        style: TextStyle(color: Colors.grey.shade400)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text("Categories",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            SizedBox(
              height: 90,
              child: ListView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                children: [
                  categoryItem(Icons.all_inbox, "All", isDark),
                  categoryItem(Icons.headphones, "Audio", isDark),
                  categoryItem(Icons.watch, "Watches", isDark),
                  categoryItem(Icons.phone_android, "Phones", isDark),
                  categoryItem(Icons.camera_alt, "Cameras", isDark),
                  categoryItem(Icons.remove_red_eye, "Eyewear", isDark),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Popular Products",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("See All", style: TextStyle(color: Colors.purple)),
              ],
            ),

            const SizedBox(height: 10),

            GridView.builder(
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return productItem(filteredProducts[index], isDark);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget categoryItem(IconData icon, String text, bool isDark) {
    bool isSelected = selectedCategory == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = text;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        width: 75,
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? Colors.white : Colors.purple)
              : (isDark ? Colors.purple : Colors.white),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? (isDark ? Colors.black : Colors.white)
                  : (isDark ? Colors.white : Colors.purple),
            ),
            const SizedBox(height: 5),
            Text(
              text,
              style: TextStyle(
                color: isSelected
                    ? (isDark ? Colors.black : Colors.white)
                    : (isDark ? Colors.white : Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget productItem(Map<String, dynamic> product, bool isDark) {
    bool isFavorite = WishlistController.wishlist
        .any((item) => item["name"] == product["name"]);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [

          Stack(
            children: [
              Padding(
  padding: const EdgeInsets.all(6),
  child: Container(
    width: double.infinity,
    height: 130,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [

          /// 🔥 الصورة
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Image.asset(
                product["image"],
                fit: BoxFit.contain,
              ),
            ),
          ),

          /// 🔥 INNER SHADOW (الجزء المهم)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.black.withOpacity(0.15),
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black.withOpacity(0.1),
                  ],
                  stops: const [0.0, 0.3, 0.7, 1.0],
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ),
),

              Positioned(
                right: 8,
                top: 8,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isFavorite) {
                        WishlistController.remove(product);
                      } else {
                        WishlistController.add(product);
                      }
                    });
                  },
                  child: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: Colors.purple,
                  ),
                ),
              ),
            ],
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product["name"],
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      const Row(
                        children: [
                          Icon(Icons.star, color: Colors.orange, size: 16),
                          Text(" 4.8 (234)", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("\$${product["price"]}",
                          style: const TextStyle(
                              color: Colors.purple,
                              fontWeight: FontWeight.bold)),
                      GestureDetector(
                        onTap: () {
                          CartController.add(product);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.purple,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.shopping_cart,
                              color: Colors.white, size: 18),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}