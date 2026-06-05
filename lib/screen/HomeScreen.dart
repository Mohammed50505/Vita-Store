import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "الكل";

  final List<String> categories = [
    "الكل",
    "فساتين",
    "أحذية",
    "إكسسوارات",
  ];

  final Map<String, List<Map<String, String>>> products = {
    "فساتين": [
      {
        "name": "فستان صيفي",
        "image":
            "https://images.pexels.com/photos/1488463/pexels-photo-1488463.jpeg"
      },
      {
        "name": "فستان سهرة",
        "image":
            "https://images.pexels.com/photos/1926769/pexels-photo-1926769.jpeg"
      },
    ],
    "أحذية": [
      {
        "name": "حذاء رياضي",
        "image":
            "https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg"
      },
      {
        "name": "حذاء كاجوال",
        "image":
            "https://images.pexels.com/photos/1598505/pexels-photo-1598505.jpeg"
      },
    ],
    "إكسسوارات": [
      {
        "name": "ساعة يد",
        "image":
            "https://images.pexels.com/photos/277390/pexels-photo-277390.jpeg"
      },
      {
        "name": "حقيبة يد",
        "image":
            "https://images.pexels.com/photos/1152077/pexels-photo-1152077.jpeg"
      },
    ],
  };

  List<Map<String, String>> get filteredProducts {
    if (selectedCategory == "الكل") {
      return products.values.expand((e) => e).toList();
    } else {
      return products[selectedCategory] ?? [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Vita Store",
          style: GoogleFonts.tajawal(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "ابحثي عن منتج...",
                  border: InputBorder.none,
                  icon: Icon(Icons.search),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🟢 Categories
            SizedBox(
              height: 45,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: categories.map((cat) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = cat;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(left: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),
                      decoration: BoxDecoration(
                        color: selectedCategory == cat
                            ? const Color(0xFFFAD0C9)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        cat,
                        style: GoogleFonts.tajawal(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "المنتجات",
              style: GoogleFonts.tajawal(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // 🛍️ Grid
            Expanded(
              child: GridView.builder(
                itemCount: filteredProducts.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.network(
                              product["image"]!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (c, e, s) => const Icon(
                                Icons.image_not_supported,
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product["name"]!,
                                style: GoogleFonts.tajawal(
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "350 ر.س",
                                style: GoogleFonts.tajawal(
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFFFAD0C9),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}