import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../quote_model.dart';

class ImmersiveSkin extends StatefulWidget {
  final Quote? quote;

  const ImmersiveSkin({super.key, this.quote});

  @override
  State<ImmersiveSkin> createState() => _ImmersiveSkinState();
}

class _ImmersiveSkinState extends State<ImmersiveSkin>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Scaling Background Image
          AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Image.network(
                  'https://images.unsplash.com/photo-1519681393784-d120267933ba',
                  fit: BoxFit.cover,
                ),
              );
            },
          ),

          // 3-stop Vignette Overlay
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black26, // approx 0.2
                    Colors.black87, // approx 0.7-0.8
                  ],
                  stops: [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Stack(
              children: [
                // Top Right Action Controls
                Positioned(
                  top: 16,
                  right: 16,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildGlassButton(Icons.ios_share),
                      const SizedBox(height: 16),
                      _buildGlassButton(Icons.favorite_border),
                    ],
                  ),
                ),

                // Main Quote & Author
                Positioned(
                  left: 32,
                  right: 32,
                  bottom: 64, // Leaves room for swipe indicator
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.quote != null) ...[
                        Text(
                          '"\${widget.quote!.content}"',
                          style: GoogleFonts.openSans(
                            color: Colors.white,
                            fontSize: 28, // md:text-3xl / text-2xl
                            fontWeight: FontWeight.w300,
                            letterSpacing: 1.4, // 0.05em
                            height: 1.6,
                            shadows: const [
                              Shadow(
                                offset: Offset(0, 4),
                                blurRadius: 10.0,
                                color: Colors.black45,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        Container(
                          height: 1,
                          width: 96,
                          color: Colors.white.withAlpha((0.6 * 255).round()),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          widget.quote!.author.toUpperCase(),
                          style: GoogleFonts.openSans(
                            color: Colors.white.withAlpha((0.9 * 255).round()),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.8, // 0.2em
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'NATURALIST & AUTHOR', // Hardcoding as per the design spec HTML context
                          style: GoogleFonts.openSans(
                            color: Colors.white.withAlpha((0.5 * 255).round()),
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 2.5,
                          ),
                        ),
                      ] else ...[
                        const Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Swipe Indicator
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 16,
                  child: Center(
                    child: Opacity(
                      opacity: 0.4,
                      child: Container(
                        width: 48,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassButton(IconData icon) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withAlpha((0.2 * 255).round()),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withAlpha((0.1 * 255).round()),
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}
