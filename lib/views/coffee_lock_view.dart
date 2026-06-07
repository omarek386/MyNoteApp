import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';

enum LockState { initial, areYouSure, noOption }

class CoffeeLockView extends StatefulWidget {
  const CoffeeLockView({super.key});

  @override
  State<CoffeeLockView> createState() => _CoffeeLockViewState();
}

class _CoffeeLockViewState extends State<CoffeeLockView>
    with TickerProviderStateMixin {
  LockState _state = LockState.initial;
  bool _isSuccess = false;
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  final List<HeartParticle> _particles = [];
  late Timer _particleTimer;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeController.forward();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Initialize background floating particles
    for (int i = 0; i < 15; i++) {
      _particles.add(HeartParticle.random(Offset.zero, true));
    }

    // Timer to update particles
    _particleTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (mounted) {
        setState(() {
          for (var p in _particles) {
            p.update();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    _particleTimer.cancel();
    super.dispose();
  }

  void _onNoPressed() {
    setState(() {
      _fadeController.reverse().then((_) {
        if (_state == LockState.initial) {
          _state = LockState.areYouSure;
        } else if (_state == LockState.areYouSure) {
          _state = LockState.noOption;
        }
        _fadeController.forward();
      });
    });
  }

  void _onNoSureCancel() {
    setState(() {
      _fadeController.reverse().then((_) {
        _state = LockState.initial;
        _fadeController.forward();
      });
    });
  }

  Future<void> _onYesPressed() async {
    setState(() {
      _isSuccess = true;
    });

    // Spawn a burst of heart particles
    for (int i = 0; i < 40; i++) {
      _particles.add(HeartParticle.random(
        Offset(360.w / 2, 690.h / 2),
        false,
        speedMultiplier: 3.0,
      ));
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('app_unlocked', true);

    // Wait a bit for the animation, then navigate to HomePage
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        Get.offAll(() => HomePage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    String questionText = '';
    String? subtitleText;

    switch (_state) {
      case LockState.initial:
        questionText = "Do you want to drink coffee together Rody ? ☕";
        subtitleText = "Unlock the app by answering below 💖";
        break;
      case LockState.areYouSure:
        questionText = "Are you sure Rody? 🥺";
        subtitleText = "Think carefully before choosing... 💕";
        break;
      case LockState.noOption:
        questionText = "You don't have another option Rody! 🤫";
        subtitleText = "Let's drink coffee together! ☕✨";
        break;
    }

    return Scaffold(
      body: Stack(
        children: [
          // Premium Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFFF0F2), // Very soft warm pink
                  Color(0xFFFFD1D6), // Soft pastel rose
                  Color(0xFFFFB3BC), // Rose-pink
                  Color(0xFFFF8DA1), // Darker rose/coral
                ],
                stops: [0.0, 0.3, 0.7, 1.0],
              ),
            ),
          ),

          // Custom Floating Heart Particles Background
          CustomPaint(
            painter: ParticlePainter(_particles),
            child: Container(),
          ),

          // Main Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Center(
                child: AnimatedBuilder(
                  animation: _fadeController,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeController,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.9, end: 1.0).animate(
                          CurvedAnimation(
                            parent: _fadeController,
                            curve: Curves.easeOutBack,
                          ),
                        ),
                        child: child,
                      ),
                    );
                  },
                  child: _isSuccess
                      ? _buildSuccessCard()
                      : _buildQuestionCard(questionText, subtitleText),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(String questionText, String? subtitleText) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF5C65).withValues(alpha: 0.15),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.5),
          width: 1.5,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Dynamic Icon or Animation placeholder
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1.0 + (_pulseController.value * 0.08),
                  child: child,
                );
              },
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFECEF),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF8DA1).withValues(alpha: 0.2),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  _state == LockState.initial
                      ? Icons.coffee
                      : (_state == LockState.areYouSure
                          ? Icons.favorite_border_rounded
                          : Icons.favorite_rounded),
                  size: 50.sp,
                  color: const Color(0xFFFF5C65),
                ),
              ),
            ),
            SizedBox(height: 24.h),

            // Question Text
            Text(
              questionText,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF4A4A4A),
                height: 1.3,
              ),
            ),
            if (subtitleText != null) ...[
              SizedBox(height: 10.h),
              Text(
                subtitleText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF7D7D7D),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            SizedBox(height: 32.h),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // YES Button (unlock Flow)
                Expanded(
                  child: _buildActionButton(
                    text: _state == LockState.noOption
                        ? "Okay, Yes! 💖"
                        : "Yes! ☕",
                    isPrimary: true,
                    onPressed: _onYesPressed,
                  ),
                ),
                if (_state != LockState.noOption) ...[
                  SizedBox(width: 16.w),
                  // NO Button
                  Expanded(
                    child: _buildActionButton(
                      text: _state == LockState.areYouSure
                          ? "No, I'm sure"
                          : "No 😢",
                      isPrimary: false,
                      onPressed: _onNoPressed,
                    ),
                  ),
                ],
              ],
            ),

            // If in "are you sure" state, show a back/reset button
            if (_state == LockState.areYouSure) ...[
              SizedBox(height: 16.h),
              TextButton(
                onPressed: _onNoSureCancel,
                child: Text(
                  "Wait, go back! 🥺",
                  style: TextStyle(
                    color: const Color(0xFFFF5C65),
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessCard() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 36.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF5C65).withValues(alpha: 0.2),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.6),
          width: 1.5,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
              scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                CurvedAnimation(
                  parent: _fadeController,
                  curve: Curves.elasticOut,
                ),
              ),
              child: Container(
                padding: EdgeInsets.all(20.w),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFECEF),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.celebration_rounded,
                  size: 60.sp,
                  color: const Color(0xFFFF5C65),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              "Congratulation! 🎉",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFFF4855),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              "See you soon for coffee! ☕✨\nUnlocking your notes...",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                color: const Color(0xFF666666),
                height: 1.4,
              ),
            ),
            SizedBox(height: 24.h),
            const SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF5C65)),
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required bool isPrimary,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: isPrimary
            ? [
                BoxShadow(
                  color: const Color(0xFFFF5C65).withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? const Color(0xFFFF5C65) : Colors.white,
          foregroundColor: isPrimary ? Colors.white : const Color(0xFFFF5C65),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: isPrimary
                ? BorderSide.none
                : const BorderSide(color: Color(0xFFFFD1D6), width: 1.5),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// Particle Class to hold individual particle details
class HeartParticle {
  late double x;
  late double y;
  late double size;
  late double speed;
  late double opacity;
  late double drift;
  final bool isBackground;

  HeartParticle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.opacity,
    required this.drift,
    required this.isBackground,
  });

  HeartParticle.random(Offset startPos, this.isBackground,
      {double speedMultiplier = 1.0}) {
    final Random random = Random();
    // Screen dimensions are roughly bounded by screenutil (360x690)
    x = startPos == Offset.zero ? random.nextDouble() * 360.w : startPos.dx;
    y = startPos == Offset.zero ? random.nextDouble() * 690.h : startPos.dy;
    size = isBackground
        ? (random.nextDouble() * 12 + 6).w
        : (random.nextDouble() * 20 + 10).w;
    speed = isBackground
        ? (random.nextDouble() * 1.5 + 0.5)
        : (random.nextDouble() * 4.0 + 2.0) * speedMultiplier;
    opacity = isBackground
        ? random.nextDouble() * 0.4 + 0.1
        : random.nextDouble() * 0.7 + 0.3;
    drift = random.nextDouble() * 1.0 - 0.5;
  }

  void update() {
    y -= speed; // Move upwards
    x += drift; // Drift side to side

    // Fade out over time if not background
    if (!isBackground) {
      opacity -= 0.008;
      if (opacity < 0) opacity = 0;
    }

    // Wrap around screen boundaries for background particles
    if (isBackground && y < -20.h) {
      y = 690.h + 20.h;
      x = Random().nextDouble() * 360.w;
    }
  }
}

// Custom Painter to draw floating hearts / coffee symbols
class ParticlePainter extends CustomPainter {
  final List<HeartParticle> particles;

  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (var p in particles) {
      if (p.opacity <= 0) continue;

      final paint = Paint()
        ..color = const Color(0xFFFF5C65).withValues(alpha: p.opacity)
        ..style = PaintingStyle.fill;

      // Draw heart shapes
      _drawHeart(canvas, paint, p.x, p.y, p.size);
    }
  }

  void _drawHeart(Canvas canvas, Paint paint, double x, double y, double size) {
    Path path = Path();
    path.moveTo(x, y + size / 4);

    // Left side of the heart
    path.cubicTo(
      x - size / 2,
      y - size / 4,
      x - size,
      y + size / 3,
      x,
      y + size,
    );

    // Right side of the heart
    path.cubicTo(
      x + size,
      y + size / 3,
      x + size / 2,
      y - size / 4,
      x,
      y + size / 4,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
