import 'package:get/get.dart';
import '../model/static.dart';

class CartController extends GetxController {
  var cartItems = <Map<String, dynamic>>[...dummyData].obs;

  double get totalPrice => cartItems.fold(0.0, (sum, item) => sum + double.parse(item['price'].toString()));

  void removeItem(String id) => cartItems.removeWhere((item) => item['id'].toString() == id);
}