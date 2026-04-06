import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
    
    // Start animation
    _controller.forward();
    
    // Auth redirect will be handled by GoRouter redirect logic,
    // so we don't strictly need to navigate away from this screen in a timer,
    // but we can let GoRouter know it's time to evaluate after the animation.
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        // Simple fallback if router doesn't redirect automatically.
        // Or we use this to push to login manually.
        context.go('/login');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The theme background color takes care of the screen color.
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Generated Globe Icon
            Image.asset(
              'assets/images/globe.png',
              width: 120,
              height: 120,
            ),
            const SizedBox(height: 24),
            // Fading ExchangeYear Text
            FadeTransition(
              opacity: _fadeAnimation,
              child: Text(
                'ExchangeYear',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
