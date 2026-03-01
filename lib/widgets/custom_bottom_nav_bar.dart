import 'package:flutter/material.dart';
import '../screens/profile_screen.dart';
import '../screens/product_screen.dart';
import '../screens/sell_cat_screen.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        onTap(index);

        if (index == currentIndex) return;

        // Navigation logic
        if (index == 0) {
          // Home - stay on home screen, don't pop
          if (ModalRoute.of(context)?.settings.name != '/home') {
            Navigator.of(context).pushReplacementNamed('/home');
          }
        } else if (index == 1) {
          // Sell cat
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SellCatScreen()),
          );
        } else if (index == 2) {
          // Product
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ProductScreen()),
          );
        } else if (index == 3) {
          // Profile
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          );
        }
      },
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Sell'),
        BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Menu'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}
