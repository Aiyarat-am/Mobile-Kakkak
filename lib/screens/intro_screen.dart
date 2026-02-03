import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constant/my_constant.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  PageViewModel _buildPage({
    required String title,
    required String body,
    required String imagePath,
  }) {
    return PageViewModel(
      title: '',
      body: '',
      image: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(Icons.broken_image, color: Colors.white, size: 60),
            ),
          ),

          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withAlpha((0.95 * 255).round()),
                  Colors.black.withAlpha((0.6 * 255).round()),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // Glass content
          Positioned(
            left: 20,
            right: 20,
            bottom: 130,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha((0.1 * 255).round()),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withAlpha((0.2 * 255).round()),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        body,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      decoration: const PageDecoration(
        fullScreen: true,
        imagePadding: EdgeInsets.zero,
      ),
    );
  }

  Future<void> _finishIntro(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenIntro', true);

    if (!context.mounted) return;

    Navigator.pushReplacementNamed(context, '/signin');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: blueGradient),
        child: SafeArea(
          child: IntroductionScreen(
          pages: [
            _buildPage(
              title: 'FIND YOUR PERFECT CAT',
              body:
                  'ค้นหาแมวที่ใช่สำหรับคุณ พร้อมข้อมูลสายพันธุ์ ราคา และรายละเอียดครบถ้วนในที่เดียว',
              imagePath: 'lib/images/page-1.png',
            ),
            _buildPage(
              title: 'HEALTHY & TRUSTED',
              body:
                  'ทุกตัวผ่านการตรวจสุขภาพ มีประวัติชัดเจน พร้อมรับประกันความปลอดภัยจากฟาร์มที่เชื่อถือได้',
              imagePath: 'lib/images/page-2.png',
            ),
            _buildPage(
              title: 'ADOPT WITH CONFIDENCE',
              body:
                  'ระบบแชทและดูตัวจริงออนไลน์ ช่วยให้การเลือกน้องแมวเป็นเรื่องง่ายและมั่นใจกว่าที่เคย',
              imagePath: 'lib/images/page-3.png',
            ),
          ],

          showSkipButton: true,
          skip: const Text(
            'SKIP',
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),

          next: _button('NEXT'),
          done: _button('GET STARTED'),

          onDone: () => _finishIntro(context),
          onSkip: () => _finishIntro(context),

          dotsDecorator: DotsDecorator(
            color: Colors.white30,
            activeColor: const Color(0xFF8E3FFD),
            size: const Size(8, 8),
            activeSize: const Size(26, 8),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          globalBackgroundColor: Colors.black,
          controlsPadding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
          ),
        ),
      ),
    );
  }

  Widget _button(String text) {
    return Container(
      width: text == 'NEXT' ? 110 : 160,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF8E3FFD),
            Color(0xFF5A2DDA),
          ],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.4 * 255).round()),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
