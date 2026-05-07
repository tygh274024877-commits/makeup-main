import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/favorite_controller.dart';
import '../components/cartItemTile.dart';

class FavoriteScreen extends GetView<FavoriteController> {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Wishlist"), foregroundColor: Colors.black, backgroundColor: Colors.white, elevation: 0),
      body: Obx(() => ListView.builder(
        itemCount: controller.favoriteItems.length,
        itemBuilder: (context, index) => CartItemTile(
          item: controller.favoriteItems[index],
          icon: const Icon(Icons.favorite, color: Colors.red),
          OnTap: () => controller.toggleFavorite(controller.favoriteItems[index]),
        ),
      )),
    );
  }
}