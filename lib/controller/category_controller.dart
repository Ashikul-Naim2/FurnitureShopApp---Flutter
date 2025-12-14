import 'package:get/get.dart';

class FurnitureController extends GetxController {
  // selected category index
  var selectedIndex = 0.obs;

  // sample data
  List<String> categories = ["Arm Chair", "Cupboards", "Tables", "Lamps"];

  // sub-items for each category
  Map<String, List<Map<String, dynamic>>> furnitureData = {
    "Arm Chair": [
      {
        "name": "Modern Chair",
        "subtitle": "Arm Chair",
        "price": 120,
        "image": "lib/images/sofa.png",
      },
      {
        "name": "Minimalist Chair",
        "subtitle": "Arm Chair",
        "price": 150,
        "image": "lib/images/chair.png",
      },
      {
        "name": "Royal Sofa",
        "subtitle": "Luxury Sofa",
        "price": 500,
        "image": "lib/images/sofa 2.png",
      },
    ],
  };

  void selectCategory(int index) {
    selectedIndex.value = index;
  }
}
