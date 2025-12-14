import 'package:flutter/material.dart';
import 'package:furniturapp/controller/cart_controller.dart';
import 'package:get/get.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final CartController cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ---------------- HEADER ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Material(
                  elevation: 2,
                  shape: const CircleBorder(),
                  color: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    color: const Color(0xFF547678),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const Text(
                  "Cart",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF547678),
                  ),
                ),
                Material(
                  elevation: 2,
                  shape: const CircleBorder(),
                  color: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.delete_forever_outlined),
                    color: Color(0xFF547678),
                    onPressed: () {
                      cartController.cartItems.clear();
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // cart items
            Expanded(
              child: Obx(() {
                if (cartController.cartItems.isEmpty) {
                  return const Center(child: Text(" "));
                }

                return ListView.builder(
                  itemCount: cartController.cartItems.length,
                  itemBuilder: (context, index) {
                    final cartItem = cartController.cartItems[index];
                    final item = cartItem["item"];
                    final qty = cartItem["quantity"];

                    return Card(
                      color: Colors.white,
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Checkbx
                            Checkbox(
                              value: true,
                              activeColor: const Color(0xFF547678),
                              onChanged: (val) {},
                            ),

                            const SizedBox(width: 8),

                            // Image
                            SizedBox(
                              width: 135,
                              height: 135,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Image.asset(
                                    item["image"],
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            // name and price
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["name"],
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF547678),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Armchair",
                                    style: const TextStyle(
                                      fontSize: 16,

                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "\$${item["price"]}",
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF547678),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Inc and DEC
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove),
                                    onPressed: () =>
                                        cartController.decreaseItemQty(index),
                                  ),
                                  Text(
                                    qty.toString(),
                                    style: const TextStyle(),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add),
                                    onPressed: () =>
                                        cartController.increaseItemQty(index),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),

            const Spacer(),
            Obx(() {
              double total = 0;
              for (var cartItem in cartController.cartItems) {
                total += cartItem["item"]["price"] * cartItem["quantity"];
              }

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total (${cartController.cartItems.length} items):",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  Text(
                    "\$${total.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF547678),
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF547678),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(34),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Proceed to Checkout",
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
