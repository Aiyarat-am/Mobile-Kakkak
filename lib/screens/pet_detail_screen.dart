import 'package:flutter/material.dart';
import '../widgets/app_background.dart';

class PetDetailScreen extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;
  final String gender;
  final String age;

  const PetDetailScreen({super.key, required this.name, required this.price, required this.imageUrl, required this.gender, required this.age});

  ImageProvider _imageProvider(String source) {
    if (source.startsWith('http')) {
      return NetworkImage(source);
    }
    return AssetImage(source);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              // AppBar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: const Icon(Icons.arrow_back, color: Color(0xFF1F2933)),
                    ),
                    const Spacer(),
                    const Icon(Icons.share, color: Color(0xFF1F2933)),
                  ],
                ),
              ),

              // Image
              Hero(
                tag: name,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  height: 260,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(image: _imageProvider(imageUrl), fit: BoxFit.cover),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 12, offset: const Offset(0, 6))],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Info card
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 6),
                              Text(price, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          Column(
                            children: const [
                              Icon(Icons.star, color: Colors.orange),
                              SizedBox(height: 4),
                              Text('4.8', style: TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          )
                        ],
                      ),

                      const SizedBox(height: 14),

                      Row(
                        children: [
                          _infoChip(Icons.male, gender),
                          const SizedBox(width: 8),
                          _infoChip(Icons.calendar_today, age),
                        ],
                      ),

                      const SizedBox(height: 14),

                      const Text('About', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Friendly with kids, vaccinated, and ready for adoption. Loves to play and cuddle. This pet is healthy and well-trained.'),

                      const Spacer(),

                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                              child: const Text('Adopt Now', style: TextStyle(fontSize: 16)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12)),
                            child: const Icon(Icons.chat_bubble_outline),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [Icon(icon, size: 16, color: Colors.grey), const SizedBox(width: 6), Text(label, style: const TextStyle(fontSize: 12))],
      ),
    );
  }
}
