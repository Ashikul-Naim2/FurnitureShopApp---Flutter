import 'package:get/get.dart';

class CartController extends GetxController {
  var cartItems = <Map<String, dynamic>>[].obs;
  var quantity = 1.obs; // used ONLY in details page

  // Increase quantity in details page
  void increaseQuantity() => quantity.value++;

  // Decrease quantity in details page
  void decreaseQuantity() {
    if (quantity.value > 1) quantity.value--;
  }

  // Add item to cart
  void addToCart(Map<String, dynamic> item) {
    int index = cartItems.indexWhere(
      (element) => element['item']['name'] == item['name'],
    );

    if (index != -1) {
      cartItems[index]['quantity'] += quantity.value;
    } else {
      cartItems.add({
        "item": item,
        "quantity": quantity.value,
        "selected": true,
      });
    }

    cartItems.refresh();
    quantity.value = 1;
  }

  //  Increase quantity of a cart item
  void increaseItemQty(int index) {
    cartItems[index]['quantity']++;
    cartItems.refresh();
  }

  //  Decrease quantity of a cart item
  void decreaseItemQty(int index) {
    if (cartItems[index]['quantity'] > 1) {
      cartItems[index]['quantity']--;
    } else {
      cartItems.removeAt(index);
    }
    cartItems.refresh();
  }

  // Toggle checkbox
  void toggleSelection(int index) {
    cartItems[index]['selected'] = !cartItems[index]['selected'];
    cartItems.refresh();
  }

  // Total price of current selection
  double totalPrice(Map<String, dynamic> item) =>
      (item["price"] * quantity.value);
}
