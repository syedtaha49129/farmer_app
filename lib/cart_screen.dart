import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final Color green = const Color(0xFF008C45);
  final Color darkText = const Color(0xFF555555);
  final Color borderColor = const Color(0xFFE7E7E7);

  int quantity = 1;

  final String productName = 'Pomegranate';
  final int productPrice = 100;

  // -------------------------
  // TOTAL CALCULATIONS
  // -------------------------

  int get originalPrice => productPrice * quantity;

  int get delivery => 40;

  int get gst => 18;

  int get discount => 20;

  int get total =>
      originalPrice + delivery + gst - discount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            34,
            28,
            34,
            30,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              _productCard(),

              const SizedBox(height: 52),

              _couponCard(),

              const SizedBox(height: 60),

              _invoice(),

              const SizedBox(height: 58),

              _shippingTitle(),

              const SizedBox(height: 22),

              _shippingCard(),

              const SizedBox(height: 52),

              _deliveryInstructions(),

              const SizedBox(height: 25),

              _checkoutButton(),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // PRODUCT CARD
  // =====================================================

  Widget _productCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        24,
        24,
        24,
        23,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: borderColor,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // PRODUCT IMAGE
              ClipOval(
                child: Image.asset(
                  'assets/images/pomegranate.jpg',
                  width: 105,
                  height: 105,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (
                        context,
                        error,
                        stackTrace,
                      ) {
                    return Container(
                      width: 105,
                      height: 105,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.image_outlined,
                        size: 40,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 20),

              // PRODUCT NAME
              Expanded(
                child: Text(
                  productName,
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.w500,
                    color: darkText,
                  ),
                ),
              ),

              // PRICE
              Text(
                '₹$productPrice',
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.w700,
                  color: green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          Row(
            children: [
              GestureDetector(
                onTap: () {
                  if (quantity > 1) {
                    setState(() {
                      quantity--;
                    });
                  }
                },
                child: Text(
                  'Add more Items',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w500,
                    color: green,
                    decoration:
                        TextDecoration.underline,
                  ),
                ),
              ),

              const Spacer(),

              // QUANTITY
              Container(
                height: 70,
                width: 175,
                decoration: BoxDecoration(
                  color: green,
                  borderRadius:
                      BorderRadius.circular(40),
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    _quantityButton(
                      '-',
                      () {
                        if (quantity > 1) {
                          setState(() {
                            quantity--;
                          });
                        }
                      },
                    ),

                    const SizedBox(width: 20),

                    Text(
                      '$quantity',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 27,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(width: 20),

                    _quantityButton(
                      '+',
                      () {
                        setState(() {
                          quantity++;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quantityButton(
    String text,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // =====================================================
  // COUPON
  // =====================================================

  Widget _couponCard() {
    return GestureDetector(
      onTap: () {
        _showCouponDialog();
      },
      child: Container(
        width: double.infinity,
        height: 110,
        padding: const EdgeInsets.symmetric(
          horizontal: 34,
        ),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: borderColor,
            width: 1.5,
          ),
        ),
        child: Text(
          'Apply Coupon',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w600,
            color: green,
          ),
        ),
      ),
    );
  }

  // =====================================================
  // COUPON DIALOG
  // =====================================================

  void _showCouponDialog() {
    final controller =
        TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Apply Coupon',
          ),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter coupon code',
              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(12),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: green,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
              ),
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Coupon applied!',
                    ),
                  ),
                );
              },
              child: const Text(
                'Apply',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // =====================================================
  // INVOICE
  // =====================================================

  Widget _invoice() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          'Invoice',
          style: TextStyle(
            fontSize: 31,
            fontWeight: FontWeight.w500,
            color: darkText,
          ),
        ),

        const SizedBox(height: 24),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(
            24,
            25,
            24,
            28,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: borderColor,
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              _invoiceRow(
                'Original Price',
                '₹$originalPrice',
              ),

              const SizedBox(height: 24),

              _invoiceRow(
                'Delivery',
                '+$delivery',
                valueColor: Colors.red.shade700,
              ),

              const SizedBox(height: 24),

              _invoiceRow(
                'GST',
                '+$gst',
                valueColor: Colors.red.shade700,
              ),

              const SizedBox(height: 24),

              _invoiceRow(
                'Discount',
                '₹$discount',
              ),

              const SizedBox(height: 25),

              _invoiceRow(
                'Total',
                '₹$total',
                isTotal: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _invoiceRow(
    String title,
    String value, {
    Color? valueColor,
    bool isTotal = false,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 31 : 27,
            fontWeight: isTotal
                ? FontWeight.w500
                : FontWeight.w400,
            color: isTotal
                ? green
                : darkText,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 31 : 27,
            fontWeight: isTotal
                ? FontWeight.w600
                : FontWeight.w400,
            color: valueColor ??
                (isTotal
                    ? green
                    : darkText),
          ),
        ),
      ],
    );
  }

  // =====================================================
  // SHIPPING TITLE
  // =====================================================

  Widget _shippingTitle() {
    return Row(
      children: [
        Text(
          'Shipping Details',
          style: TextStyle(
            fontSize: 31,
            fontWeight: FontWeight.w500,
            color: darkText,
          ),
        ),

        const Spacer(),

        GestureDetector(
          onTap: () {
            _editShipping();
          },
          child: Text(
            'Edit',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w500,
              color: darkText,
              decoration:
                  TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  // =====================================================
  // SHIPPING CARD
  // =====================================================

  Widget _shippingCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        24,
        28,
        24,
        28,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: borderColor,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Michael Miller',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                    color: darkText,
                  ),
                ),
              ),

              GestureDetector(
                onTap: () {
                  _selectAddressType();
                },
                child: Row(
                  children: [
                    Text(
                      'Home',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight:
                            FontWeight.w500,
                        color: green,
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: green,
                      size: 34,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Text(
            '70 Washington Square South, New York,\n'
            'NY 10012, United States',
            style: TextStyle(
              fontSize: 23,
              height: 1.45,
              color: darkText,
            ),
          ),

          const SizedBox(height: 22),

          Text(
            '+91 12345 67890',
            style: TextStyle(
              fontSize: 23,
              color: darkText,
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // EDIT SHIPPING
  // =====================================================

  void _editShipping() {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Shipping details can be edited here.',
        ),
      ),
    );
  }

  // =====================================================
  // ADDRESS TYPE
  // =====================================================

  void _selectAddressType() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  Icons.home,
                  color: green,
                ),
                title:
                    const Text('Home'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.work,
                  color: green,
                ),
                title:
                    const Text('Work'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // =====================================================
  // DELIVERY INSTRUCTIONS
  // =====================================================

  Widget _deliveryInstructions() {
    return GestureDetector(
      onTap: () {
        _addDeliveryInstructions();
      },
      child: Container(
        width: double.infinity,
        height: 110,
        padding: const EdgeInsets.symmetric(
          horizontal: 34,
        ),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: borderColor,
            width: 1.5,
          ),
        ),
        child: Text(
          'Add Delivery Instructions',
          style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w600,
            color: green,
          ),
        ),
      ),
    );
  }

  // =====================================================
  // DELIVERY DIALOG
  // =====================================================

  void _addDeliveryInstructions() {
    final controller =
        TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Delivery Instructions',
          ),
          content: TextField(
            controller: controller,
            maxLines: 4,
            decoration:
                const InputDecoration(
              hintText:
                  'Example: Leave at the door',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: green,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
              ),
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Delivery instructions saved.',
                    ),
                  ),
                );
              },
              child: const Text(
                'Save',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // =====================================================
  // CHECKOUT BUTTON
  // =====================================================

  Widget _checkoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 90,
      child: ElevatedButton(
        onPressed: () {
          _proceedToCheckout();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: green,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(50),
          ),
        ),
        child: const Text(
          'Proceed to Checkout',
          style: TextStyle(
            fontSize: 29,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // =====================================================
  // CHECKOUT ACTION
  // =====================================================

  void _proceedToCheckout() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Order Summary',
          ),
          content: Text(
            'Your total is ₹$total.\n\n'
            'Proceed with your order?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: green,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
              ),
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Order placed successfully!',
                    ),
                  ),
                );
              },
              child: const Text(
                'Confirm',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}