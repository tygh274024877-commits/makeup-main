import 'package:get/get.dart';

class FavoriteController extends GetxController {
  var favoriteItems = <Map<String, dynamic>>[].obs;

  void toggleFavorite(Map<String, dynamic> product) {
    if (favoriteItems.any((item) => item['id'] == product['id'])) {
      favoriteItems.removeWhere((item) => item['id'] == product['id']);
    } else {
      favoriteItems.add(product);
    }
  }
}