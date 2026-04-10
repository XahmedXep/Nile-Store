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
  {
    "name": "Headphones",
    "category": "Audio",
    "price": 120.0,
    "image": "assets/headphone.jpg"
  },
  {
    "name": "Smart Watch",
    "category": "Watches",
    "price": 200.0,
    "image": "assets/smartwatch.jpg"
  },
  {
    "name": "iPhone",
    "category": "Phones",
    "price": 999.0,
    "image": "assets/iphone.jpg"
  },
  {
    "name": "Camera",
    "category": "Cameras",
    "price": 500.0,
    "image": "assets/camera.jpg"
  },
  {
    "name": "Sunglasses",
    "category": "Eyewear",
    "price": 150.0,
    "image": "assets/sunglasses.jpg"
  },
  {
    "name": "Earbuds",
    "category": "Audio",
    "price": 80.0,
    "image": "assets/earbuds.webp"
  },
];

  @override
  Widget build(BuildContext context) {

    var filteredProducts = products.where((product) {

      final matchesCategory = selectedCategory == "All" ||
          product["category"] == selectedCategory;

      final matchesSearch = product["name"]
          .toLowerCase()
          .contains(searchText.toLowerCase());

      return matchesCategory && matchesSearch;

    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // 👋 Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Welcome back,", style: TextStyle(color: Colors.grey)),
                    Text("username", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                CircleAvatar(
                  backgroundColor: Colors.purple.withOpacity(0.1),
                  child: const Icon(Icons.notifications, color: Colors.purple),
                )
              ],
            ),

            const SizedBox(height: 20),

            // 🔍 Search
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SearchScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 10),
                    Text(
                      "Search products...",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🎯 Banner
            Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Colors.purple, Colors.deepPurple],
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Spring Sale", style: TextStyle(color: Colors.white, fontSize: 18)),
                  SizedBox(height: 5),
                  Text("Up to 50% off", style: TextStyle(color: Colors.white70)),
                  Spacer(),
                  ElevatedButton(
                    onPressed: null,
                    child: Text("Shop Now"),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🧩 Categories
            const Text("Categories", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  categoryItem(Icons.all_inbox, "All"),
                  categoryItem(Icons.headphones, "Audio"),
                  categoryItem(Icons.watch, "Watches"),
                  categoryItem(Icons.phone_android, "Phones"),
                  categoryItem(Icons.camera_alt, "Cameras"),
                  categoryItem(Icons.remove_red_eye, "Eyewear"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🛍️ Products
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Popular Products", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("See All", style: TextStyle(color: Colors.purple)),
              ],
            ),

            const SizedBox(height: 10),

            // 🔥 Grid
            GridView.builder(
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.7,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return productItem(filteredProducts[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget categoryItem(IconData icon, String text) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = text;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        width: 70,
        decoration: BoxDecoration(
          color: selectedCategory == text
              ? Colors.purple
              : Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: selectedCategory == text
                    ? Colors.white
                    : Colors.purple),
            const SizedBox(height: 5),
            Text(
              text,
              style: TextStyle(
                color: selectedCategory == text
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

Widget productItem(Map<String, dynamic> product) {

  bool isFavorite = WishlistController.wishlist
      .any((item) => item["name"] == product["name"]);

  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// 🖼️ صورة + قلب
        Stack(
          children: [
           Container(
  height: 100,
  decoration: BoxDecoration(
    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
    image: DecorationImage(
      image: AssetImage(product["image"]) as ImageProvider,
      fit: BoxFit.contain,
    ),
  ),
),

            Positioned(
              right: 5,
              top: 5,
              child: IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.purple,
                ),
                onPressed: () {
                  setState(() {
                    if (isFavorite) {
                      WishlistController.remove(product);
                    } else {
                      WishlistController.add(product);
                    }
                  });
                },
              ),
            )
          ],
        ),

        /// 📝 البيانات
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                product["name"],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 5),

              const Row(
                children: [
                  Icon(Icons.star, color: Colors.orange, size: 16),
                  Text(" 4.8 (234)", style: TextStyle(fontSize: 12)),
                ],
              ),

              const SizedBox(height: 5),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    "\$${product["price"]}",
                    style: const TextStyle(
                      color: Colors.purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                 GestureDetector(
  onTap: () {
    setState(() {
      CartController.add(product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${product["name"]} added to cart"),
        duration: const Duration(seconds: 1),
      ),
    );
  },
   child: Container(
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      color: Colors.purple,
      borderRadius: BorderRadius.circular(10),
    ),
    child: const Icon(
      Icons.shopping_cart,
      color: Colors.white,
      size: 18,
    ),
  ),
)
                ],
              )
            ],
          ),
        )
      ],
    ),
  );
}
}
