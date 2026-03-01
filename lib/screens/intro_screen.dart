import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/app_background.dart';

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
          // Background image - support both asset and network URLs
          imagePath.startsWith('http')
              ? Image.network(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFF1a1a2e),
                    child: const Center(
                      child: Icon(Icons.image_not_supported, color: Colors.white, size: 60),
                    ),
                  ),
                )
              : Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFF1a1a2e),
                    child: const Center(
                      child: Icon(Icons.image_not_supported, color: Colors.white, size: 60),
                    ),
                  ),
                ),

          // Gradient overlay - stronger at bottom
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                stops: const [0.0, 0.5, 1.0],
                colors: [
                  Colors.black.withAlpha((0.98 * 255).round()),
                  Colors.black.withAlpha((0.7 * 255).round()),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // Premium glass card content
          Positioned(
            left: 24,
            right: 24,
            bottom: 140,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, 50 * (1 - value)),
                  child: Opacity(
                    opacity: value,
                    child: child,
                  ),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha((0.12 * 255).round()),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: Colors.white.withAlpha((0.25 * 255).round()),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha((0.3 * 255).round()),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          body,
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.6,
                            color: Colors.white70,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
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

    Navigator.pushReplacementNamed(context, '/welcome');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: IntroductionScreen(
            pages: [
              _buildPage(
                title: 'Discover Your\nPerfect Cat',
                body: 'Find your ideal feline companion with detailed breed information, prices, and trusted breeders all in one place.',
                imagePath: 'https://images.pexels.com/photos/1276553/pexels-photo-1276553.jpeg?auto=compress&cs=tinysrgb&w=800',
              ),
              _buildPage(
                title: 'Browse & Learn\nMore',
                body: 'Explore comprehensive details about each breed, temperament, health records, and meet verified breeders.',
                imagePath: 'https://images.pexels.com/photos/1404825/pexels-photo-1404825.jpeg?auto=compress&cs=tinysrgb&w=800',
              ),
              _buildPage(
                title: 'Start Your\nJourney Today',
                body: 'Connect with breeders, chat with experts, and adopt your dream cat with confidence and ease.',
                imagePath: 'https://images.pexels.com/photos/2194261/pexels-photo-2194261.jpeg?auto=compress&cs=tinysrgb&w=800',
              ),
            ],
            showSkipButton: true,
            skip: const Text(
              'SKIP',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: 0.5,
              ),
            ),
            next: _button('NEXT', isPrimary: true),
            done: _button('GET STARTED', isPrimary: true),
            onDone: () => _finishIntro(context),
            onSkip: () => _finishIntro(context),
            dotsDecorator: DotsDecorator(
              color: Colors.white30,
              activeColor: Colors.white,
              size: const Size(10, 10),
              activeSize: const Size(28, 10),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              spacing: const EdgeInsets.symmetric(horizontal: 6),
            ),
            globalBackgroundColor: Colors.transparent,
            controlsPadding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          ),
        ),
      ),
    );
  }

  Widget _button(String text, {bool isPrimary = true}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.95, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
      child: Container(
        width: text == 'NEXT' ? 120 : 180,
        height: 54,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isPrimary
                ? const [
                    Color(0xFFD4734B),
                    Color(0xFFC85C3C),
                  ]
                : [
                    Colors.white.withAlpha((0.2 * 255).round()),
                    Colors.white.withAlpha((0.1 * 255).round()),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(32),
          border: !isPrimary
              ? Border.all(
                  color: Colors.white.withAlpha((0.3 * 255).round()),
                  width: 1.5,
                )
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((0.3 * 255).round()),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
            if (isPrimary)
              BoxShadow(
                color: const Color(0xFFD4734B).withAlpha((0.4 * 255).round()),
                blurRadius: 20,
                offset: const Offset(0, 12),
              ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isPrimary ? Colors.white : Colors.white70,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
