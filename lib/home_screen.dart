import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Color green = const Color(0xFF008C4A);
  final Color lightGreen = const Color(0xFFE2F2EA);
  final Color textColor = const Color(0xFF555555);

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
    },
    {
      'name': 'Tulsi',
      'price': '₹100',
      'rating': '4.9',
      'reviews': '(324)',
      'image': 'assets/images/tulsi.jpg',
    },
    {
      'name': 'Milk',
      'price': '₹70',
      'rating': '4.9',
      'reviews': '(560)',
      'image': 'assets/images/milk.jpg',
    },
    {
      'name': 'Tomatos',
      'price': '₹50',
      'rating': '4.7',
      'reviews': '(874)',
      'image': 'assets/images/tomatoes.jpg',
    },
  ];

  final List<bool> favourites = [
    false,
    true,
    false,
    false,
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
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(),
                    _searchBar(),
                    _banner(),
                    _categories(),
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

  // =========================
  // HEADER
  // =========================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        27,
        25,
        27,
        20,
      ),
      child: Row(
        children: [
          Text(
            'Farmers',
            style: textStyle(
              size: 38,
              weight: FontWeight.w700,
              color: green,
            ),
          ),

          const Spacer(),

          // Coins
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(
              horizontal: 17,
            ),
            decoration: BoxDecoration(
              color: lightGreen,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: green,
                      width: 3,
                    ),
                  ),
                  child: Icon(
                    Icons.attach_money,
                    color: green,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '50',
                  style: textStyle(
                    size: 22,
                    weight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 15),

          // Notification
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: lightGreen,
              shape: BoxShape.circle,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.notifications_none_rounded,
                  size: 35,
                  color: textColor,
                ),
                Positioned(
                  top: 18,
                  right: 19,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: green,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // SEARCH BAR
  // =========================

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 28,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 82,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                border: Border.all(
                  color: const Color(0xFFE4E4E4),
                  width: 1.5,
                ),
              ),
              child: TextField(
                style: textStyle(
                  size: 20,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search..',
                  hintStyle: textStyle(
                    size: 20,
                    color: Colors.grey.shade500,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 38,
                    color: Color(0xFF555555),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(
                    vertical: 24,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 25),

          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: lightGreen,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.tune,
              size: 38,
              color: green,
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // BANNER
  // =========================

  Widget _banner() {
    return Column(
      children: [
        const SizedBox(height: 40),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 28,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Image.asset(
              'assets/images/banner.png',
              width: double.infinity,
              height: 278,
              fit: BoxFit.cover,
              errorBuilder:
                  (context, error, stackTrace) {
                return Container(
                  height: 278,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEBC7),
                    borderRadius:
                        BorderRadius.circular(40),
                  ),
                  child: Center(
                    child: Text(
                      'Add banner.png\ninside assets/images',
                      textAlign: TextAlign.center,
                      style: textStyle(
                        size: 18,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 15),

        Row(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            _dot(false),
            _dot(false),
            _dot(true),
            _dot(false),
            _dot(false),
          ],
        ),
      ],
    );
  }

  Widget _dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 5,
      ),
      width: active ? 12 : 10,
      height: active ? 12 : 10,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active
            ? green
            : const Color(0xFFD5D5D5),
      ),
    );
  }

  // =========================
  // CATEGORIES
  // =========================

  Widget _categories() {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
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

                Text(
                  'View all',
                  style: textStyle(
                    size: 22,
                    weight: FontWeight.w500,
                  ).copyWith(
                    decoration:
                        TextDecoration.underline,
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
              padding:
                  const EdgeInsets.only(left: 28),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category =
                    categories[index];

                return Container(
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
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // PRODUCTS
  // =========================

  Widget _products() {
    return Padding(
      padding: const EdgeInsets.only(
        top: 42,
        left: 28,
        right: 28,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'Browse Products',
                style: textStyle(
                  size: 28,
                  weight: FontWeight.w600,
                ),
              ),

              const Spacer(),

              Text(
                'View all',
                style: textStyle(
                  size: 22,
                  weight: FontWeight.w500,
                ).copyWith(
                  decoration:
                      TextDecoration.underline,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          GridView.builder(
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 25,
              mainAxisSpacing: 28,
              childAspectRatio: 0.62,
            ),
            itemBuilder: (context, index) {
              return _productCard(
                products[index],
                index,
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================
  // PRODUCT CARD
  // =========================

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
                height: 295,
                fit: BoxFit.cover,
                errorBuilder:
                    (
                      context,
                      error,
                      stackTrace,
                    ) {
                  return Container(
                    width: double.infinity,
                    height: 295,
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

            // Favourite
            Positioned(
              top: 20,
              right: 17,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    favourites[index] =
                        !favourites[index];
                  });
                },
                child: Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.black
                        .withValues(alpha: 0.45),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    favourites[index]
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: favourites[index]
                        ? Colors.red
                        : Colors.white,
                    size: 33,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 15),

        Text(
          product['name'],
          style: textStyle(
            size: 26,
            weight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 10),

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
      ],
    );
  }
}