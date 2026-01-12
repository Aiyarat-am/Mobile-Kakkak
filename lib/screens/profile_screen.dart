import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            /// Profile Image
            const CircleAvatar(
              radius: 48,
              backgroundImage: NetworkImage(
                'https://m.media-amazon.com/images/I/81t4Vd1J56L._SY466_.jpg',
              ),
            ),

            const SizedBox(height: 12),
            const Text(
              'Aiyarat AMT',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              's6603051624113@kmutnb.ac.th',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 14),

            /// Edit Profile Button
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {},
              child: const Text(
                'Edit Profile',
                style: TextStyle(color: Colors.black),
              ),
            ),

            const SizedBox(height: 30),

            /// ===== Section 1 =====
            _menuItem(Icons.settings, 'Settings'),
            _menuItem(Icons.shopping_bag, 'My Orders'),

            _divider(),

            /// ===== Section 2 =====
            _menuItem(Icons.location_on, 'Address'),
            _menuItem(Icons.lock, 'Change Password'),

            _divider(),

            /// ===== Section 3 =====
            _menuItem(Icons.help_outline, 'Help & Support'),

            _divider(),

            /// Logout
            _menuItem(
              Icons.logout,
              'Log out',
              iconColor: Colors.red,
              textColor: Colors.red,
              showArrow: false,
            ),
          ],
        ),
      ),

      /// Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }

  /// Menu Item (จัดให้อยู่ตรงกลาง)
  Widget _menuItem(
    IconData icon,
    String title, {
    Color iconColor = Colors.black,
    Color textColor = Colors.black,
    bool showArrow = true,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        height: 50,
        child: Stack(
          children: [
            /// Center content
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: iconColor, size: 22),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(fontSize: 16, color: textColor),
                ),
              ],
            ),

            /// Arrow on the right
            if (showArrow)
              const Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Divider บาง ๆ
  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Divider(
        thickness: 0.6,
        color: Colors.grey.shade300,
      ),
    );
  }
}
