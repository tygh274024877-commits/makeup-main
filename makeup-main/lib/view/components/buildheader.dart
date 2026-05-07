import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/cart_controller.dart';

class Buildheader extends StatelessWidget {
  final bool cartview;
  final String title;
  const Buildheader({super.key, this.cartview = true, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 40, bottom: 20),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(), // تفعيل زر الرجوع
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Obx(
                    () => Text(
                      "${Get.find<CartController>().cartItems.length}",
                      style: const TextStyle(color: Colors.grey, fontSize: 18),
                    ),
                  ),
                ],
              ),
              if (cartview) _container(),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _container() {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFFF3F4F6),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Shipping Address',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF075985),
                ),
              ),
              SizedBox(height: 4),
              Text(
                '26, Duong So 2, Thao Dien Ward, District 2, HCM City',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
            ],
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            color: Color(0xFF075985),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.edit_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ],
    ),
  );
}
