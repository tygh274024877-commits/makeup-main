import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'favorite_screen.dart'; // تأكدي من المسار
import 'cart_screen.dart'; // تأكدي من المسار

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var currentIndex = 3.obs; // خليته يبدأ من الكارت (Index 3) مثل طلبك

    List<Widget> screens = [
      const Center(child: Text("Home")),
      const FavoriteScreen(),
      const Center(child: Text("Offers")),
      const CartScreen(),
      const Center(child: Text("Account")),
    ];

    return Scaffold(
      body: Obx(() => screens[currentIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: currentIndex.value,
          onTap: (index) => currentIndex.value = index,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF075985),
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: "Wishlist",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.discount_outlined),
              label: "Offers",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: "Account",
            ),
          ],
        ),
      ),
    );
  }
}
