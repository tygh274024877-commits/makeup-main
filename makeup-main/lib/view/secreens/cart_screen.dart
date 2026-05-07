import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/cart_controller.dart';
import '../components/cartItemTile.dart';

class CartScreen extends GetView<CartController> {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Obx(() => Text("Your Cart (${controller.cartItems.length})")), foregroundColor: Colors.black, backgroundColor: Colors.white, elevation: 0),
      body: Column(
        children: [
          // المربع الأزرق
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFF5F9FF), borderRadius: BorderRadius.circular(12)),
            child: const Text("Shipping Address: 26, Duong So 2, District 2, HCM City", style: TextStyle(color: Color(0xFF1A5A8A))),
          ),
          // القائمة المكررة
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: controller.cartItems.length,
              itemBuilder: (context, index) => CartItemTile(
                item: controller.cartItems[index],
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                OnTap: () => controller.removeItem(controller.cartItems[index]['id'].toString()),
              ),
            )),
          ),
          // زر الدفع
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF007B9D), minimumSize: const Size(double.infinity, 50)),
              child: const Text("Proceed to Checkout", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}