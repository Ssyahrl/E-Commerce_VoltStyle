import 'dart:async';
import 'package:flutter/material.dart';
import 'package:infinite_carousel/infinite_carousel.dart';
import 'product_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  late InfiniteScrollController _carouselController;
  Timer? _autoScrollTimer;

  final List<String> bannerImages = [
    "assets/Banner.png",
    "assets/Banner2.png",
    "assets/Banner3.png",
  ];

  final List<Map<String, dynamic>> products = [
    {
      "name": "Viktus 15",
      "price": "Rp13.000.000",
      "discountPrice": "Rp11.500.000",
      "image": "assets/Viktus.png",
      "description":
          "Celana kulot flare model terbaru, nyaman dipakai dan cocok untuk acara santai.",
    },

    {
      "name": "Pc Gaming",
      "price": "Rp15.000.000",
      "discountPrice": "Rp13.500.000",
      "image": "assets/Pc.png",
      "description":
          "PC rakitan ini dirancang untuk memberikan keseimbangan antara performa tinggi, efisiensi daya, dan tampilan elegan. Dengan komponen kelas menengah ke atas, komputer ini mampu menjalankan berbagai kebutuhan berat seperti gaming AAA, rendering video, desain grafis, dan multitasking profesional tanpa hambatan. Spesifikasi utama: Prosesor AMD Ryzen 5 7600 atau Intel Core i5-13400F, RAM 32GB DDR5, SSD NVMe 1TB, GPU NVIDIA RTX 4060 atau Radeon RX 7700 XT, PSU 650W 80+ Bronze, dan casing tempered glass dengan pencahayaan RGB. Cocok untuk gamer, content creator, dan profesional IT yang membutuhkan performa cepat, stabil, dan dapat di-upgrade di masa depan.",
    },
    {
      "name": "Casual Shirt",
      "price": "Rp120.000",
      "discountPrice": "Rp95.000",
      "image": "assets/Casual.png",
      "description":
          "Kemeja kasual bahan lembut dan adem, cocok untuk kegiatan sehari-hari.",
    },
    {
      "name": "Gaming Monitor",
      "price": "Rp4.500.000",
      "discountPrice": "Rp4.000.000",
      "image": "assets/Legion.png",
      "description":
          "Monitor 27 inci dengan refresh rate 165Hz, desain modern, ideal untuk gaming.",
    },
  ];

  @override
  void initState() {
    super.initState();
    _carouselController = InfiniteScrollController();

    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        _carouselController.nextItem();
      }
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _carouselController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.grey.shade50,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.location_on, color: Colors.brown),
                      SizedBox(width: 5),
                      Text(
                        "Indonesia",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                  Row(
                    children: const [
                      Icon(Icons.search, size: 28),
                      SizedBox(width: 15),
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.brown,
                        child: Icon(Icons.shopping_bag, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔹 Carousel Banner
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 180,
                    child: InfiniteCarousel.builder(
                      itemCount: bannerImages.length,
                      itemExtent: MediaQuery.of(context).size.width * 0.9,
                      center: true,
                      loop: true,
                      controller: _carouselController,
                      onIndexChanged: (index) {
                        setState(() {
                          _currentIndex = index % bannerImages.length;
                        });
                      },
                      itemBuilder: (context, itemIndex, realIndex) {
                        final imagePath = bannerImages[itemIndex];
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 5.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: DecorationImage(
                              image: AssetImage(imagePath),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF822F),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  "Shop Now",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: bannerImages.asMap().entries.map((entry) {
                      return GestureDetector(
                        onTap: () {
                          _carouselController.animateToItem(entry.key);
                          setState(() => _currentIndex = entry.key);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: _currentIndex == entry.key ? 16.0 : 8.0,
                          height: 8.0,
                          margin: const EdgeInsets.symmetric(horizontal: 3.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: _currentIndex == entry.key
                                ? Colors.brown
                                : Colors.brown.withOpacity(0.3),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            // 🔹 Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Category",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text("See All", style: TextStyle(color: Colors.brown)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  categoryItem(Icons.emoji_people, "T-Shirt"),
                  categoryItem(Icons.shopping_bag, "Pant"),
                  categoryItem(Icons.checkroom, "Dress"),
                  categoryItem(Icons.wallet_travel, "Jacket"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Flash Sale Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Flash Sale",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Row(
                    children: [
                      Text("Closing in: ", style: TextStyle(color: Colors.red)),
                      Text(
                        "02:12:56",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 🔹 Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  tabButton("All", true),
                  tabButton("Newest", false),
                  tabButton("Popular", false),
                  tabButton("Man", false),
                  tabButton("Woman", false),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Product Grid
            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return productCard(product, context);
              },
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  // 🔹 Category Item Widget
  static Widget categoryItem(IconData icon, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.brown.shade100,
          child: Icon(icon, color: Colors.brown, size: 28),
        ),
        const SizedBox(height: 6),
        Text(title),
      ],
    );
  }

  // 🔹 Tab Button Widget
  static Widget tabButton(String text, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? Colors.brown : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.brown),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.brown,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // 🔹 Product Card Widget (✅ Aman Null + Harga Coret + Promo)
  static Widget productCard(
    Map<String, dynamic> product,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailPage(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.asset(
                  product["image"] ?? "assets/placeholder.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                product["name"] ?? "No Name",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (product["discountPrice"] != null)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product["price"] ?? "",
                          style: const TextStyle(
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        Text(
                          product["discountPrice"] ?? "",
                          style: const TextStyle(
                            color: Colors.brown,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    )
                  else
                    Text(
                      product["price"] ?? "",
                      style: const TextStyle(
                        color: Colors.brown,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
