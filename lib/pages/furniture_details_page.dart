import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/cart_controller.dart';

class FurnitureDetailsPage extends StatelessWidget {
  final Map<String, dynamic> item;

  const FurnitureDetailsPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.put(CartController());

    RxBool isExpanded = false.obs;

    String description =
        item["description"] ??
        "This furniture piece is made with premium wood and top-quality materials. "
            "It ensures durability, comfort, and long-lasting usability. Perfect for home or office use.";

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Image + button
          Stack(
            children: [
              Container(
                height: 350,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.grey[100]),
                child: Image.asset(item["image"], fit: BoxFit.contain),
              ),
              Positioned(
                top: 40,
                left: 20,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    color: Color(0xFF547678),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.favorite_border),
                    color: Color(0xFF547678),
                    onPressed: () {},
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          //name + rating
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["name"],
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF547678),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item["subtitle"],
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 35,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.yellow[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 22),
                      const SizedBox(width: 4),
                      Text(
                        item["rating"]?.toString() ?? "4.5",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // description
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Obx(() {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isExpanded.value
                        ? description
                        : description.length > 100
                        ? description.substring(0, 100) + "..."
                        : description,
                    style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 5),
                  if (description.length > 100)
                    GestureDetector(
                      onTap: () => isExpanded.value = !isExpanded.value,
                      child: Text(
                        isExpanded.value ? "Read less" : "Read more",
                        style: const TextStyle(
                          color: Color(0xFF547678),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              );
            }),
          ),

          const SizedBox(height: 20),
          const Spacer(),

          // inc and dec
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Obx(() {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: cartController.decreaseQuantity,
                        ),
                        Text(
                          cartController.quantity.value.toString(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: cartController.increaseQuantity,
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),

          // add to cart button
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Obx(() {
              double totalPrice = cartController.totalPrice(item);

              // quantity * price

              return SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF547678),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(34),
                    ),
                  ),
                  onPressed: () {
                    cartController.addToCart(item);
                  },
                  child: Text(
                    "Add to Cart | \$${totalPrice.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
