import 'package:flutter/material.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final Color green = const Color(0xFF008C4A);
  final Color lightGreen = const Color(0xFFE2F2EA);
  final Color textColor = const Color(0xFF555555);

  int selectedCategory = 0;

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'Fruits',
      'image': 'assets/images/bananas.png',
    },
    {
      'name': 'Grains',
      'image': 'assets/images/grains.png',
    },
    {
      'name': 'Herbs',
      'image': 'assets/images/herbs.png',
    },
  ];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Berries',
      'price': '₹500',
      'rating': '4.5',
      'reviews': '(672)',
      'image': 'assets/images/berries.jpg',
      'favorite': false,
    },
    {
      'name': 'Tulsi',
      'price': '₹100',
      'rating': '4.9',
      'reviews': '(324)',
      'image': 'assets/images/tulsi.jpg',
      'favorite': true,
    },
    {
      'name': 'Wheat',
      'price': '₹800',
      'rating': '4.9',
      'reviews': '(526)',
      'image': 'assets/images/wheat.jpg',
      'favorite': false,
    },
    {
      'name': 'Apples',
      'price': '₹120',
      'rating': '4.2',
      'reviews': '(458)',
      'image': 'assets/images/apples.jpg',
      'favorite': false,
    },
  ];

  TextStyle textStyle({
    double size = 18,
    FontWeight weight = FontWeight.w400,
    Color? color,
  }) {
    return TextStyle(
      fontSize: size,
      fontWeight: weight,
      color: color ?? textColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(
                  bottom: 20,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    _header(),
                    _categories(),
                    _banner(),
                    _products(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================
  // HEADER
  // ============================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        28,
        28,
        28,
        30,
      ),
      child: Row(
        children: [
          Text(
            'Explore',
            style: textStyle(
              size: 38,
              weight: FontWeight.w700,
              color: green,
            ),
          ),

          const Spacer(),

          // Favorite
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: lightGreen,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite_border,
              size: 38,
              color: textColor,
            ),
          ),

          const SizedBox(width: 15),

          // Filter
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: lightGreen,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.filter_alt_outlined,
              size: 35,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }

  // ============================
  // CATEGORIES
  // ============================

  Widget _categories() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
          ),
          child: Row(
            children: [
              Text(
                'Categories',
                style: textStyle(
                  size: 28,
                  weight: FontWeight.w600,
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {},
                child: Text(
                  'View all',
                  style: textStyle(
                    size: 22,
                    weight: FontWeight.w500,
                  ).copyWith(
                    decoration:
                        TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(
              left: 28,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category =
                  categories[index];

              final bool selected =
                  selectedCategory == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                },
                child: Container(
                  width: 210,
                  margin: const EdgeInsets.only(
                    right: 12,
                  ),
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: lightGreen,
                    borderRadius:
                        BorderRadius.circular(50),
                    border: selected
                        ? Border.all(
                            color: green,
                            width: 2,
                          )
                        : null,
                  ),
                  child: Row(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          category['image'],
                          width: 76,
                          height: 76,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (
                                context,
                                error,
                                stackTrace,
                              ) {
                            return Container(
                              width: 76,
                              height: 76,
                              color:
                                  Colors.grey.shade200,
                              child: const Icon(
                                Icons.image,
                                color: Colors.grey,
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          category['name'],
                          overflow:
                              TextOverflow.ellipsis,
                          style: textStyle(
                            size: 21,
                            weight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ============================
  // BANNER
  // ============================

  Widget _banner() {
    return Padding(
      padding: const EdgeInsets.only(
        top: 40,
        left: 28,
        right: 28,
      ),
      child: ClipRRect(
        borderRadius:
            BorderRadius.circular(35),
        child: Image.asset(
          'assets/images/explore_banner.png',
          width: double.infinity,
          height: 280,
          fit: BoxFit.cover,
          errorBuilder:
              (context, error, stackTrace) {
            return Container(
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFB9D9ED),
                borderRadius:
                    BorderRadius.circular(35),
              ),
              child: const Center(
                child: Text(
                  'Add explore_banner.png\n'
                  'inside assets/images',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ============================
  // PRODUCTS
  // ============================

  Widget _products() {
    return Padding(
      padding: const EdgeInsets.only(
        top: 42,
        left: 28,
        right: 28,
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics:
            const NeverScrollableScrollPhysics(),
        itemCount: products.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 25,
          mainAxisSpacing: 28,
          childAspectRatio: 0.57,
        ),
        itemBuilder: (context, index) {
          return _productCard(
            products[index],
            index,
          );
        },
      ),
    );
  }

  // ============================
  // PRODUCT CARD
  // ============================

  Widget _productCard(
    Map<String, dynamic> product,
    int index,
  ) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(35),
              child: Image.asset(
                product['image'],
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder:
                    (
                      context,
                      error,
                      stackTrace,
                    ) {
                  return Container(
                    width: double.infinity,
                    height: 300,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius:
                          BorderRadius.circular(35),
                    ),
                    child: const Icon(
                      Icons.image_outlined,
                      size: 50,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),

            // Favorite button
            Positioned(
              top: 20,
              right: 17,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    product['favorite'] =
                        !product['favorite'];
                  });
                },
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.black
                        .withValues(alpha: 0.35),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    product['favorite']
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: product['favorite']
                        ? Colors.red
                        : Colors.white,
                    size: 33,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        Text(
          product['name'],
          style: textStyle(
            size: 26,
            weight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            Text(
              product['price'],
              style: textStyle(
                size: 24,
                weight: FontWeight.w700,
              ),
            ),

            const Spacer(),

            const Icon(
              Icons.star,
              color: Color(0xFFFFD32A),
              size: 25,
            ),

            const SizedBox(width: 5),

            Text(
              product['rating'],
              style: textStyle(
                size: 18,
                weight: FontWeight.w600,
              ),
            ),

            const SizedBox(width: 3),

            Text(
              product['reviews'],
              style: textStyle(
                size: 17,
                weight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Add to Cart
        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context)
                  .showSnackBar(
                SnackBar(
                  content: Text(
                    '${product['name']} added to cart',
                  ),
                  duration:
                      const Duration(seconds: 1),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(30),
              ),
            ),
            child: Text(
              'Add to Cart',
              style: textStyle(
                size: 19,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}