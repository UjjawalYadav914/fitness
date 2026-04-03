import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:my_fitness/screens/auth/login_screen.dart' show LoginScreen;

import '../../const/images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  late AnimationController _controller;

  late Animation<double> _scale;
  late Animation<double> _pulse;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    /// 🔥 Zoom → back settle
    _scale = TweenSequence([
      TweenSequenceItem(
        tween: Tween(begin: 0.5, end: 3.5)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 3.5, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_controller);

    /// ❤️ Heartbeat pulse
    _pulse = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    /// 🔥 Text fade
    _textOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );

    /// 🔥 Text slide
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );

    _controller.repeat(reverse: true);

    _navigate();
  }

  void _navigate() {
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 800),
          pageBuilder: (_, __, ___) => const LoginScreen(),
          transitionsBuilder: (_, animation, __, child) {
            return Stack(
              children: [
                FadeTransition(opacity: animation, child: child),
                FadeTransition(
                  opacity: Tween(begin: 1.0, end: 0.0).animate(animation),
                  child: Container(color: Colors.white),
                ),
              ],
            );
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFF5F5),
              Color(0xFFF8F9FB),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  /// ❤️ Heart with shadow + pulse
                  Transform.scale(
                    scale: _scale.value * _pulse.value,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [

                        /// 🔥 Shadow (heart shape)
                        ImageFiltered(
                          imageFilter: ImageFilter.blur(
                            sigmaX: 15,
                            sigmaY: 15,
                          ),
                          child: Image.asset(
                            AppImagePaths.appLogo,
                            height: 150,
                            color: Colors.red.withOpacity(0.35),
                            colorBlendMode: BlendMode.srcATop,
                          ),
                        ),

                        /// ❤️ Main heart
                        Image.asset(
                          AppImagePaths.appLogo,
                          height: 140,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// 🔥 Text
                  FadeTransition(
                    opacity: _textOpacity,
                    child: SlideTransition(
                      position: _textSlide,
                      child: const Text(
                        "MY FITNESS",
                        style: TextStyle(
                          color: Color(0xFF1A1A1A),
                          fontSize: 35,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}