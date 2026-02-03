import 'package:flutter/material.dart';
import 'profile_screen.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../constant/my_constant.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });

    // Navigate to ProfileScreen when profile tab is tapped
    if (index == 3) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const ProfileScreen()),
      );
    }
    
    // Navigate back to HomeScreen when home tab is tapped
    if (index == 0) {
      Navigator.of(context).popUntil(
        (route) => route.isFirst,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(gradient: blueGradient),
        child: Column(
          children: [
            // --- ส่วน AppBar ปรับให้เหมือนรูป ---
            AppBar(
              backgroundColor: Colors.transparent, // ทำให้ใสเพื่อให้กลืนกับพื้นหลัง
              elevation: 0, // ลบเงา
              toolbarHeight: 70, // เพิ่มความสูงหน่อย
              leading: Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.location_on_outlined, color: Colors.grey),
                ),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Row(
                    children: [
                      Text(
                        'Kp Genteng Cibadak',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold),
                      ),
                      Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 20),
                    ],
                  ),
                  Text(
                    'Indonesia',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.notifications_outlined, color: Colors.grey),
                  ),
                ),
              ],
            ),
            // --- ส่วน Body ---
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start, // จัดชิดซ้าย
                    children: [
              
              // 1. Banner สีฟ้า
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF6BA3D0),  // ฟ้าเข้มตัดเหลา
                      const Color(0xFFADD8E6),  // ฟ้าอ่อน
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '40% off on\ncat adoption',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                            ),
                            child: const Text('Explore', style: TextStyle(color: Color(0xFF6BA3D0))),
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Image.network(
                        'https://cdn-icons-png.flaticon.com/512/616/616430.png', // รูปแมวตัวอย่าง
                        fit: BoxFit.contain,
                        height: 100,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 2. Categories Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Categories',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'See more',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),

              // 3. Category Chips (แนวนอน)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryChip("All", true),
                    _buildCategoryChip("Cats", false),
                    _buildCategoryChip("Bird", false),
                    _buildCategoryChip("Fishes", false),
                    _buildCategoryChip("Horses", false),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 4. Grid สินค้า (ใช้ Wrap หรือ GridView)
              // ใช้ Wrap เพื่อให้ง่ายต่อการวางใน Column โดยไม่ต้องกำหนด height
              Wrap( 
                spacing: 16,
                runSpacing: 16,
                children: [
                  _buildPetCard(
                    'Cat Nocca', 
                    '\$80', 
                    'https://images.pexels.com/photos/45201/kitty-cat-kitten-pet-45201.jpeg?auto=compress&cs=tinysrgb&w=600',
                    'Female', 
                    '3 years'
                  ),
                  _buildPetCard(
                    'Dona Olas', 
                    '\$98', 
                    'https://images.pexels.com/photos/104827/cat-pet-animal-domestic-104827.jpeg?auto=compress&cs=tinysrgb&w=600',
                    'Male', 
                    '2 years'
                  ),
                  _buildPetCard(
                    'Zebra Finch', 
                    '\$45', 
                    'https://images.pexels.com/photos/3601456/pexels-photo-3601456.jpeg?auto=compress&cs=tinysrgb&w=600',
                    'Male', 
                    '1 year'
                  ),
                   _buildPetCard(
                    'Beagle Puppy', 
                    '\$120', 
                    'https://images.pexels.com/photos/1108099/pexels-photo-1108099.jpeg?auto=compress&cs=tinysrgb&w=600',
                    'Male', 
                    '4 months'
                  ),
                ],
              ),
              const SizedBox(height: 20), // พื้นที่ว่างด้านล่าง
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // --- BottomNavigationBar คงเดิมแต่ปรับสีนิดหน่อย ---
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,
      ),
    );
  }

  // ฟังก์ชันย่อยสำหรับสร้างปุ่มหมวดหมู่ (Chips)
  Widget _buildCategoryChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isSelected ? null : Border.all(color: Colors.grey.shade200),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // ฟังก์ชันย่อยสำหรับสร้างการ์ดสัตว์เลี้ยง
  Widget _buildPetCard(String name, String price, String imageUrl, String gender, String age) {
    return Container(
      width: (MediaQuery.of(context).size.width - 48) / 2, // คำนวณความกว้างให้พอดี 2 คอลัมน์
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha((0.05 * 255).round()),
            spreadRadius: 2,
            blurRadius: 10,
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // รูปภาพ
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFFF0F0F0), // สีพื้นหลังรูป
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),
          // ชื่อ
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          // ราคา
          Text(
            price,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          // Tags: Gender, Age
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange.withAlpha((0.1 * 255).round()),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(gender, style: const TextStyle(fontSize: 10, color: Colors.orange)),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.withAlpha((0.1 * 255).round()),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(age, style: const TextStyle(fontSize: 10, color: Colors.blue)),
              ),
            ],
          )
        ],
      ),
    );
  }
}