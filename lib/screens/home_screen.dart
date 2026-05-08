import 'package:flutter/material.dart';
import 'package:nile_store/controller/wishlist_controller.dart';
import 'package:nile_store/screens/search_screen.dart';

import '../controller/cart_controller.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "All";
  String searchText = "";

  List<ProductModel> products = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getProducts();
  }

  Future<void> getProducts() async {
    try {
      products = await ProductService.getProducts();

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      print(e);

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    var filteredProducts = products.where((product) {
      final matchesCategory =
          selectedCategory == "All" ||
          product.category.toLowerCase() ==
              selectedCategory.toLowerCase();

      final matchesSearch = product.title
          .toLowerCase()
          .contains(searchText.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : ListView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
                children: [
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Welcome back,",
                            style:
                                TextStyle(color: Colors.grey),
                          ),
                          Text(
  FirebaseAuth.instance.currentUser
          ?.displayName ??
      "User",

  style: const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor:
                            Colors.purple.withOpacity(0.1),
                        child: const Icon(
                          Icons.notifications,
                          color: Colors.purple,
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 30),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const SearchScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color:
                            Theme.of(context).cardColor,
                        borderRadius:
                            BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(
                              isDark ? 0.2 : 0.05,
                            ),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "Search products...",
                            style: TextStyle(
                              color:
                                  Colors.grey.shade400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Categories",
                    style:
                        TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
  height: 90,
  child: ListView(
    clipBehavior: Clip.none,
    scrollDirection: Axis.horizontal,
    children: [
      categoryItem(Icons.all_inbox, "All", isDark),

      categoryItem(
        Icons.phone_android,
        "smartphone",
        isDark,
      ),

      categoryItem(
        Icons.laptop,
        "laptops",
        isDark,
      ),

      categoryItem(
        Icons.checkroom,
        "mens-shirts",
        isDark,
      ),

      categoryItem(
        Icons.face,
        "beauty",
        isDark,
      ),

      categoryItem(
        Icons.chair,
        "furniture",
        isDark,
      ),

      categoryItem(
        Icons.fastfood,
        "groceries",
        isDark,
      ),

      categoryItem(
        Icons.hiking,
        "mens-shoes",
        isDark,
        ),
        
        
      categoryItem(
        Icons.home,
        "home-decoration",
        isDark,
      ),
      
    ],
  ),
),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Popular Products",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "See All",
                        style:
                            TextStyle(color: Colors.purple),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  GridView.builder(
                    itemCount: filteredProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.7,
                    ),
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return productItem(
                        filteredProducts[index],
                        isDark,
                      );
                    },
                  ),
                ],
              ),
      ),
    );
  }

  Widget categoryItem(
      IconData icon,
      String text,
      bool isDark,
      ) {
    bool isSelected = selectedCategory == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = text;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        width: 80,
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark
                  ? Colors.white
                  : Colors.purple)
              : (isDark
                  ? Colors.purple
                  : Colors.white),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                isDark ? 0.3 : 0.1,
              ),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? (isDark
                      ? Colors.black
                      : Colors.white)
                  : (isDark
                      ? Colors.white
                      : Colors.purple),
            ),
            const SizedBox(height: 5),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected
                      ? (isDark
                          ? Colors.black
                          : Colors.white)
                      : (isDark
                          ? Colors.white
                          : Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget productItem(
      ProductModel product,
      bool isDark,
      ) {
    bool isFavorite = WishlistController.wishlist
        .any((item) => item["name"] == product.title);

    return Container(
      margin:
          const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              isDark ? 0.25 : 0.06,
            ),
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
                    color: Colors.transparent,
                    borderRadius:
                        BorderRadius.circular(15),
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(15),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Padding(
                            padding:
                                const EdgeInsets.all(10),
                            child: Image.network(
                              product.thumbnail,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(
                                      15),
                              gradient: LinearGradient(
                                begin:
                                    Alignment.topLeft,
                                end: Alignment
                                    .bottomRight,
                                colors: [
                                  Colors.black
                                      .withOpacity(0.15),
                                  Colors.transparent,
                                  Colors.transparent,
                                  Colors.black
                                      .withOpacity(0.1),
                                ],
                                stops: const [
                                  0.0,
                                  0.3,
                                  0.7,
                                  1.0
                                ],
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
                        WishlistController.remove({
                          "name": product.title,
                          "price": product.price,
                          "image": product.thumbnail,
                        });
                      } else {
                        WishlistController.add({
                          "name": product.title,
                          "price": product.price,
                          "image": product.thumbnail,
                        });
                      }
                    });
                  },
                  child: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.purple,
                  ),
                ),
              ),
            ],
          ),

          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.title,
                        maxLines: 1,
                        overflow:
                            TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.orange,
                            size: 16,
                          ),
                          Text(
                            " ${product.rating}",
                            style: const TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,
                    children: [
                      Text(
                        "\$${product.price}",
                        style: const TextStyle(
                          color: Colors.purple,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {

  bool alreadyExists = CartController.cart.any(
    (item) => item["name"] == product.title,
  );

  if (!alreadyExists) {

    CartController.add({
      "name": product.title,
      "price": product.price,
      "image": product.thumbnail,
      "quantity": 1,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "${product.title} added to cart",
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );

  } else {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "${product.title} already in cart",
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
},
                        child: Container(
                          padding:
                              const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.purple,
                            borderRadius:
                                BorderRadius.circular(
                                    10),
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
            ),
          )
        ],
      ),
    );
  }
}